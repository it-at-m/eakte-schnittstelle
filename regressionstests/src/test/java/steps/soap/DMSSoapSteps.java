/*
 * Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
 * der Landeshauptstadt München, 2024
 */
package steps.soap;

import io.cucumber.core.internal.com.fasterxml.jackson.core.JsonProcessingException;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.de.Aber;
import io.cucumber.java.de.Angenommen;
import io.cucumber.java.de.Dann;
import io.cucumber.java.de.Und;
import io.cucumber.java.de.Wenn;
import io.cucumber.core.internal.com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.Assert;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import services.DataServiceSingleton;
import services.PropertyService;
import steps.helpers.Converter;
import steps.helpers.Helper;

import jakarta.xml.soap.SOAPException;

import java.io.IOException;
import java.util.*;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

public class DMSSoapSteps extends SoapStepImplementation{
    private static final String PROPERTIES_FILE_NAME = "dms";

    public DMSSoapSteps(){
        super(PROPERTIES_FILE_NAME);
    }

    private final Logger log = LoggerFactory.getLogger(DMSSoapSteps.class);

    private String getUrl(String system){
        String systemURL = PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, system);
        String endOfURL = PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "webservice.endofUrl");

        return systemURL + endOfURL;
    }

    /*
    *
    * Test implementations: Wenn
    *
     */

    @Wenn("der Nutzer im DMS auf dem System {string} über die Aktion {string} und den Schriftstücken {string} die Daten anlegt")
    public void derNutzerImDMSAufDemSystemUeberDieAktionUndDenSchriftstueckenDieDatenAnlegt(String systemName, String actionName, String documentsList, DataTable dataTable){
        requestSOAPWebservice(getUrl(systemName), actionName, documentsList, Converter.convertDataTableToHashMap(dataTable), false, false);
    }

    @Wenn("der Nutzer im DMS auf dem System {string} die Daten für die Aktion {string} abruft")
    public void derNutzerImDMSAufDemSystemDieDatenFuerDieAktionAbruft(String systemName, String actionName, DataTable dataTable) {
        requestSOAPWebservice(getUrl(systemName), actionName, null, Converter.convertDataTableToHashMap(dataTable), false, false);
    }

    @Wenn("der Nutzer im DMS auf dem System {string} über die Aktion {string} und den Schriftstücken {string} die Daten mit MTOM anlegt")
    public void derNutzerImDMSAufDemSystemUeberDieAktionUndDenSchriftstueckenDieDatenMitMTOMAnlegt(String systemName, String actionName, String documentsList, DataTable dataTable) {
        requestSOAPWebservice(getUrl(systemName), actionName, documentsList, Converter.convertDataTableToHashMap(dataTable), true, false);
    }

    /**
     * Use this step if there is only one document, and we don't need the parameter "LHMBAI_15_1700_GIAttachmentType" wrapped around the file content
     * @param systemName name of the DMS system
     * @param actionName name of the called action
     * @param documentName name of document
     * @param dataTable table of sent data
     */
    @Wenn("der Nutzer im DMS auf dem System {string} über die Aktion {string} und einem Schriftstück {string} die Daten anlegt")
    public void derNutzerImDMSAufDemSystemÜberDieAktionUndEinemSchriftstückDieDatenAnlegt(String systemName, String actionName, String documentName, DataTable dataTable) {
        requestSOAPWebservice(getUrl(systemName), actionName, documentName, Converter.convertDataTableToHashMap(dataTable), false, true);
    }

    @Wenn("der Nutzer den Wert des Attributes {string} von der Antwort der SOAP-Schnittstelle abspeichert")
    public void derNutzerDenWertDesAttributesVonDerAntwortDerSOAPSchnittstelleAbspeichert(String attribute) throws SOAPException {
        saveNodeFromResponse(attribute);
    }

    @Wenn("der Nutzer den Wert des Attributes {string} von der Antwort der SOAP-Schnittstelle unter der Bezeichnung {string} abspeichert")
    public void derNutzerDenWertDesAttributesVonDerAntwortDerSOAPSchnittstelleUnterDerBezeichnungAbspeichert(String attribute, String attributeNameInDataService) throws SOAPException {
        saveNodeFromResponseWithDefinedName(attribute, attributeNameInDataService);
    }

    /*
     *
     * Test implementations: Dann
     *
     */

    @Dann("wird bei der Antwort der SOAP-Anfrage beim Attribut {string} der Inhalt {string} zurückgegeben")
    public void wirdBeiDerAntwortDerSOAPAnfrageBeimAttributDerInhaltZurueckgegeben(String attribute, String value) throws SOAPException {
        checkIsValueEqualsInResponse(attribute, value);
    }

    @Dann("wird bei der Antwort der SOAP-Anfrage beim Attribut {string} nicht der Inhalt {string} zurückgegeben")
    public void wirdBeiDerAntwortDerSOAPAnfrageBeimAttributNichtDerInhaltZurueckgegeben(String attribute, String value) throws SOAPException {
        checkIsValueNotEqualsInResponse(attribute, value);
    }

    @Dann("wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut {string} zurückgegeben und ein Element enthält die Daten")
    public void wirdBeiDerAntwortDerSOAPAnfrageEineListeImAttributZurueckgegebenUndEinElementEnthaeltDieDaten(String attribute, DataTable table) throws SOAPException {
        checkIsNodeInListOfResponse(attribute, table);
    }

    @Dann("wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut {string} mit {int} Elementen zurückgegeben")
    public void wirdBeiDerAntwortDerSOAPAnfrageEineListeImAttributMitElementenZurueckgegeben(String attribute, int requiredNumberOfElements) throws SOAPException {
        checkNumberOfChildren(attribute, requiredNumberOfElements);
    }

    @Dann("wird bei der Antwort der SOAP-Anfrage beim Attribut {string} eine Liste unter dem Attribut {string} und den Werten {string} zurückgegeben")
    public void wirdBeiDerAntwortDerSOAPAnfrageBeimAttributEineListeUnterDemAttributUndDenWertenZurueckgegeben(String attributeList, String attributeElem, String values) throws SOAPException {
        checkAreValuesInListOfResponse(attributeList, attributeElem, values);
    }

    @Dann("wird bei der Antwort der SOAP-Anfrage das Attribut {string} nicht zurückgegeben")
    @Und("bei der Antwort der SOAP-Anfrage wird das Attribut {string} nicht zurückgegeben")
    @Aber("bei der Antwort der SOAP-Anfrage wird das Attribute {string} nicht zurückgegeben")
    public void wirdBeiDerAntwortDerSOAPAnfrageDasAttributNichtZurueckgegeben(String attribute) throws SOAPException {
        checkIsAttributeNotInResponse(attribute);
    }

    @Dann("bei der Antwort der SOAP-Anfrage enthält das Attribut {string} eine Liste mit den Elementen")
    public void beiDerAntwortDerSOAPAnfrageEnthaeltDasAttributEineListeMitDenElementen(String attribute, DataTable table) throws SOAPException {
        checkIsListOfElementsInResponse(attribute, table);
    }

    @Dann("werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben")
    public void esWerdenBeiDerAntwortDerSOAPAnfrageDieFolgendenAttributeUndWerteZurueckGegeben(DataTable attributeWerte) throws SOAPException {
        HashMap<String, Object> dataTable = Converter.convertDataTableToHashMap(attributeWerte);


        for (Map.Entry<String, Object> zeile : dataTable.entrySet()) {
            Object wert = zeile.getValue();   //-> wert
            try{
                assertTrue(isValueInResponse(zeile.getKey(), wert.toString()));
            }catch(AssertionError e){
                String elementInResponseValue = getNodeFromResponseByName(zeile.getKey()) == null ? null : getNodeFromResponseByName(zeile.getKey()).getValue();
                log.info("Wrong value of property: \"" + zeile.getKey() + "\". Expected: " + wert + " but was: " + elementInResponseValue);
                throw e;
            }
        }
    }

    @Dann("werden bei der Antwort der SOAP-Anfrage unter dem Attribut {string} die Werte zurückgegeben")
    public void werdenBeiDerAntwortDerSOAPAnfrageUnterDemAttributDieWerteZurückgegeben(String attribute, DataTable attributeWerte) throws SOAPException {
        HashMap<String, Object> dataTable = Converter.convertDataTableToHashMap(attributeWerte);

        for (Map.Entry<String, Object> zeile : dataTable.entrySet()) {
            Object wert = zeile.getValue();
            try{
                assertTrue(isValueInResponse(attribute + "." + zeile.getKey(), wert.toString()));
            }catch(AssertionError | SOAPException e){
                String elementInResponseValue = getNodeFromResponseByName(attribute + "." + zeile.getKey()) == null ? null : getNodeFromResponseByName(attribute + "." + zeile.getKey()).getValue();
                log.info("Wrong value of property: \"" + zeile.getKey() + "\". Expected: " + wert + " but was: " + elementInResponseValue);
                throw e;
            }
        }
    }

    @Dann("werden bei der Antwort der SOAP-Anfrage die Attribute {string} nicht zurückgegeben")
    public void werdenBeiDerAntwortDerSOAPAnfrageDieAttributeNichtZurueckgegeben(String attributes) throws SOAPException {
        String[] attributesSplitted = attributes.split("\\s*;\\s*");
        for (String attribute : attributesSplitted) {
            assertNull(getNodeFromResponseByName(attribute));
        }
    }

    @Dann("enthält bei der Antwort der SOAP-Anfrage das Attribut {string} den Inhalt {string}")
    public void beiDerAntwortDerSOAPAnfrageEnthältDasAttributDenInhalt(String attribute, String value) throws SOAPException {
        checkAttributeContainsValue(attribute, value);
    }

    @Dann("wird bei der Antwort der SOAP-Anfrage unter dem Attribut {string} der gleiche Inhalt wie bei der Datei {string} zurückgegeben")
    public void wirdBeiDerAntwortDerSOAPAnfrageUnterDemAttributDerGleicheInhaltWieBeiDerDateiZurückgegeben(String attribute, String filename) throws SOAPException {
        compareFileContent(attribute, filename);
    }

    /*
     *
     * Test implementations: Angenommen
     *
     */

    @Angenommen("eine Sachakte mit dem Titel {string} unter dem Aktenplaneintrag mit der Coo-Adresse {string} auf dem System {string} existiert und die Coo-Adresse wird unter der Bezeichnung {string} abgespeichert")
    public void eineSachakteMitDemTitelUnterDemAktenplaneintragMitDerCooAdresseAufDemSystemExistiertUndDieCooAdresseWirdUnterDerBezeichnungAbgespeichert(String fileTitle, String apentryCoodId, String system, String nameOfValueInDataService) throws SOAPException {
        //Search file by name
        apentryCoodId = Helper.getValueFromDataServiceIfExists(apentryCoodId);
        fileTitle = Helper.getValueFromDataServiceIfExists(fileTitle);

        String cooidOfFile = getFileCooIdByNameAndApentry(getUrl(system), PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "dms.defaultuser"), apentryCoodId, fileTitle);
        if(cooidOfFile != null && !cooidOfFile.isEmpty()){
            DataServiceSingleton.getInstance().addData(nameOfValueInDataService, cooidOfFile);
        }else{
            createFileInApentry(getUrl(system), apentryCoodId, fileTitle);
            saveNodeFromResponseWithDefinedName("objid", nameOfValueInDataService);
        }
    }

    @Angenommen("ein Vorgang mit dem Titel {string} unter der Sachakte mit dem Titel {string} unter dem Aktenplaneintrag mit der Coo-Adresse {string} auf dem System {string} existiert und die Coo-Adresse wird unter der Bezeichnung {string} abgespeichert")
    public void einVorgangMitDemTitelUnterDerSachakteMitDemTitelUnterDemAktenplaneintragMitDerCooAdresseAufDemSystemExistiertUndDieCooAdresseWirdUnterDerBezeichnungAbgespeichert(String procedureTitle, String fileTitle, String apentryCoodId, String system, String nameOfValueInDataService) throws SOAPException {
        //search the cooid of the file with the title of file
        apentryCoodId = Helper.getValueFromDataServiceIfExists(apentryCoodId);
        procedureTitle = Helper.getValueFromDataServiceIfExists(procedureTitle);
        fileTitle = Helper.getValueFromDataServiceIfExists(fileTitle);

        String cooidOfFile = getFileCooIdByNameAndApentry(getUrl(system), PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "dms.defaultuser"), apentryCoodId, fileTitle);
        if(cooidOfFile == null || cooidOfFile.isEmpty()){
            cooidOfFile = createFileInApentry(getUrl(system), apentryCoodId, fileTitle);
            assertNotNull(cooidOfFile);
        }
        //search the procedure
        String cooidOfProcedure = getProcedureByNameAndFileId(getUrl(system), PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "dms.defaultuser"), cooidOfFile, procedureTitle);
        if(cooidOfProcedure == null || cooidOfProcedure.isEmpty()){
            //if procedure doesn't exist create a new procedure
            cooidOfProcedure = createProcedureInFile(getUrl(system), cooidOfFile, procedureTitle);
        }
        assertNotNull(cooidOfFile);
        DataServiceSingleton.getInstance().addData(nameOfValueInDataService, cooidOfProcedure);
    }

    @Angenommen("ein Vorgang mit dem Titel {string} unter der Sachakte mit der Coo-Adresse {string} auf dem System {string} existiert und die Coo-Adresse wird unter der Bezeichnung {string} abgespeichert")
    public void einVorgangMitDemTitelUnterDerSachakteMitDerCooAdresseUnterDemAktenplaneintragMitDerCooAdresseAufDemSystemExistiertUndDieCooAdresseWirdUnterDerBezeichnungAbgespeichert(String procedureTitle, String fileCooId, String system, String nameOfValueInDataService) throws SOAPException {
        procedureTitle = Helper.getValueFromDataServiceIfExists(procedureTitle);
        fileCooId = Helper.getValueFromDataServiceIfExists(fileCooId);

        assertNotNull(fileCooId);

        //search the procedure
        String cooidOfProcedure = getProcedureByNameAndFileId(getUrl(system), PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "dms.defaultuser"), fileCooId, procedureTitle);
        if(cooidOfProcedure == null || cooidOfProcedure.isEmpty()){
            //if procedure doesn't exist create a new procedure
            cooidOfProcedure = createProcedureInFile(getUrl(system), fileCooId, procedureTitle);
        }
        DataServiceSingleton.getInstance().addData(nameOfValueInDataService, cooidOfProcedure);
    }

    @Angenommen("es existieren {int} Akten mit dem Titel {string} unter dem Aktenplaneintrag mit der Coo-Adresse {string} auf dem System {string}")
    public void esExistierenAktenMitDemTitelUnterDemAktenplaneintragMitDerCooAdresseAufDemSystem(int numberOfFiles, String fileTitle, String apentryCoodId, String system) throws SOAPException {
        apentryCoodId = Helper.getValueFromDataServiceIfExists(apentryCoodId);
        fileTitle = Helper.getValueFromDataServiceIfExists(fileTitle);

        String finalApentryCoodId = apentryCoodId;
        String finalFileTitle = fileTitle;
        HashMap<String, Object> valuesForSearchFileRequest = new HashMap<>() {{
            put("userlogin", PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "dms.defaultuser"));
            put("apentry", finalApentryCoodId);
            put("objmlname", finalFileTitle);
        }};

        ArrayList<String> listOfResults = callSearchMethod(getUrl(system), valuesForSearchFileRequest, "SearchFileGI");
        if(listOfResults == null || listOfResults.size() <= numberOfFiles){
            //create files
            int numberOfExistingFiles = listOfResults == null ? 0 : listOfResults.size();
            for(int i = 0; i < numberOfFiles - numberOfExistingFiles; i++){
                String cooidOfFile = createFileInApentry(getUrl(system), apentryCoodId, fileTitle);
                assertNotNull(cooidOfFile);
            }
        }else {
            System.err.printf("Es wurden mehr als %d Elemente gefunden. Bitte den Namen bearbeiten.\n", numberOfFiles);
            Assert.fail();
        }
    }

    @Angenommen("der Nutzer speichert unter der Bezeichnung {string} eine zufällig generierten Wert")
    public void derNutzerSpeichertUnterDerBezeichnungEineZufälligGeneriertenWert(String nameOfValueInDataService) {
        DataServiceSingleton.getInstance().addData(nameOfValueInDataService, String.valueOf(UUID.randomUUID()));
    }

    @Angenommen("ein Dokument vom Typ {string} mit dem Titel {string} unter dem Vorgang mit Coo-Adresse {string} auf dem System {string} existiert und die Coo-Adresse wird unter der Bezeichnung {string} abgespeichert")
    public void einDokumentVomTypMitDemTitelUnterDemVorgangMitCooAdresseAufDemSystemExistiertUndDieCooAdresseWirdUnterDerBezeichnungAbgespeichert(String documentType, String documentTitle, String procedureCooid, String system, String nameOfValueInDataService) throws SOAPException {
        documentType = Helper.getValueFromDataServiceIfExists(documentType);
        documentTitle = Helper.getValueFromDataServiceIfExists(documentTitle);
        procedureCooid = Helper.getValueFromDataServiceIfExists(procedureCooid);

        //check which document type was selected
        String typeOfDocument;
        switch (documentType) {
            case "Eingang": typeOfDocument = "Incoming";
                break;
            case "Ausgang": typeOfDocument = "Outgoing";
                break;
            case "Intern": typeOfDocument = "Internal";
                break;
            default: typeOfDocument = null;
        }
        if(typeOfDocument == null){
            System.err.println("Der Dokumenttyp ist nicht korrekt gesetzt. Bitte wähle aus den Typen: \"Eingang\", \"Ausgang\" oder \"Intern\".");
            Assert.fail();
        }
        //call the method that get all the procedure content ("ReadProcedureGIObjects")
        String finalProcedureCooid = procedureCooid;
        HashMap<String, Object> valuesForSearchProcedureRequest = new HashMap<>() {{
            put("userlogin", PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "dms.defaultuser"));
            put("objaddress", finalProcedureCooid);
        }};

        List<HashMap<String, Object>> resultsOfProcedure = callReadMethod(getUrl(system), valuesForSearchProcedureRequest, "ReadProcedureGIObjects", "giobjecttype");

        if(resultsOfProcedure != null && !resultsOfProcedure.isEmpty()){
            //check the name of document
            for(HashMap<String, Object> resultOfProcedure : resultsOfProcedure){
                String nameOfDocument = resultOfProcedure.get("LHMBAI_15_1700_objname").toString();
                if(Helper.removeGeneratedDmsInformationInTitle(nameOfDocument).equals(documentTitle)){
                    //check if the object has the requested type
                    boolean isDocumentFromTypeAndExists = isDocumentFromTypeAndExists(getUrl(system), resultOfProcedure.get("LHMBAI_15_1700_objaddress").toString(), "Read" + typeOfDocument + "GI");
                    if(isDocumentFromTypeAndExists){
                        DataServiceSingleton.getInstance().addData(nameOfValueInDataService, resultOfProcedure.get("LHMBAI_15_1700_objaddress").toString());
                        return;
                    }
                }
            }
        }
        //create the document (because no element was found)
        String documentCooid = createDocumentInProcedure(getUrl(system), procedureCooid, documentTitle, typeOfDocument);
        DataServiceSingleton.getInstance().addData(nameOfValueInDataService, documentCooid);
    }


    @Und("die userformsdata ist:")
    public void setUserFormsData(DataTable dataTable) {
        try {
            ObjectMapper mapper = new ObjectMapper();

            List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
            Map<String, Object> formEntry = new HashMap<>();

            for (Map<String, String> row : rows) {
                String key = row.get("Attribut");
                String value = row.get("Wert");
                if ("LHMBAI_15_1700_ufvalue".equals(key)) {
                    System.out.println("value ist " + value);
                    String val = value.replace("\\r", "\r").replace("\\n", "\n");
                    System.out.println("value danach ist " + val);
                    // Hier wird der Wert als Liste aus Komma-getrennten Strings gespeichert
                    List<String> valuesList = Arrays.asList(val.split("\\s*,\\s*"));
                    formEntry.put(key, valuesList);
                } else {
                    formEntry.put(key, value);
                }
            }

            List<Map<String, Object>> userformsdata = new ArrayList<>();
            userformsdata.add(formEntry);

            String jsonString = mapper.writeValueAsString(userformsdata);
            DataServiceSingleton.getInstance().addData("userformsdata", jsonString);
        } catch (JsonProcessingException e) {
            e.printStackTrace();
            throw new RuntimeException("Fehler beim Serialisieren der userformsdata", e);
        }
    }

    @Wenn("der Nutzer im DMS auf dem System {string} die Daten für die Aktion {string} abruft und userformsdata benutzt")
    public void derNutzerImDMSAufDemSystemDieDatenFuerDieAktionAbruftMitUserformsdata(String systemName, String actionName, DataTable dataTable) {
        ObjectMapper mapper = new ObjectMapper();
        try {
            Map<String, Object> requestMap = Converter.convertDataTableToHashMap(dataTable);

            String userformsdataJson = (String) DataServiceSingleton.getInstance().getData("userformsdata");
            if (userformsdataJson != null && !userformsdataJson.isEmpty()) {
                List<Map<String, Object>> userformsdata = mapper.readValue(userformsdataJson, List.class);
                requestMap.put("userformsdata", userformsdata);
            }

            System.out.println("Request Map Extended: " + requestMap);

            requestSOAPWebserviceExtended(
                    getUrl(systemName),
                    actionName,
                    null, // documentsList, da keine Dateien
                    (HashMap<String, Object>) requestMap,
                    false, // isMtomRequest
                    false  // useOneWrappingElemAroundFile
            );

            System.out.println("Nach dem extended Aufruf");

        } catch (IOException e) {
            e.printStackTrace();
            throw new RuntimeException("Fehler beim Verarbeiten des Requests", e);
        }
    }

}
