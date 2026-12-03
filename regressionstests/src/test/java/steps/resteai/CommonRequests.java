package steps.resteai;

import frameworkapi.BaseRequest;
import helper.AuthenticationHelper;
import helper.BodyHelper;
import helper.HeaderHelper;
import helper.RequestHelper;
import io.cucumber.datatable.DataTable;
import io.restassured.RestAssured;
import io.restassured.builder.MultiPartSpecBuilder;
import io.restassured.path.json.JsonPath;
import io.restassured.response.Response;
import io.restassured.specification.RequestSpecification;
import model.HeaderAuthentication;
import model.Oper;
import org.json.JSONException;
import org.json.JSONObject;
import org.junit.Assert;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import services.DataServiceSingleton;
import services.PropertyService;
import steps.helpers.Converter;
import steps.helpers.Helper;


import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.charset.StandardCharsets;
import java.io.IOException;

import java.io.File;
import java.nio.file.Paths;
import java.util.*;

import static org.hamcrest.Matchers.*;
import static org.hamcrest.Matchers.hasItems;
import static org.junit.jupiter.api.Assertions.*;



public class CommonRequests extends BaseRequest {


    private final Logger log = LoggerFactory.getLogger(CommonRequests.class);
    public static final String PROPERTIES_FILE_NAME = "resteai";
    public Object postRequestSchickenMitDenDateien;

    /**
     * Generate a JSON message from data table. The header of table are the ids and one row of table are the data.
     *
     * @param table with the data for JSON message
     * @return JSON message as string
     */
    public JSONObject generateJsonMessage(DataTable table) throws JSONException {
        assertNotNull(table);

        List<List<String>> rows = table.asLists(String.class);
        //check if first row is empty -> we have an empty table
        if (rows.size() == 1 && rows.get(0).get(0) == null) {
            return new JSONObject();
        } else {
            //convert DataTable to HashMap
            HashMap<String, Object> valuesAsMap = Converter.convertDataTableToHashMap(table);

            //convert to JSON object
            return new JSONObject(valuesAsMap);
        }
    }


    /**
     * Evaluate the response code with expected code.
     * @param expectedCode the code that is expected
     */
    public void evaluateResponseCode(String expectedCode) {
        Assert.assertNotNull(getResponse());
        Response response = getResponse();
        Assert.assertEquals("\nFehlermeldung:\n" + getResponse().body().asPrettyString() + "\n", Integer.parseInt(expectedCode), response.statusCode());
    }

    /**
     * Replace the placeholder with the coo-id
     * @param endpoint the url of the endpoint
     * @param cooid coo-id that will be replaced
     * @return the endpoint url with the coo-id and no placeholder
     */
    public String replaceSquareBracketWithCooID(String endpoint, String cooid) {
        return endpoint.replace("<cooid>", cooid);
    }

    /**
     * Evaluate an attribute in the response body has an expected value
     * @param attribute the attribute that will be evaluated
     * @param value required value
     */
    public void evaluateResponseBody(String attribute, String value) {
        Assert.assertNotNull(getResponse());
        Response response = getResponse();
        if (Objects.equals(value, "null")) {
            value = null;
        }
        response.then().body(attribute, equalTo(value));
    }

    /**
     * Evaluate an attribute in the response body has an expected value
     * @param attribute the attribute that will be evaluated
     * @param value required value (as int)
     */
    //overloads
    public void evaluateResponseBody(String attribute, int value) {
        Assert.assertNotNull(getResponse());
        Response response = getResponse();

        response.then().body(attribute, equalTo(value));
    }

    /**
     * Check if the response body contains an expected value
     * @param attribute the attribute that will be evaluated
     * @param value required value that must be contained in response
     */
    public void responseBodyFuzzyMatching(String attribute, String value) {
        Assert.assertNotNull(getResponse());
        Response response = getResponse();
        response.then().body(attribute, containsString(value));
    }

    /**
     * Check for every entry in the DataTable that the attribute exists in the response body with the value
     * @param dataTable table of attributes and values
     */
    public void evaluateResponseBodyTable(DataTable dataTable) {
        Response response = getResponse();
        Assert.assertNotNull(response);

        HashMap<String, Object> dataTableAsMap = Converter.convertDataTableToHashMap(dataTable);

        for (Map.Entry<String, Object> zeile : dataTableAsMap.entrySet()) {
            Object wert = zeile.getValue();   //-> wert
            response.then().body(zeile.getKey(), equalTo(wert));
        }
    }

    /**
     * Check for every entry in the DataTable that the attribute exists in the response body with the value
     * first from each value from the data table \\r\\n has to be changed to \r\n because
     * gherkin makes from a \r\n -> \\r\n
     * @param dataTable table of attributes and values
     */
    public void evaluateResponseBodyTableMultiline(DataTable dataTable) {
        Response response = getResponse();
        Assert.assertNotNull(response);

        HashMap<String, Object> dataTableAsMap = Converter.convertDataTableToHashMap(dataTable);

        for (Map.Entry<String, Object> zeile : dataTableAsMap.entrySet()) {
            String rawValue = zeile.getValue().toString();
            String expectedValue = rawValue.replace("\\r", "\r").replace("\\n", "\n");
            response.then().body(zeile.getKey(), equalTo(expectedValue));
        }
    }

    /**
     * Check if value of attribute is empty
     * @param attribute name of attribute that will be checked (and must be empty)
     */
    public void responseBodyAttributLeer(String attribute) {
        Assert.assertNotNull(getResponse());
        Response response = getResponse();
        JsonPath jsonPathEvaluator = response.jsonPath();
        List<HashMap<String, Object>> contentObjects = jsonPathEvaluator.getList(attribute);

        assertEquals(0, contentObjects.size());
    }

    /**
     * Check if the response has a list of expected attributes and values
     * @param attributeList list of attributes
     * @param attributeElem attribut which the values contain
     * @param values values of attribute
     */
    public void  responseAttributeListe(String attributeList, String attributeElem, String values) {
        Assert.assertNotNull(getResponse());
        Response response = getResponse();
        if (values.isEmpty()) {
            //we have an empty list of documents
            response.then().body(attributeList + "." + attributeElem, hasSize(0));
        } else {
            String[] filesNames = values.split("\\s*;\\s*");
            response.then().body(attributeList + "." + attributeElem, hasItems(filesNames));
        }
    }

    /**
     * Check if the response contains under an attribute a list of values
     * @param attribute name of attribute that will be checked
     * @param dataTable list of values
     */
    public void responseAttributVergleichListe(String attribute, DataTable dataTable) {
        Response response = getResponse();

        Assert.assertNotNull(response);
        JsonPath jsonPathEvaluator = response.jsonPath();
        List<HashMap<String, Object>> contentObjects = jsonPathEvaluator.getList(attribute);

        List<List<String>> requiredElementsList = dataTable.asLists(String.class);

        if (!requiredElementsList.isEmpty()) {
            assertNotNull(contentObjects);
        }

        List<String> headerRow = requiredElementsList.get(0);
        //index start bei 1 damit header übersprungen wird
        for (int i = 1; i < requiredElementsList.size(); i++) {
            List<String> currentRow = requiredElementsList.get(i);
            HashMap<String, Object> currentRowAsHashMap = Converter.convertValuesToHashMap(headerRow, currentRow);
            assertTrue(Helper.isElementInList(contentObjects, currentRowAsHashMap));
        }
    }

    /**
     * Save the attribute in DataService. With the DataService we can save data for other test steps (e.g. data cooid)
     * @param nameOfAttribute name of the attribute that will be saved
     */
    public void responseAttributAbspeichern(String nameOfAttribute, String nameInDataService) {
        Assert.assertNotNull(getResponse());
        Response response = getResponse();
        JsonPath jsonPathEvaluator = response.getBody().jsonPath();
        String valueOfAttribute = jsonPathEvaluator.get(nameOfAttribute);
        assertNotNull(valueOfAttribute);
        if(nameInDataService == null){
            DataServiceSingleton.getInstance().addData(nameOfAttribute, valueOfAttribute);
        }else{
            DataServiceSingleton.getInstance().addData(nameInDataService, valueOfAttribute);
        }

    }

    /**
     * Save file content from JSON response of the REST API in the DataServiceSingleton
     * @param nameOfParameterDataService name of the Parameter in DataService
     */
    public void saveFileContentFromResponseInDataService(String nameOfParameterDataService){
        Response response = getResponse();
        if (Objects.equals(response.getContentType(), "application/json") ){
            DataServiceSingleton.getInstance().addData(nameOfParameterDataService,
                    response.jsonPath().getString("giattachmenttype.fileContent"));
        } else {
            DataServiceSingleton.getInstance().addData(nameOfParameterDataService, response.asString());

        }
    }

    /**
     * Get the name of documents and generate a Hasp Map of files
     * @param documents name of documents seperated with ";"
     * @return a map of files (id is the document name)
     */
    public HashMap<String, File> createFileMap(String documents) {
        //get the path to files
        Path folderOfTestdata = Paths.get("src", "test", "resources", PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "testfiles.foldername"));
        return Converter.convertNameOfDocumentsToFileMap(folderOfTestdata.toFile().getAbsolutePath(), documents);
    }

    public void putRequestSchickenMitDateienUndDerCooID(String endpoint, String cooid, String testDocuments, DataTable dataTable) throws JSONException, IOException {
       JSONObject bodyMessage = generateJsonMessage(dataTable);

        HashMap<String, File> mapOfTestDocuments = createFileMap(testDocuments);
        String utf8EncodedString = encodeMsgInUTF8(bodyMessage.toString());

        //add json message as multipart
        RequestSpecification requestSpecification = RequestHelper.getRequestSpecification();
        requestSpecification.multiPart("params",utf8EncodedString);

        //add the test files
        if (mapOfTestDocuments != null) {
            for (String key : mapOfTestDocuments.keySet()) {
                requestSpecification.multiPart("giattachmenttype", mapOfTestDocuments.get(key),"application/pdf");
            }
        }
        //nutze baserequest post für korrekt weiterleitung von der response
        RequestHelper.setRequestSpecification(requestSpecification);
        requestSchicken(endpoint, Oper.PUT);
    }

    public void postRequestSchickenMitDateien(String endpoint, String testDocuments, DataTable dataTable){
        JSONObject bodyMessage = generateJsonMessage(dataTable);

        HashMap<String, File> mapOfTestDocuments = createFileMap(testDocuments);
        String utf8EncodedString = encodeMsgInUTF8(bodyMessage.toString());

        //add json message as multipart
        RequestSpecification requestSpecification = RequestHelper.getRequestSpecification();
        requestSpecification.multiPart("params",utf8EncodedString);

        //add the test files
        if (mapOfTestDocuments != null) {
            for (String key : mapOfTestDocuments.keySet()) {
                requestSpecification.multiPart("giattachmenttype", mapOfTestDocuments.get(key),"application/pdf");
            }
        }
        //nutze baserequest post für korrekt weiterleitung von der response
        RequestHelper.setRequestSpecification(requestSpecification);
        requestSchicken(endpoint, Oper.POST);
    }

    /**
     * Send a PUT request to API server
     * @param endpointName name of the endpoint that will be saved in properties file (will be read from that properties file)
     * @param cooid id of the element
     * @param table table of data that will be sent to server
     * @throws JSONException exception if there is an JSON failure
     */
    public void putRequestSchickenMitTableBody(String endpointName, String cooid, DataTable table) throws JSONException {
        cooid = Helper.getValueFromDataServiceIfExists(cooid);

        String endpoint = replaceSquareBracketWithCooID(Objects.requireNonNull(PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, endpointName)), cooid);

        JSONObject bodyMessage = generateJsonMessage(table);

        //set Content-Types
        RequestHelper.setzeContentType("charset=utf-8");
        RequestHelper.setzeContentType("application/json");

        BodyHelper.setBodyString(encodeMsgInUTF8(bodyMessage.toString()));

        requestSchicken(endpoint, Oper.PUT);
    }

    /**
     * Encode the message in UTF-8
     * @param message the message that must be encoded in UTF-8
     * @return the message encoded in UTF-8
     */
    public String encodeMsgInUTF8(String message) {
        //encode the message in UTF-8
        byte[] bytes = message.getBytes(StandardCharsets.UTF_8);
        return new String(bytes, StandardCharsets.UTF_8);
    }

    /**
     * Initialize the credentials and base url
     */
    public void hookInitialisieren() {
        credentials();
        baseURLsetzen();
    }

    /**
     * Set the credentials
     */
    public void credentials() {
        String username = PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "serviceuser.username");
        String password = PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "serviceuser.pwd");
        RequestHelper.setRequestSpecification(AuthenticationHelper.setParametersAndAuthorization(HeaderAuthentication.BASIC_AUTH, username, password));

        HeaderHelper.headerHinzufuegen("Accept", "application/json");
        HeaderHelper.headerHinzufuegen("userlogin", PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "dms.defaultuser"));
        log.debug(HeaderHelper.getHeadersAsList().toString());
    }

    /**
     * Set the base url (property "local.baseurl" in properties file)
     */
    public void baseURLsetzen() {
        RestAssured.baseURI = PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "local.baseurl");

        String baseURL = PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "local.baseurl");
        RequestHelper.setzeBaseURL(baseURL);
    }

    /**
     * Compare the file identity by size and byte content.
     * Read file content from response json and compare to the file from the test.
     * @param fileName name of the file that will be compared (file need to be stored under folder "testdocuments")
     */
    public void verifyFileIdentityWithResponseAndFilname(String fileName) {
        Response response = getResponse();
        String actualFileContentBase64 = response.jsonPath().getString("giattachmenttype.fileContent");
        assertNotNull(actualFileContentBase64, "Filecontent missing");
        byte[] actualFile = Base64.getDecoder().decode(actualFileContentBase64);

        HashMap<String, File> mapOfTestDocuments = createFileMap(fileName);
        assertEquals(1, mapOfTestDocuments.size());

        assertTrue(mapOfTestDocuments.entrySet().stream().findFirst().isPresent());

        File expectedFile = mapOfTestDocuments.entrySet().stream().findFirst().get().getValue();

        assertEquals(expectedFile.length(), actualFile.length);

        assertEquals(Converter.encodeFileToBase64(expectedFile),actualFileContentBase64);
    }

    /**
     * Compare the file size of the response body with the handed over file size
     * @param size expected file size (in Bytes)
     */
    public void responseCompareFileSize(int size){
        Response response = getResponse();
        byte[] downloadedFile = response.then().extract().asByteArray();
        assertEquals(size, downloadedFile.length);
    }

    public void responseAttributVergleichenBody(String attribute, DataTable table) {
        Response response = getResponse();

        Assert.assertNotNull(response);
        JsonPath jsonPathEvaluator = response.jsonPath();
        HashMap<String, Object> metadataObject = jsonPathEvaluator.get(attribute);
        assertNotNull(metadataObject);

        List<List<String>> expectedElementsList = table.asLists(String.class);

        for (int i = 1; i < expectedElementsList.size(); i++) {
            List<String> row = expectedElementsList.get(i);
            String fieldName = row.get(0);   // z.B. "objaddress"
            String expectedValue = row.get(1); // z.B. "string"

            String currentValue = null;

            Object actualValueObj = metadataObject.get(fieldName);

            // TODO: Which Java Version to use? 17?
            // if the JSON contains a list, its key is "string"
            if (actualValueObj instanceof Map<?, ?> metadata) {
                Object stringWert = metadata.get("string");

                if (stringWert instanceof List<?> liste) {
                    Object element = liste.get(0);

                        if (element instanceof String text) {
                            currentValue = element.toString();
                        }
                    }
                }
            else if (actualValueObj instanceof String text) {
                currentValue = String.valueOf(actualValueObj);
            }
            assertNotNull(actualValueObj.toString());
            assertEquals(
                    expectedValue,
                    currentValue
            );
        }
    }

    public void putRequestSchickenMitTableBodyUndSchriftstueck(String endpointName, String cooid, String document, DataTable table) {

        cooid = Helper.getValueFromDataServiceIfExists(cooid);

        String endpoint = replaceSquareBracketWithCooID(Objects.requireNonNull(PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME , endpointName)), cooid);

        JSONObject bodyMessage = generateJsonMessage(table);
        String utf8EncodedString = encodeMsgInUTF8(bodyMessage.toString());

       RequestSpecification requestSpecification = RequestHelper.getRequestSpecification();
       MultiPartSpecBuilder multiPartSpecBuilder = new MultiPartSpecBuilder(utf8EncodedString);
       multiPartSpecBuilder.controlName("data").mimeType("application/json").charset("UTF-8");
       requestSpecification.multiPart(multiPartSpecBuilder.build());

       HashMap<String, File> mapOfTestDocuments = createFileMap(document);
        //add the test files
        if (mapOfTestDocuments != null) {
            for (String key : mapOfTestDocuments.keySet()) {
                requestSpecification.multiPart(key, mapOfTestDocuments.get(key));
            }
        }
        RequestHelper.setRequestSpecification(requestSpecification);

        requestSchicken(endpoint, Oper.PUT);
    }
}
