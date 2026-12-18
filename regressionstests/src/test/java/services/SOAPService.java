package services;

import jakarta.activation.DataHandler;
import jakarta.activation.FileDataSource;

import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;
import javax.xml.namespace.QName;
import jakarta.xml.soap.*;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.security.SecureRandom;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.junit.Assert;
import steps.helpers.Converter;

public class SOAPService {

    private static String PROPERTIES_FILE_NAME;
    public SOAPService(String nameOfPropertiesFile){
        PROPERTIES_FILE_NAME = nameOfPropertiesFile;
        //set the factory SAAJMetaFactory because MessageFactory is deprecated
        System.setProperty("jakarta.xml.soap.SAAJMetaFactory", "com.sun.xml.messaging.saaj.soap.SAAJMetaFactoryImpl");
    }

    private String getFileExtension(String fileName){
        int i = fileName.lastIndexOf('.');
        if (i > 0) {
            return fileName.substring(i+1);
        }
        return "";
    }

    /**
     * Generate a SOAP message and returns this message
     * @param values Map of all keys and values in SOAP message
     * @param nameOfCalledProcedure name of called procedure. Will be saved as parent node name
     * @return generated SOAP message that contains the values
     * @throws SOAPException soap exception
     */
    private SOAPMessage createSOAPMessage(HashMap<String, Object> values, String nameOfCalledProcedure, HashMap<String, File> files, boolean fileInAttachment, boolean useOneWrappingElemAroundFile) throws SOAPException {
        MessageFactory messageFactory = MessageFactory.newInstance();
        SOAPMessage soapMessage = messageFactory.createMessage();
        SOAPPart soapPart = soapMessage.getSOAPPart();

        // SOAP Envelope
        SOAPEnvelope envelope = soapPart.getEnvelope();

        envelope.addNamespaceDeclaration("soapenv", "http://schemas.xmlsoap.org/soap/envelope/");
        envelope.addNamespaceDeclaration("lhm", "http://schemas.fabasoft.com/websvc/LHMBAI_15_1700_GIWSD/");
        envelope.addNamespaceDeclaration("inc", "http://www.w3.org/2004/08/xop/include");

        //set MTOM
        soapMessage.getMimeHeaders().addHeader("Content-Type", "multipart/related; type=\"application/xop+xml\"; boundary=\"uuid:3f0d0b6f-c935-4212-b\"; start=\"<0.urn:uuid:3f0d0b6f-c935-4212-b@apache.org>\"; start-info=\"text/xml\"");

        String namespace = PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "namespace");
        String namespaceURI = PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "namespace.url");
        envelope.addNamespaceDeclaration(namespace, namespaceURI);

        // SOAP Body
        SOAPBody soapBody = envelope.getBody();
        SOAPElement soapBodyElem = soapBody.addChildElement(nameOfCalledProcedure, namespace);

        //add the values to SOAP message
        for (String key : values.keySet()) {
            SOAPElement soapElem = soapBodyElem.addChildElement(key, namespace);
            soapElem.addTextNode(values.get(key).toString());
        }

        //add files
        if(files != null && !files.isEmpty()){
            SOAPElement soapFileElemContainer = soapBodyElem.addChildElement("giattachmenttype", namespace);
            for (String key : files.keySet()) {
                SOAPElement fileElem;
                if(useOneWrappingElemAroundFile && files.size() == 1){
                    fileElem = soapFileElemContainer;
                }else{
                    fileElem = soapFileElemContainer.addChildElement("LHMBAI_15_1700_GIAttachmentType", namespace);
                }
                fileElem.addChildElement("LHMBAI_15_1700_filename", namespace).addTextNode(key);
                fileElem.addChildElement("LHMBAI_15_1700_fileextension", namespace).addTextNode(getFileExtension(key));
                SOAPElement fileContent = fileElem.addChildElement("LHMBAI_15_1700_filecontent", namespace);

                //if fileInAttachment is true, the file will be added in attachment and will not be encoded
                if(fileInAttachment){
                    //file is sent as attachment in soap message
                    //add extra xml tag with cid
                    SOAPElement include = fileContent.addChildElement("Include", "inc");
                    include.addAttribute(new QName("http://www.w3.org/2004/08/xop/include", "href"), "cid:" + key);
                }else{
                    fileElem.addChildElement("LHMBAI_15_1700_filecontent", namespace).addTextNode(Converter.encodeFileToBase64(files.get(key)));
                }
            }
        }
        soapMessage.saveChanges();

        //test
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        try {
            soapMessage.writeTo(out);
            System.out.println("SOAP Request XML:\n" + new String(out.toByteArray()));
        } catch (IOException e) {
            e.printStackTrace();
            throw new RuntimeException("Fehler beim Schreiben der SOAP-Nachricht", e);
        }
        return soapMessage;
    }

    /**
     * Send the message to a SOAP webservice
     * @param values Map of all keys and values in SOAP message
     * @param nameOfCalledProcedure name of called procedure. Will be saved as parent node name
     * @return response message from server
     */
    public SOAPMessage requestSOAPWebservice(HashMap<String, Object> values, String nameOfCalledProcedure, String endpointUrl, HashMap<String, File> files, boolean useOneWrappingElemAroundFile) {
        try{
            //SSL-Prüfung deaktivieren (nur zu Testzwecken)
            TrustManager[] trustAllCerts = new TrustManager[]{
                    new X509TrustManager() {
                        public java.security.cert.X509Certificate[] getAcceptedIssuers() {return null;}
                        public void checkClientTrusted(java.security.cert.X509Certificate[] certs, String authType){}
                        public void checkServerTrusted(java.security.cert.X509Certificate[] certs, String authType){}
                    }
            };
            SSLContext sc = SSLContext.getInstance("TLS");
            sc.init(null, trustAllCerts, new java.security.SecureRandom());

            SSLContext.setDefault(sc);

            HttpsURLConnection.setDefaultSSLSocketFactory(sc.getSocketFactory());
            HttpsURLConnection.setDefaultHostnameVerifier((hostname, session) -> true);
            // Create SOAP Connection
            SOAPConnection soapConnection = SOAPConnectionFactory.newInstance().createConnection();

            SOAPMessage requestMsg = createSOAPMessage(values, nameOfCalledProcedure, files, false, useOneWrappingElemAroundFile);

            //Set the basic authentication
            MimeHeaders mimeHeaders = requestMsg.getMimeHeaders();
            mimeHeaders.addHeader("Authorization", "Basic " + PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "serviceuser.basicAuth"));

            // Send SOAP Message to SOAP Server
            SOAPMessage soapResponse = soapConnection.call(requestMsg, endpointUrl);

            //test
            // Logging der SOAP-Antwort
            ByteArrayOutputStream responseOut = new ByteArrayOutputStream();
            soapResponse.writeTo(responseOut);
            System.out.println("SOAP Response XML:\n" + new String(responseOut.toByteArray()));

            soapConnection.close();

            return soapResponse;

        } catch (Exception e){
            System.err.println("\nError occurred while sending SOAP Request to Server!\n");
            e.printStackTrace();
            Assert.fail();
        }

        return null;
    }

    public SOAPMessage requestSOAPWebserviceWithMTOM(HashMap<String, Object> values, String nameOfCalledProcedure, String endpointUrl, HashMap<String, File> files){
        try{
            // Create SOAP Connection
            SOAPConnection soapConnection = SOAPConnectionFactory.newInstance().createConnection();

            //create SOAP message
            SOAPMessage requestMsg = createSOAPMessage(values, nameOfCalledProcedure, files, true, false);

            //add files
            if(files != null && !files.isEmpty()){
                for (String key : files.keySet()) {
                    AttachmentPart attachmentPart = requestMsg.createAttachmentPart();
                    //add file to attachment
                    File file = files.get(key);
                    DataHandler dataHandler = new DataHandler(new FileDataSource(file.toPath().toString()));
                    attachmentPart.setDataHandler(dataHandler);

                    attachmentPart.setContentId("<" + key + ">");
                    attachmentPart.addMimeHeader("Content-Transfer-Encoding", "binary");
                    attachmentPart.addMimeHeader("Content-Disposition", "attachment; name=\""+ key + "\"; filename=\""+ key + "\"\n");
                    requestMsg.addAttachmentPart(attachmentPart);
                }
            }

            requestMsg.saveChanges();

            //Set the basic authentication
            MimeHeaders mimeHeaders = requestMsg.getMimeHeaders();
            mimeHeaders.addHeader("Authorization", "Basic " + PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "serviceuser.basicAuth"));

            // Send SOAP Message to SOAP Server
            SOAPMessage soapResponse = soapConnection.call(requestMsg, endpointUrl);
            soapConnection.close();

            return soapResponse;

        } catch (Exception e){
            System.err.println("\nError occurred while sending SOAP Request to Server!\n");
            e.printStackTrace();
            Assert.fail();
        }

        return null;
    }

    public SOAPMessage requestSOAPWebserviceExtended(
            String endpointUrl,
            String nameOfCalledProcedure,
            HashMap<String, Object> values,
            HashMap<String, File> files,
            boolean useOneWrappingElemAroundFile) {

        try {
            TrustManager[] trustAllCerts = new TrustManager[]{
                    new X509TrustManager() {
                        public java.security.cert.X509Certificate[] getAcceptedIssuers() {return null;}
                        public void checkClientTrusted(java.security.cert.X509Certificate[] certs, String authType) {}
                        public void checkServerTrusted(java.security.cert.X509Certificate[] certs, String authType) {}
                    }
            };
            SSLContext sc = SSLContext.getInstance("TLS");
            sc.init(null, trustAllCerts, new SecureRandom());
            SSLContext.setDefault(sc);
            HttpsURLConnection.setDefaultSSLSocketFactory(sc.getSocketFactory());
            HttpsURLConnection.setDefaultHostnameVerifier((hostname, session) -> true);

            SOAPConnection soapConnection = SOAPConnectionFactory.newInstance().createConnection();

            SOAPMessage requestMsg = createSOAPMessageExtended(values, nameOfCalledProcedure, false, useOneWrappingElemAroundFile);

            MimeHeaders mimeHeaders = requestMsg.getMimeHeaders();
            mimeHeaders.addHeader("Authorization", "Basic " + PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "serviceuser.basicAuth"));

            // Debug SOAP Request
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            requestMsg.writeTo(out);
            System.out.println("SOAP Request XML:\n" + new String(out.toByteArray()));

            SOAPMessage soapResponse = soapConnection.call(requestMsg, endpointUrl);

            soapConnection.close();

            // Debug SOAP Response
            ByteArrayOutputStream responseOut = new ByteArrayOutputStream();
            soapResponse.writeTo(responseOut);
            System.out.println("SOAP Response XML:\n" + new String(responseOut.toByteArray()));

            return soapResponse;

        } catch (Exception e) {
            System.err.println("\nError occurred while sending SOAP Request to Server!\n");
            e.printStackTrace();
            // Je nach Framework ggf. anders behandeln
            throw new RuntimeException(e);
        }
    }

    private SOAPMessage createSOAPMessageExtended(
            HashMap<String, Object> values,
            String nameOfCalledProcedure,
            boolean fileInAttachment,
            boolean useOneWrappingElemAroundFile) throws SOAPException {

        MessageFactory messageFactory = MessageFactory.newInstance();
        SOAPMessage soapMessage = messageFactory.createMessage();
        SOAPPart soapPart = soapMessage.getSOAPPart();

        SOAPEnvelope envelope = soapPart.getEnvelope();

        envelope.addNamespaceDeclaration("soapenv", "http://schemas.xmlsoap.org/soap/envelope/");
        envelope.addNamespaceDeclaration("lhm", "http://schemas.fabasoft.com/websvc/LHMBAI_15_1700_GIWSD/");
        envelope.addNamespaceDeclaration("inc", "http://www.w3.org/2004/08/xop/include");

        soapMessage.getMimeHeaders().addHeader("Content-Type", "multipart/related; type=\"application/xop+xml\"; boundary=\"uuid:3f0d0b6f-c935-4212-b\"; start=\"<0.urn:uuid:3f0d0b6f-c935-4212-b@apache.org>\"; start-info=\"text/xml\"");

        String namespace = PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "namespace");
        String namespaceURI = PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "namespace.url");
        envelope.addNamespaceDeclaration(namespace, namespaceURI);

        SOAPBody soapBody = envelope.getBody();
        SOAPElement soapBodyElem = soapBody.addChildElement(nameOfCalledProcedure, namespace);

        for (String key : values.keySet()) {
            if ("userformsdata".equals(key)) {
                // Spezielle Behandlung für userformsdata
                SOAPElement userformsdataElem = soapBodyElem.addChildElement("userformsdata", namespace);
                List<Map<String, Object>> userformsList = (List<Map<String, Object>>) values.get(key);
                for (Map<String, Object> entry : userformsList) {
                    SOAPElement giUserFormsType = userformsdataElem.addChildElement("LHMBAI_15_1700_GIUserFormsType", namespace);
                    for (Map.Entry<String, Object> e : entry.entrySet()) {
                        if ("LHMBAI_15_1700_ufvalue".equals(e.getKey())) {
                            SOAPElement ufvalueElem = giUserFormsType.addChildElement("LHMBAI_15_1700_ufvalue", namespace);
                            SOAPElement stringElem = ufvalueElem.addChildElement("string", namespace);
                            // Falls ufvalue eine Liste ist, füge alle Elemente als Text hinzu, sonst als einzelnes Element
                            if (e.getValue() instanceof List) {
                                List<?> valuesList = (List<?>) e.getValue();
                                for (Object val : valuesList) {
                                    SOAPElement itemElem = ufvalueElem.addChildElement("string", namespace);
                                    itemElem.addTextNode(val.toString());
                                }
                            } else {
                                stringElem.addTextNode(e.getValue().toString());
                            }
                        } else {
                            giUserFormsType.addChildElement(e.getKey(), namespace).addTextNode(e.getValue().toString());
                        }
                    }
                }
            } else {
                // Standardverarbeitung für andere Felder
                SOAPElement soapElem = soapBodyElem.addChildElement(key, namespace);
                soapElem.addTextNode(values.get(key).toString());
            }
        }

        soapMessage.saveChanges();

        // Optional: SOAP Request loggen
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            soapMessage.writeTo(out);
            System.out.println("SOAP Request XML:\n" + new String(out.toByteArray()));
        } catch (IOException e) {
            e.printStackTrace();
            throw new RuntimeException("Fehler beim Schreiben der SOAP-Nachricht", e);
        }

        return soapMessage;
    }

}
