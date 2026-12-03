/*
 * Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
 * der Landeshauptstadt München, 2024
 */
package steps.soap;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.de.Dann;
import io.cucumber.java.de.Wenn;
import services.PropertyService;
import steps.helpers.Converter;

import jakarta.xml.soap.SOAPException;

public class SOAPEAISteps extends SoapStepImplementation{
    private static final String PROPERTIES_FILE_NAME = "soapeai";

    public SOAPEAISteps(){
        super(PROPERTIES_FILE_NAME);
    }

    private String getUrl(){
        return PropertyService.getPropertyFromFile(PROPERTIES_FILE_NAME, "webservice.url");
    }

    @Wenn("der Nutzer in der SOAP EAI über die Aktion {string} und den Schriftstücken {string} die Daten mit MTOM anlegt")
    public void derNutzerInDerSOAPEAIUeberDieAktionUndDenSchriftstueckenDieDatenMitMTOMAnlegt(String actionName, String documentsList, DataTable dataTable) {
        requestSOAPWebservice(getUrl(), actionName, documentsList, Converter.convertDataTableToHashMap(dataTable), true, false);
    }

    @Wenn("der Nutzer in der SOAP EAI über die Aktion {string} und den Schriftstücken {string} die Daten anlegt")
    public void derNutzerInDerSOAPEAIUeberDieAktionUndDenSchriftstueckenDieDatenAnlegt(String actionName, String documentsList, DataTable dataTable) {
        requestSOAPWebservice(getUrl(), actionName, documentsList, Converter.convertDataTableToHashMap(dataTable), false, false);
    }

    @Dann("wird bei der Antwort der SOAP-EAI-Anfrage beim Attribut {string} der Inhalt {string} zurückgegeben")
    public void wirdBeiDerAntwortDerSOAPEAIAnfrageBeimAttributDerInhaltZurueckgegeben(String attribute, String value) throws SOAPException {
        checkIsValueEqualsInResponse(attribute, value);
    }

    @Wenn("der Nutzer den Wert des Attributes {string} von der Antwort der SOAP-EAI-Schnittstelle abspeichert")
    public void derNutzerDenWertDesAttributesVonDerAntwortDerSOAPEAISchnittstelleAbspeichert(String attribute) throws SOAPException {
        saveNodeFromResponse(attribute);
    }
}
