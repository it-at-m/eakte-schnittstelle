/*
 * Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
 * der Landeshauptstadt München, 2024
 */
package steps.soap;

import io.cucumber.datatable.DataTable;
import org.junit.Assert;
import org.w3c.dom.Element;
import org.w3c.dom.NamedNodeMap;
import org.w3c.dom.NodeList;
import services.DataServiceSingleton;
import services.PropertyService;
import services.SOAPService;
import steps.helpers.Converter;
import steps.helpers.Helper;

import jakarta.xml.soap.AttachmentPart;
import jakarta.xml.soap.Node;
import jakarta.xml.soap.SOAPBody;
import jakarta.xml.soap.SOAPEnvelope;
import jakarta.xml.soap.SOAPException;
import jakarta.xml.soap.SOAPFactory;
import jakarta.xml.soap.SOAPMessage;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

public class SoapStepImplementation {
    private final SOAPService soapService;
    private final String PROPERTIES_FILE_NAME;

    private SOAPMessage response;

    public SoapStepImplementation(String propertiesFileName) {
        this.PROPERTIES_FILE_NAME = propertiesFileName;
        this.soapService = new SOAPService(PROPERTIES_FILE_NAME);
    }

    /**
     * Returns required node from response
     * @param nodeName name of the node
     * @return searched node or null
     * @throws SOAPException
     */
    public Node getNodeFromResponseByName(String nodeName) throws SOAPException {
        SOAPEnvelope env = this.response.getSOAPPart().getEnvelope();
        SOAPBody soapBody = env.getBody();

        //get the first element because all elements are in the parent element
        Node childFirstElem = (Node) soapBody.getFirstChild();

        return getSubNodeFromResponse(childFirstElem, nodeName);
    }

    /**
     * Iterate  throw all sub nodes and return the node with handed over name. If the name contains a dot, a sub node will be searched (use recursion).
     * @param currentElement parent node element
     * @param subNodeName name of the searched node
     * @return searched node
     */
    private Node getSubNodeFromResponse(Node currentElement, String subNodeName) throws SOAPException {
        String searchedNodeName = subNodeName.contains(".") ? subNodeName.substring(0, subNodeName.indexOf(".")) : subNodeName;

        NodeList subNodeList = currentElement.getChildNodes();

        for(int i= 0; i<subNodeList.getLength(); i++){
            Node subElem = (Node) subNodeList.item(i);
            if(subElem.getNodeName().equals(searchedNodeName)){
                if(subNodeName.contains(".")){
                    return getSubNodeFromResponse(subElem, subNodeName.substring(subNodeName.indexOf(".") + 1));
                }else{
                    String referenceToFile = checkNodeContainsFileReference(subElem);
                    if(!referenceToFile.isEmpty()){
                        //the node has a referenceToFile to a file that will be sent as attachment
                        //create new node with the content of attachment in base64 (a small hack)
                        AttachmentPart attachment = getAttachmentByContentId(referenceToFile);
                        //create node
                        SOAPFactory factory = SOAPFactory.newInstance();
                        Node node = factory.createElement(subNodeName);
                        node.setValue(Converter.convertAttachmentInBase64(attachment));
                        return node;
                    }else{
                        return subElem;
                    }
                }
            }
        }
        return null;
    }

    /**
     * Check if there exists a sub node with reference to a file in the handed over node. If this is true, return the reference-id
     * @param node that will be checked
     * @return the reference id to the file, else empty string
     */
    private String checkNodeContainsFileReference(Node node){
        NodeList childNodes = node.getChildNodes();
        for (int i = 0; i < childNodes.getLength(); i++) {
            Node subElem = (Node) childNodes.item(i);
            if(subElem.getNodeType() == Node.ELEMENT_NODE){
                NamedNodeMap attributes = subElem.getAttributes();
                //iterate throw attributes and check if there is any attribute "href"
                for (int j = 0; j < attributes.getLength(); j++) {
                    org.w3c.dom.Node attribute = attributes.item(j);
                    if(attribute.getNodeName().equals("href")){
                        String hrefContent = attribute.getTextContent().replace("cid:", "");
                        return "<" + hrefContent + ">";
                    }
                }
            }
        }
        return "";
    }

    private AttachmentPart getAttachmentByContentId(String contentId){
        if(this.response.getAttachments() == null){
            return null;
        }
        for (Iterator<AttachmentPart> attachmentIterator = response.getAttachments(); attachmentIterator.hasNext();) {
            AttachmentPart attachment = attachmentIterator.next();
            if(Objects.equals(attachment.getMimeHeader("Content-ID")[0], contentId)){
                return attachment;
            }
        }
        return null;
    }

    /**
     * Check if a node has a required value
     * @param attribute name of required attribute
     * @param value required value
     * @return true if value of attribute is the required value
     * @throws SOAPException
     */
    public boolean isValueInResponse(String attribute, String value) throws SOAPException {

        Node requiredElement = getNodeFromResponseByName(attribute);
        if(requiredElement != null){
            return requiredElement.getValue().equals(value);
        }
        return false;
    }


    public String getValueInResponse(String attribute) throws SOAPException{
        Node requiredElement = getNodeFromResponseByName(attribute);
        if(requiredElement != null){
            return requiredElement.getValue();
        }
        return null;
    }

    public boolean containsValueInResponse(String attribute, String value) throws SOAPException {
        Node requiredElement = getNodeFromResponseByName(attribute);
        if(requiredElement != null){
            return requiredElement.getValue().contains(value);
        }
        return false;
    }

    /**
     * Check if there exists a node (in a list of nodes) that contains the required values
     * @param attribute name of required node
     * @param values list of values
     * @return true if node exists in list else false
     * @throws SOAPException
     */
    private boolean isNodeOfListInResponse(String attribute, HashMap<String, Object> values) throws SOAPException {
        Node requiredElement = getNodeFromResponseByName(attribute);
        if(requiredElement != null){
            //get the child list
            NodeList subNodeList = requiredElement.getChildNodes();

            //iterate throw the sub elements, check if node with values exists
            for(int i= 0; i<subNodeList.getLength(); i++){
                Element subElem = (Element) subNodeList.item(i);
                if(checkIfValuesInNode(subElem, values)){
                    return true;
                }
            }
        }
        return false;
    }

    /**
     * Check if values from value-list are saved in node
     * @param node node in the list of elements
     * @param values list of values
     * @return true if node exists, else false
     */
    private boolean checkIfValuesInNode(Element node, HashMap<String, Object> values){
        if((node == null && !values.isEmpty()) || (node != null && values.isEmpty())){
            return false;
        }
        for (String key : values.keySet()) {
            NodeList searchedElems = node.getElementsByTagName(key);
            Node firstElem = (Node) searchedElems.item(0);
            String replacedValue =  Helper.getValueFromDataServiceIfExists(values.get(key).toString());
            if(!Objects.equals(firstElem.getValue(), replacedValue)){
                return false;
            }
        }
        return true;
    }

    private boolean checkIfValuesInList(String attribute, String nameOfComparedAttribute, List<String> values) throws SOAPException {
        Node requiredElement = getNodeFromResponseByName(attribute);
        if(requiredElement != null){
            //get the child list
            NodeList subNodeList = requiredElement.getChildNodes();
            for(int i= 0; i<subNodeList.getLength(); i++){
                Element subElem = (Element) subNodeList.item(i);
                //get the attribute
                Node subElemRequiredAttrNode = (Node) subElem.getElementsByTagName(nameOfComparedAttribute).item(0);
                if(!values.contains(subElemRequiredAttrNode.getValue())){
                    return false;
                }
            }
            return true;
        }
        return false;
    }

    public void checkIsValueEqualsInResponse(String attribute, String value) throws SOAPException{
        assertNotNull(this.response);
        //check if there is any string that will be saved in DataService and replace it
        value = Helper.getValueFromDataServiceIfExists(value);
        assertEquals(value, getValueInResponse(attribute));
    }

    public void checkIsValueNotEqualsInResponse(String attribute, String value) throws SOAPException{
        assertNotNull(this.response);
        //check if there is any string that will be saved in DataService and replace it
        value = Helper.getValueFromDataServiceIfExists(value);
        assertNotEquals(value, getValueInResponse(attribute));
    }

    /**
     * Check if value of attribute contains a substring.
     * @param attribute name of attribute
     * @param substring substring that will be searched
     * @throws SOAPException soap exception
     */
    public void checkAttributeContainsValue(String attribute, String substring) throws SOAPException{
        assertNotNull(this.response);
        assertTrue(containsValueInResponse(attribute, substring));
    }

    public void checkIsNodeInListOfResponse(String attribute, DataTable table) throws SOAPException {
        assertNotNull(this.response);
        //iterate over all lines in table and check if this node is in response
        List<HashMap<String, Object>> listOfAllValues = Converter.convertListOfValuesFromDataTable(table);
        for(HashMap<String, Object> values : listOfAllValues){
            assertTrue(isNodeOfListInResponse(attribute, values));
        }
    }

    public void checkNumberOfChildren(String attribute, int requiredNumberOfElements) throws SOAPException {
        Node searchedNode = getNodeFromResponseByName(attribute);
        assertNotNull(searchedNode);
        NodeList subNodeList = searchedNode.getChildNodes();
        assertEquals(requiredNumberOfElements, subNodeList.getLength());
    }

    public void checkAreValuesInListOfResponse(String attributeList, String attributeElem, String values) throws SOAPException {
        assertNotNull(this.response);
        List<String> valuesAsList = Arrays.asList(values.split("\\s*;\\s*"));
        assertTrue(checkIfValuesInList(attributeList, attributeElem, valuesAsList));
    }

    public void checkIsAttributeNotInResponse(String attribute) throws SOAPException {
        assertNull(getNodeFromResponseByName(attribute));
    }

    /**
     * Create a HashMap with files (as key the name of file). Create a file datatype for every file.
     * @param documents as string and seperated with ;
     * @return HashMap of all files
     */
    private HashMap<String, File> createFileMap(String documents){
        //get the path to files
        Path folderOfTestdata = Paths.get("src", "test", "resources", PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "testfiles.foldername"));
        String folderOfTestdataAbsolutePath = folderOfTestdata.toFile().getAbsolutePath();

        HashMap<String, File> mapOfTestDocuments = new HashMap<>();

        //check if file exists and add file to hashmap
        if(documents != null && !documents.trim().isEmpty()){
            String[] filesNames = documents.split("\\s*;\\s*");
            for (String fileName : filesNames) {
                File fileObj = new File(folderOfTestdataAbsolutePath + "/" + fileName);
                assertTrue(fileObj.exists());

                mapOfTestDocuments.put(fileName, fileObj);
            }
        }
        return mapOfTestDocuments;
    }

    /**
     * Generate Maps with data and call method to send a SOAP message to webservice.
     * @param endpointUrl url of webservice
     * @param actionName name of action that will be called in DMS
     * @param documentsList list of all sent documents
     * @param soapValues HashMap with all data values
     * @param isMtomRequest true if the message will be sent with MTOM mechanism else false (documents will be encoded in Base64)
     */
    public void requestSOAPWebservice(String endpointUrl, String actionName, String documentsList, HashMap<String, Object> soapValues, boolean isMtomRequest, boolean useOneWrappingElemAroundFile) {
        assertNotNull(soapValues);
        actionName = Helper.getValueFromDataServiceIfExists(actionName);

        HashMap<String, File> mapOfDocuments = createFileMap(documentsList);

        if(isMtomRequest){
            response = soapService.requestSOAPWebserviceWithMTOM(soapValues, actionName, endpointUrl, mapOfDocuments);
        }else{
            response = soapService.requestSOAPWebservice(soapValues, actionName, endpointUrl, mapOfDocuments, useOneWrappingElemAroundFile);
        }

    }

    private String debugSoapMessage(){
        SOAPMessage msg = this.response;
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        try {
            msg.writeTo(out);
        } catch (SOAPException e) {
            throw new RuntimeException(e);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
        String strMsg = new String(out.toByteArray());
        return strMsg;
    }

    public void saveNodeFromResponse(String attribute) throws SOAPException {
        Node requiredElement = getNodeFromResponseByName(attribute);
        assertNotNull(requiredElement);
        DataServiceSingleton.getInstance().addData(attribute, requiredElement.getValue());
    }

    /**
     * Save a value of a specific node in response in the DataService under a defined name.
     * @param attribute name of attribute
     * @param attributeNameInDataService name of attribute in DataService
     * @throws SOAPException soap exception
     */
    public void saveNodeFromResponseWithDefinedName(String attribute, String attributeNameInDataService) throws SOAPException {
        Node requiredElement = getNodeFromResponseByName(attribute);
        assertNotNull(requiredElement);

        DataServiceSingleton.getInstance().addData(attributeNameInDataService, requiredElement.getTextContent());
    }

    public String getAttributeValue(String attribute) throws SOAPException {
        Node requiredElement = getNodeFromResponseByName(attribute);
        assertNotNull(requiredElement);
        return requiredElement.getTextContent();
    }

    public void checkIsListOfElementsInResponse(String attribute, DataTable table) throws SOAPException {
        Node requiredElement = getNodeFromResponseByName(attribute);
        assertNotNull(requiredElement);
        //get the child list
        List<HashMap<String, Object>> returnedList = Converter.convertNodeListToList(requiredElement.getChildNodes());
        assertTrue(Helper.isReturnedListTheExpectedList(returnedList, table.asLists(String.class)));
    }

    private String getPropertyInNodeListByName(String propertyName, NodeList nodeList){
        if(nodeList.getLength() == 0){
            return null;
        }
        for(int i= 0; i<nodeList.getLength(); i++){
            Node subElem = (Node) nodeList.item(i);
            if(subElem.getNodeName().equals(propertyName)){
                return subElem.getValue();
            }
        }
        return null;
    }

    /**
     * Send a request "SearchFile" and return the cooid of file, if any file was found.
     * If there are more than 1 file found, an error will be returned.
     * @param endpointUrl url of endpoint
     * @param dmsUsername username of DMS user
     * @param fileTitle name (shortname) of the file
     * @param apentryCoodId cooid of apentry
     * @return cooid of file if there exists a file with this name
     * @throws SOAPException exception if any SOAP error occurs
     */
    public String getFileCooIdByNameAndApentry(String endpointUrl, String dmsUsername, String apentryCoodId, String fileTitle) throws SOAPException{
        HashMap<String, Object> valuesForSearchFileRequest = new HashMap<>() {{
            put("userlogin", dmsUsername);
            put("apentry", apentryCoodId);
            put("objmlname", fileTitle);
        }};

        ArrayList<String> listOfResults = callSearchMethod(endpointUrl, valuesForSearchFileRequest, "SearchFileGI");
        if(listOfResults == null){
            return null;
        }
        if(listOfResults.size() > 1){
            System.err.println("There are more than 1 elements was found. Please edit name.");
            Assert.fail();
            return null;
        }else{
            return listOfResults.get(0);
        }
    }

    /**
     * Send a request "SearchProcedureGI" and return the cooid of file, if any file was found.
     * If there are more than 1 procedure found, an error will be returned.
     * @param endpointUrl url of endpoint
     * @param dmsUsername username of DMS user
     * @param fileCooId cooid of file
     * @param procedureTitle name (shortname) of the procedure
     * @return cooid of procedure if there exists a file with this name
     * @throws SOAPException exception if any SOAP error occurs
     */
    public String getProcedureByNameAndFileId(String endpointUrl, String dmsUsername, String fileCooId, String procedureTitle) throws SOAPException {
        HashMap<String, Object> valuesForSearchProcedureRequest = new HashMap<>() {{
            put("userlogin", dmsUsername);
            put("referrednumber", fileCooId);
            put("objmlname", procedureTitle);
        }};
        ArrayList<String> listOfResults = callSearchMethod(endpointUrl, valuesForSearchProcedureRequest, "SearchProcedureGI");
        if(listOfResults == null){
            return null;
        }
        if(listOfResults.size() > 1){
            System.err.println("There are more than 1 elements was found. Please edit name.");
            Assert.fail();
            return null;
        }else{
            return listOfResults.get(0);
        }
    }

    /**
     * Generic function to call a search method and return a list of searched elements
     * @param endpointUrl url of endpoint
     * @param values list of values for the call
     * @param nameOfSearchMethod name of the search method, e.g. SearchProcedureGI
     * @return list of searched elements, else null
     * @throws SOAPException exception if any SOAP error occurs
     */
    public ArrayList<String> callSearchMethod(String endpointUrl, HashMap<String, Object> values, String nameOfSearchMethod) throws SOAPException {
        if(values.isEmpty() || nameOfSearchMethod.isEmpty() || endpointUrl.isEmpty()){
            return null;
        }
        requestSOAPWebservice(endpointUrl, nameOfSearchMethod, null, values, false, false);
        Node listOfResultNodes = getNodeFromResponseByName("giobjecttype");
        if(isValueInResponse("status", "0") && listOfResultNodes != null){
            NodeList children = listOfResultNodes.getChildNodes();
            ArrayList<String> listOfCooIds = new ArrayList<>();
            for(int i = 0; i < children.getLength(); i++){
                listOfCooIds.add(getPropertyInNodeListByName("LHMBAI_15_1700_objaddress", children.item(i).getChildNodes()));
            }
            return listOfCooIds;
        }
        return null;
    }

    /**
     * Send a request "CreateFileGI" and return the cooid of file
     * @param apentryCoodId cooid of apentry
     * @param fileTitle name (shortname) of the file
     * @return coodid of the file (if request was successfully) else null
     * @throws SOAPException exception if any SOAP error occurs
     */
    public String createFileInApentry(String endpoint, String apentryCoodId, String fileTitle) throws SOAPException {
        //create file
        HashMap<String, Object> valuesForCreateFiles = new HashMap<>() {{
            put("userlogin", PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "dms.defaultuser"));
            put("apentry", apentryCoodId);
            put("shortname", fileTitle);
        }};
        return callCreateMethod(endpoint, valuesForCreateFiles, "CreateFileGI");
    }

    /**
     * Create procedure in file
     * @param endpoint url of endpoint
     * @param fileCoodId cooid of file
     * @param procedureTitle title of the procedure
     * @return cooid of the procedure
     * @throws SOAPException exception if any SOAP error occurs
     */
    public String createProcedureInFile(String endpoint, String fileCoodId, String procedureTitle) throws SOAPException {
        //create file
        HashMap<String, Object> valuesForCreateFiles = new HashMap<>() {{
            put("userlogin", PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "dms.defaultuser"));
            put("referrednumber", fileCoodId);
            put("shortname", procedureTitle);
        }};
        return callCreateMethod(endpoint, valuesForCreateFiles, "CreateProcedureGI");
    }

    public String createDocumentInProcedure(String endpoint, String procedureCooId, String documentTitle, String documentType) throws SOAPException {
        HashMap<String, Object> valuesForCreateDocumentRequest = new HashMap<>() {{
            put("userlogin", PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "dms.defaultuser"));
            put("referrednumber", procedureCooId);
            put("shortname", documentTitle);
        }};
        return callCreateMethod(endpoint, valuesForCreateDocumentRequest, "Create" + documentType  + "GI");
    }

    /**
     * Generic function to call a create method and return the cooid of searched element
     * @param endpoint url of endpoint
     * @param values list of values for the call
     * @param nameOfMethod name of create method, e.g. CreateFileGI
     * @return cooid of search element, else null
     * @throws SOAPException exception if any SOAP error occurs
     */
    public String callCreateMethod(String endpoint, HashMap<String, Object> values, String nameOfMethod) throws SOAPException {
        if(values.isEmpty() || nameOfMethod.isEmpty() || endpoint.isEmpty()){
            return null;
        }
        requestSOAPWebservice(endpoint, nameOfMethod, null, values, false, false);
        if(isValueInResponse("status", "0")){
            return getAttributeValue("objid");
        }else{
            return null;
        }
    }

    public List<HashMap<String, Object>> callReadMethod(String endpoint, HashMap<String, Object> values, String nameOfMethod, String returnParameter) throws SOAPException {
        if(values.isEmpty() || nameOfMethod.isEmpty() || endpoint.isEmpty()){
            return null;
        }
        requestSOAPWebservice(endpoint, nameOfMethod, null, values, false, false);
        if(isValueInResponse("status", "0")){
            //create List of results
            Node requiredNode = getNodeFromResponseByName(returnParameter);
            if(requiredNode == null){
                return null;
            }
            if(requiredNode.getNodeType() == Node.ELEMENT_NODE){
                return Converter.convertNodeListToList(requiredNode.getChildNodes());
            }
        }
        return null;
    }

    public boolean isDocumentFromTypeAndExists(String endpoint, String documentCooid, String calledMethod) throws SOAPException {
        if(documentCooid == null || endpoint == null){
            return false;
        }

        HashMap<String, Object> valuesForSearchProcedureRequest = new HashMap<>() {{
            put("userlogin", PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "dms.defaultuser"));
            put("objaddress", documentCooid);
        }};
        callReadMethod(endpoint, valuesForSearchProcedureRequest, calledMethod, "giobjecttype");
        return isValueInResponse("status", "0");
    }

    public void compareFileContent(String attribute, String filename) throws SOAPException {
        HashMap<String, File> mapOfTestDocuments = createFileMap(filename);
        assertEquals(1, mapOfTestDocuments.size());

        String value = getValueInResponse(attribute);
        assertTrue(mapOfTestDocuments.entrySet().stream().findFirst().isPresent());

        File expectedFile = mapOfTestDocuments.entrySet().stream().findFirst().get().getValue();
        assertEquals(Converter.encodeFileToBase64(expectedFile), value);
    }

    /**
     * Generate Maps with data and call method to send a SOAP message to webservice.
     * @param endpointUrl url of webservice
     * @param nameOfCalledProcedure name of action that will be called in DMS
     * @param soapValues list of all sent documents
     * @param soapValues HashMap with all data values
     * @param isMtomRequest true if the message will be sent with MTOM mechanism else false (documents will be encoded in Base64)
     */

    public SOAPMessage requestSOAPWebserviceExtended(
            String endpointUrl,
            String nameOfCalledProcedure,
            String documentsList,
            HashMap<String, Object> soapValues,
            boolean isMtomRequest,
            boolean useOneWrappingElemAroundFile) {

        assertNotNull(soapValues);
        nameOfCalledProcedure = Helper.getValueFromDataServiceIfExists(nameOfCalledProcedure);

        HashMap<String, File> mapOfDocuments = null;
        if (documentsList != null && !documentsList.trim().isEmpty()) {
            mapOfDocuments = createFileMap(documentsList);
        }

        System.out.println("SOAP Endpoint URL: " + endpointUrl);
        System.out.println("SOAP Action: " + nameOfCalledProcedure);
        System.out.println("SOAP Parameter (soapValues): " + soapValues);

        if (isMtomRequest) {
            response = soapService.requestSOAPWebserviceWithMTOM(soapValues, nameOfCalledProcedure, endpointUrl, mapOfDocuments);
        } else {
            response = soapService.requestSOAPWebserviceExtended(endpointUrl, nameOfCalledProcedure, soapValues, mapOfDocuments, useOneWrappingElemAroundFile);
        }

        return response;
    }




}
