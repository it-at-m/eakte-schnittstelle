#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2023

@eakte
Funktionalität: eAkte - Interne Dokumente - Anlegen von internen Dokumenten

  Szenariogrundriss: eAkte - Interne Dokumente - Anlegen von internen Dokumenten - Erfolgreich - Anlegen eines internen Dokuments mit einem Schriftstück
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateInternalGI" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert                 |
      | userlogin      | <DMSUser>            |
      | referrednumber | <Vorgangs-ID>        |
      | shortname      | <Name>               |
      | filesubj       | <Betreff>            |
      | accdef         | <Zugriffsdefinition> |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle abspeichert
     # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadInternalGI" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {objid}     |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert                 |
      | status         | 0                    |
      | shortname      | <Name>               |
      | filesubj       | <Betreff>            |
      | referrednumber | <Vorgangs-ID>        |
      | accdef         | <Zugriffsdefinition> |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument.pdf        | pdf                          | PDF-Dokument            |

    Beispiele:
      | DMSUser     | Vorgangs-ID             | Name                    | Betreff                                   | Zugriffsdefinition                                          |
      | test.regression | COO.2150.9151.1.1161165 | Neues Internes Dokument | Ein neues internes Dokument wird angelegt | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) |


  # Anlegen mit mehreren Dokumenten
  # Anlegen mit falscher Vorgangs-ID -> ID existiert nicht
  # Anlegen mit falscher Vorgangs-ID -> ist kein Vorgang
  # Anlegen mit falscher Fileextension
  # Keine Berechtigung
  # Unterschiedliche Berechtigungen testen
  # Sehr großes Dokument