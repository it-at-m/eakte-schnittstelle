/*
 * Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
 * der Landeshauptstadt München, 2023
 */
package steps.resteai;

import frameworkapi.BaseRequest;
import helper.BodyHelper;
import helper.HeaderHelper;
import helper.RequestHelper;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.de.*;
import model.Oper;
import org.json.JSONException;
import org.junit.Assert;
import services.DataServiceSingleton;
import services.PropertyService;
import steps.BaseRestSteps;
import steps.helpers.Helper;

import java.io.File;
import java.io.IOException;
import java.util.*;


public class CommonSteps extends BaseRestSteps {

    private final CommonRequests commonRequests;
    private final BaseRequest baseRequest;

    public CommonSteps() {
        commonRequests = new CommonRequests();
        baseRequest = new BaseRequest();
    }

    /**
     * Check if value starts and ends with brace.
     * If true the value will be saved in DataService (saved as tag on feature or scenario).
     */
    @Angenommen("der Nutzer {string} im DMS führt die Aktionen aus")
    public void derNutzerImDMSFuehrtDieAktionenAus(String dmsUsername) {
        derHeaderWirdAufDenWertGesetzt("userlogin", dmsUsername);
    }

    @Wenn("der Nutzer über die REST-EAI den Endpunkt {string} mit der COO-Adresse {string} setzt")
    public void derNutzerDenEndpunktMitDerCOOAdresseSetzt(String endpointName, String cooid) {
        String _cooid = Helper.getValueFromDataServiceIfExists(cooid);
        String endpoint = commonRequests.replaceSquareBracketWithCooID(Objects.requireNonNull(PropertyService.getPropertyFromFile(CommonRequests.PROPERTIES_FILE_NAME, endpointName)), _cooid);
        baseRequest.requestSchicken(endpoint, Oper.PUT);
    }

    @Wenn("der Nutzer über die REST-EAI bei dem Endpunkt {string} mit der COO-Adresse {string} die Daten setzt")
    public void derNutzerBeiDemEndpunktMitDerCOOAdresseDieDatenSetzt(String endpointName, String cooid, DataTable table) throws JSONException{
        String _cooid = Helper.getValueFromDataServiceIfExists(cooid);
        String endpoint = commonRequests.replaceSquareBracketWithCooID(Objects.requireNonNull(PropertyService.getPropertyFromFile(CommonRequests.PROPERTIES_FILE_NAME, endpointName)), _cooid);
        String bodyMessage = commonRequests.generateJsonMessage(table).toString();
        BodyHelper.setBodyStringAndFormatUTF8(bodyMessage);
        RequestHelper.setzeContentType("charset=utf-8");
        RequestHelper.setzeContentType("application/json");
        baseRequest.requestSchicken(endpoint, Oper.PUT);
    }

    @Wenn("der Nutzer über die REST-EAI den Endpunkt {string} mit der COO-Adresse {string} abruft")
    public void derNutzerDenEndpunktMitDerCOOAdresseAbruft(String endpointName, String cooid) {
        String _cooid = Helper.getValueFromDataServiceIfExists(cooid);
        String endpoint = commonRequests.replaceSquareBracketWithCooID(Objects.requireNonNull(PropertyService.getPropertyFromFile(CommonRequests.PROPERTIES_FILE_NAME, endpointName)), _cooid);
        baseRequest.requestSchicken(endpoint, Oper.GET);
    }

    @Dann("wird bei der Antwort der REST-Anfrage der Status Code {int} zurückgegeben")
    public void wirdDerResponseCodeZurueckgegeben(int requiredResponseCode) {
        String responseCodeAsString = String.valueOf(requiredResponseCode);
        commonRequests.evaluateResponseCode(responseCodeAsString);
    }

    @Dann("wird bei der Antwort der REST-Anfrage im Attribut {string} der Inhalt {string} zurückgegeben")
    public void imAttributWirdDerInhaltZurueckgeben(String attribute, String value) {
        value = Helper.getValueFromDataServiceIfExists(value);
        commonRequests.evaluateResponseBody(attribute, value);
    }

    @Dann("wird bei der Antwort der REST-Anfrage im Attribut {string} der Inhalt {int} zurückgegeben")
    public void imAttributWirdDerInhaltZurueckgeben(String attribute, int value) {
        commonRequests.evaluateResponseBody(attribute, value);
    }

    //fuzzy matching ("enthält")
    @Dann("enthält bei der Antwort der REST-Anfrage das Attribut {string} den Inhalt {string}")
    public void dasAttributEnthaeltDenInhalt(String attribute, String value) {
        value = Helper.getValueFromDataServiceIfExists(value);
        commonRequests.responseBodyFuzzyMatching(attribute, value);
    }

    @Wenn("der Nutzer über die REST-EAI bei dem Endpunkt {string} mit der COO-Adresse {string} die Daten anlegt")
    public void derNutzerBeiDemEndpunktMitDerCOOAdresseDieDatenAnlegt(String endpointName, String cooid, DataTable table) throws JSONException{
        String _cooid = Helper.getValueFromDataServiceIfExists(cooid);
        String endpoint = commonRequests.replaceSquareBracketWithCooID(Objects.requireNonNull(PropertyService.getPropertyFromFile(CommonRequests.PROPERTIES_FILE_NAME, endpointName)), _cooid);
        String bodyMessage = commonRequests.generateJsonMessage(table).toString();
        BodyHelper.setBodyStringAndFormatUTF8(bodyMessage);
        RequestHelper.setzeContentType("charset=utf-8");
        RequestHelper.setzeContentType("application/json");
        baseRequest.requestSchicken(endpoint, Oper.POST);
    }

    /**
     * @param endpointName  name of endpoint (reference in properties file)
     * @param cooid         id of item
     * @param testDocuments document name are separated with ;
     * @param table         table of data
     * @throws JSONException json exception
     */
//    @Wenn("der Nutzer über die REST-EAI bei dem Endpunkt {string} mit der COO-Adresse {string} und den Schriftstücken {string} die Daten anlegt")
//    public void derNutzerBeiDemEndpunktMitDerCOOAdresseUndDenTestdokumentenDieDatenAnlegt(String endpointName, String cooid, String testDocuments, DataTable table) throws JSONException {
//        commonRequests.postRequestSchickenMitDateienUnterCooID(endpointName, cooid, testDocuments, table);
//    }

    @Wenn("der Nutzer über die REST-EAI über den Endpunkt {string} und dem File {string} die Daten anlegt")
    public void derNutzerÜberDieRESTEAIÜberDenEndpunktUndDemFileDieDatenAnlegt(String endpointName, String testDocuments, DataTable table) throws IOException {
         commonRequests.postRequestSchickenMitDateien(Objects.requireNonNull(PropertyService.getPropertyFromFile(CommonRequests.PROPERTIES_FILE_NAME, endpointName)), testDocuments, table);
    }

    @Wenn("der Nutzer über die REST-EAI über den Endpunkt {string} mit der COO {string} und dem File {string} die Daten bearbeitet")
    public void derNutzerÜberDieRESTEAIÜberDenEndpunktUndDerIdUndDemFileDieDatenBearbeitet(String endpointName, String cooid, String testDocuments, DataTable table) throws IOException {

        String _cooid = Helper.getValueFromDataServiceIfExists(cooid);
        String endpoint = commonRequests.replaceSquareBracketWithCooID(Objects.requireNonNull(PropertyService.getPropertyFromFile(CommonRequests.PROPERTIES_FILE_NAME, endpointName)), _cooid);

        commonRequests.putRequestSchickenMitDateienUndDerCooID(endpoint, cooid, testDocuments, table);
    }


    @Wenn("der Nutzer den Wert des Attributes {string} von der Antwort der REST-EAI abspeichert")
    public void derNutzerDieVonDerAntwortDerRESTEAIAbspeichert(String nameOfAttribute) {
        commonRequests.responseAttributAbspeichern(nameOfAttribute, null);
    }

    @Wenn("der Nutzer den Wert des Attributes {string} von der Antwort der REST-EAI unter der Bezeichnung {string} abspeichert")
    public void derNutzerDenWertDesAttributesVonDerAntwortDerRESTEAIUnterDerBezeichnungAbspeichert(String nameOfAttribute, String nameInDataService) {
        commonRequests.responseAttributAbspeichern(nameOfAttribute, nameInDataService);
    }

    @Und("wird bei der Antwort der REST-Anfrage im Attribut {string} die Liste unter dem Attribut {string} und den Werten {string} zurückgegeben")
    public void imAttributWirdDieListeUnterDemAttributUndDenWertenZurueckgegeben(String attributeList, String attributeElem, String values) {
        commonRequests.responseAttributeListe(attributeList, attributeElem, values);
    }

    @Angenommen("der Header {string} wird auf den Wert {string} gesetzt")
    @Und("der Header {string} auf den Wert {string} gesetzt wird")
    public void derHeaderWirdAufDenWertGesetzt(String headerName, String value) {
        value = Helper.getValueFromDataServiceIfExists(value);
        HeaderHelper.headerHinzufuegen(headerName, value);
    }

    @Dann("enthält bei der Antwort der REST-Anfrage das Attribut {string} eine Liste mit den Elementen")
    @Und("bei der Antwort der REST-Anfrage enthält das Attribut {string} eine Liste mit den Elementen")
    public void beiDerAntwortDerRESTAnfrageEnthaeltDasAttributEineListeMitDenElementen(String attribute, DataTable table) {
        commonRequests.responseAttributVergleichListe(attribute, table);
    }

    @Dann("enthält bei der Antwort der REST-Anfrage das Attribut {string} eine leere Liste")
    @Und("bei der Antwort der REST-Anfrage enthält das Attribut {string} eine leere Liste")
    public void beiDerAntwortDerRESTAnfrageEnthaeltDasAttributEineLeereListe(String attribute) {
        commonRequests.responseBodyAttributLeer(attribute);
    }

    @Dann("werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben")
    public void imAttributWirdDerInhaltZurueckgebenTable(DataTable attributeWerte) {
        commonRequests.evaluateResponseBodyTable(attributeWerte);
    }

    @Dann("werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben")
    public void imAttributWirdDerMehrzeiligeTextZurueckgeben(DataTable attributeWerte) {
        commonRequests.evaluateResponseBodyTableMultiline(attributeWerte);
    }

    @Wenn ("der Nutzer den Hook startet")
    public void hookinitialisieren(){
        //nur für debug gebraucht
        commonRequests.hookInitialisieren();
    }

    @Wenn("der Nutzer über die REST-EAI bei dem Endpunkt {string} mit der COO-Adresse {string} die Daten ändert")
    public void derNutzerUeberDieRESTEAIBeiDemEndpunktMitDerCOOAdresseDieDatenAendert(String endpointName, String cooid, DataTable attributeWerte) throws JSONException {
        commonRequests.putRequestSchickenMitTableBody(endpointName, cooid, attributeWerte);
    }

    @Dann("wird bei der Antwort der REST-Abfrage eine identische Datei \\(Größe und Inhalt) wie die Datei {string} zurückgegeben")
    public void wirdBeiDerAntwortDerRESTAbfrageEineIdentischeDateiGroesseUndInhaltWieDieDateiStringZurückgegeben(String fileName) {
        commonRequests.verifyFileIdentityWithResponseAndFilname(fileName);
    }

    @Und("wird bei der Antwort der REST-Abfrage eine Datei mit der Größe von {int} Bytes zurückgegeben")
    public void wirdBeiDerAntwortDerRESTAbfrageEineDateiMitDerGrößeVonBytesZurückgegeben(int size) {
        commonRequests.responseCompareFileSize(size);
    }

    @Wenn("der Nutzer die Antwort der REST-Schnittstelle unter der Bezeichnung {string} abspeichert")
    public void derNutzerDieAntwortDerRESTSchnittstelleUnterDerBezeichnungAbspeichert(String nameInDataService) {
        commonRequests.saveFileContentFromResponseInDataService(nameInDataService);
    }

    @Dann("wird bei den abgespeicherten Parametern {string} und {string} der gleiche Inhalt zurückgegeben")
    public void wirdBeiDenAbgespeichertenParameternUndDerGleicheInhaltZurueckgegeben(String parameter1, String parameter2) {
        Assert.assertEquals(DataServiceSingleton.getInstance().getData(parameter1), DataServiceSingleton.getInstance().getData(parameter2));
    }

    @Wenn("der Nutzer über die REST-EAI über den Endpunkt {string} die Daten anlegt")
    public void derNutzerÜberDieRESTEAIBeiDemEndpunktDieDatenAnlegt(String endpointName, DataTable table) {
        String bodyMessage = commonRequests.generateJsonMessage(table).toString();
        BodyHelper.setBodyStringAndFormatUTF8(bodyMessage);
        RequestHelper.setzeContentType("charset=utf-8");
        RequestHelper.setzeContentType("application/json");
        System.out.println("Endpunkt: " + PropertyService.getPropertyFromFile(CommonRequests.PROPERTIES_FILE_NAME, endpointName));
        System.out.println("Request Body, der gesendet wird: " + bodyMessage);
        baseRequest.requestSchicken(Objects.requireNonNull(PropertyService.getPropertyFromFile(CommonRequests.PROPERTIES_FILE_NAME, endpointName)), Oper.POST);
    }

    @Und("bei der Antwort der REST-Anfrage enthält das Attribut {string} einen Body mit den Elementen")
    public void beiDerAntwortDerRESTAnfrageEnthältDasAttributEinenBodyMitDenElementen(String attribute, DataTable table) {
        commonRequests.responseAttributVergleichenBody(attribute, table);
    }

    @Wenn("der Nutzer über die REST-EAI bei dem Endpunkt {string} mit der COO-Adresse {string} und den Schriftstücken {string} die Daten ändert")
    public void derNutzerÜberDieRESTEAIBeiDemEndpunktMitDerCOOAdresseUndDenSchriftstückenDieDatenÄndert(String endpointName, String cooid, String documents, DataTable attributeWerte) {
        commonRequests.putRequestSchickenMitTableBodyUndSchriftstueck(endpointName, cooid, documents, attributeWerte);
    }

    @Wenn("der Nutzer über die REST-EAI den Endpunkt {string} mit der COO-Adresse {string} und die Referenz {string} mit userformsdata abruft")
    public void derNutzerDenEndpunktMitDerCOOAdresseUndReferenzAbruft(String endpointName, String cooid, String reference) {
        String _cooid = Helper.getValueFromDataServiceIfExists(cooid);
        String _reference = Helper.getValueFromDataServiceIfExists(reference);
        String combi = _cooid + "?reference=" + _reference;
        System.out.println("combi request Body: " + combi);
        String endpoint = commonRequests.replaceSquareBracketWithCooID(Objects.requireNonNull(PropertyService.getPropertyFromFile(CommonRequests.PROPERTIES_FILE_NAME, endpointName)), combi);
        baseRequest.requestSchicken(endpoint, Oper.GET);
    }

  @Wenn("der Nutzer über die REST-EAI über den Endpunkt {string} und der Datei {string} die Daten anlegt")
  public void derNutzerDenEndpunktMitDenDatenUndDemFileAufruft(String endpointName, DataTable table, String filepath) throws IOException {
        commonRequests.postRequestSchickenMitDateien(
        Objects.requireNonNull(
            PropertyService.getPropertyFromFile(CommonRequests.PROPERTIES_FILE_NAME, endpointName)),
        filepath,
        table);
    }
=======

//    @Wenn("der Nutzer über die REST-EAI den Endpunkt {string} mit der COO-Adresse {string} und dem user {string} für za setzen abruft")
//    public void derNutzerDenEndpunktMitDerCOOAdresseUndReferenzAbruft(String endpointName, String cooid, String reference) {
//        String _cooid = Helper.getValueFromDataServiceIfExists(cooid);
//        String _reference = Helper.getValueFromDataServiceIfExists(reference);
//        String combi = _cooid + "?reference=" + _reference;
//        System.out.println("combi request Body: " + combi);
//        String endpoint = commonRequests.replaceSquareBracketWithCooID(Objects.requireNonNull(PropertyService.getPropertyFromFile(CommonRequests.PROPERTIES_FILE_NAME, endpointName)), combi);
//        baseRequest.requestSchicken(endpoint, Oper.GET);
//    }

>>>>>>> src/test/java/steps/resteai/CommonSteps.java

}
