/*
 * Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
 * der Landeshauptstadt München, 2023
 */
package steps.helpers;

import io.cucumber.core.internal.com.fasterxml.jackson.databind.ObjectMapper;
import io.cucumber.datatable.DataTable;
import org.w3c.dom.NodeList;

import jakarta.xml.soap.AttachmentPart;
import jakarta.xml.soap.Node;
import jakarta.xml.soap.SOAPException;
import jakarta.xml.soap.SOAPMessage;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

import static org.junit.jupiter.api.Assertions.assertTrue;


public class Converter {

    /**
     * Check is input string is an Integer
     * @param input string
     * @return true if the input string is from type an Integer, else false
     */
    private static boolean isParsableToInt(String input) {
        try {
            Integer.parseInt(input);
            return true;
        } catch (final NumberFormatException e) {
            return false;
        }
    }

    /**
     * Check is input string is a double
     * @param input string
     * @return true if the input string is from type a double, else false
     */
    private static boolean isParsableToDouble(String input) {
        try {
            Double.parseDouble(input);
            return true;
        } catch (final NumberFormatException e) {
            return false;
        }
    }

    /**
     * Convert the value of a string to specific type (object)
     * @param value as string
     * @return object (specific type)
     */
    private static Object convertStringToObject(String value){
        if(value == null || value.equals("null")){
            return null;
        }
        if(Objects.equals(value, "false") || Objects.equals(value, "true")) {
            //check if value is a boolean
            return Boolean.parseBoolean(value);
        }else if(isParsableToInt(value)){
            return Integer.parseInt(value);
        }else if(isParsableToDouble(value)){
            return Double.parseDouble(value);
        }else if(value.startsWith("[") && value.endsWith("]")){
            //convert to list with strings
            ArrayList<Object> arrayList = new ArrayList<>();
            String[] valuesInList = value.substring(1, value.length() - 2).split("\\s*,\\s*");
            for (String s : valuesInList) {
                arrayList.add(convertStringToObject(s.trim()));
            }
            return arrayList;
        }/**else if(value.startsWith("{") && value.endsWith("}")){
            //we need to add this, if we have objects in json message
            //actually an error occurs, because programs want to replace object with saved data in DataService
            HashMap<String, Object> objectMap = new HashMap<>();
            String[] valuesSplitted = value.substring(1, value.length() - 2).split("\\s*,\\s*");
            for (String s : valuesSplitted) {
                objectMap.put(s.substring(2, s.indexOf(":") - 1), convertStringToObject(s.substring(s.indexOf(":") + 1, s.length() -1)));
            }
            return objectMap;
        }**/
        return value;
    }

    /**
     * Convert values of a data table to a hash map
     * @param headerRow header row with the ids/names of values
     * @param values row with values
     * @return converted values as hash map
     */
    public static HashMap<String, Object> convertValuesToHashMap(List<String> headerRow, List<String> values){
        HashMap<String, Object> convertedValues = new HashMap<>();
        for(int i = 0; i < headerRow.size(); i++){
            //check if value was stored in DataService
            String value = Helper.getValueFromDataServiceIfExists(values.get(i));
            convertedValues.put(headerRow.get(i), convertStringToObject(value));
        }
        return convertedValues;
    }

    public static List<HashMap<String, Object>> convertListOfValuesFromDataTable(DataTable table){
        List<HashMap<String, Object>> listOfValues = new ArrayList<>();
        List<List<String>> rows = table.asLists(String.class);
        List<String> headerRow = rows.get(0);

        for(int i = 1; i < rows.size(); i++){
            listOfValues.add(convertValuesToHashMap(headerRow, rows.get(i)));
        }
        return listOfValues;
    }

    /**
     * Convert a node list to a list of hash maps
     * @param list the node list
     * @return the list as hash map
     */
    public static List<HashMap<String, Object>> convertNodeListToList(NodeList list){
        List<HashMap<String, Object>> listOfNodes = new ArrayList<>();
        for(int i = 0; i < list.getLength(); i++){
            Node subElem = (Node) list.item(i);
            //iterate throw the child elements and save this as HashMap
            NodeList childrenOfSubElem = subElem.getChildNodes();
            HashMap<String, Object> hashOfChild = new HashMap<>();
            for(int j = 0; j < childrenOfSubElem.getLength(); j++){
                Node childValue = (Node) childrenOfSubElem.item(j);
                hashOfChild.put(childValue.getNodeName(), convertStringToObject(childValue.getValue()));
            }
            listOfNodes.add(hashOfChild);
        }
        return listOfNodes;
    }

    /**
     * Convert the DataTable in HashMap.
     * Replace (if this is necessary) the saved values in DataService with the value.
     * @param table of values (as DataTable)
     * @return a HashMap with all values
     */
    public static HashMap<String, Object> convertDataTableToHashMap(DataTable table){
        Map<String, String> dataTable = table.asMap(String.class, String.class);

        HashMap<String, Object> hashMap = new HashMap<>();

        for (Map.Entry<String, String> entry : dataTable.entrySet()) {
            //if we saved data in DataService, add this value, else not
            String value = Helper.getValueFromDataServiceIfExists(entry.getValue());
            hashMap.put(entry.getKey(), convertStringToObject(value));
        }
        //remove first element in table, if that contains "Attribut" (this is the header of table)
        hashMap.remove("Attribut");
        return hashMap;
    }

    /**
     * convert a soap message to a readable string
     * @param message soap message
     * @return the message as string
     * @throws SOAPException
     * @throws IOException
     */
    public static String convertSoapMessageInString(SOAPMessage message) throws SOAPException, IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        message.writeTo(out);
        return out.toString();
    }

    public static String encodeFileToBase64(File file) {
        try {
            byte[] fileContent = Files.readAllBytes(file.toPath());
            return Base64.getEncoder().encodeToString(fileContent);
        } catch (IOException e) {
            throw new IllegalStateException("Could not read file " + file, e);
        }
    }

    public static String convertAttachmentInBase64(AttachmentPart attachment) throws SOAPException {
        if(attachment != null && attachment.getRawContentBytes() != null){
            return Base64.getEncoder().encodeToString(attachment.getRawContentBytes());
        }
        return "";
    }

    /**
     * Convert a list of documents (separated with the char ";") in a HashMap of files
     * @param folderOfTestdataAbsolutePath absolute path to the documents
     * @param documents name of documents separated with ";"
     * @return map of files (id is the document name, value is the file)
     */
    public static HashMap<String, File> convertNameOfDocumentsToFileMap(String folderOfTestdataAbsolutePath, String documents) {
        HashMap<String, File> mapOfTestDocuments = new HashMap<>();

        //check if file exists and add file to hashmap
        if (!documents.trim().isEmpty()) {
            String[] filesNames = documents.split("\\s*;\\s*");
            for (String fileName : filesNames) {
                File fileObj = new File(folderOfTestdataAbsolutePath + "/" + fileName);
                assertTrue(fileObj.exists());

                mapOfTestDocuments.put(fileName, fileObj);
            }
        }
        return mapOfTestDocuments;
    }






























    private static final ObjectMapper mapper = new ObjectMapper();

    public static Map<String, Object> convertExtDataTableToHashMap(DataTable table) {
        Map<String, Object> result = new HashMap<>();

        for (Map<String, String> row : table.asMaps(String.class, String.class)) {
            String key = row.get("Attribut");
            String value = row.get("Wert");

            if (isJson(value)) {
                try {
                    Object jsonObj = mapper.readValue(value, Object.class);
                    result.put(key, jsonObj);
                } catch (Exception e) {
                    throw new RuntimeException("Fehler beim Parsen von JSON für Attribut: " + key, e);
                }
            } else {
                result.put(key, value);
            }
        }
        return result;
    }

    private static boolean isJson(String value) {
        if (value == null) return false;
        String trimmed = value.trim();
        return (trimmed.startsWith("{") && trimmed.endsWith("}")) ||
                (trimmed.startsWith("[") && trimmed.endsWith("]"));
    }
}
