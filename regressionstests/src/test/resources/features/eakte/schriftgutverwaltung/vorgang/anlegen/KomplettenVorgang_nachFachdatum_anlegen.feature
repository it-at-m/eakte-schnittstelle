#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Schnittstellenfunktion: CreateCompleteProcedureBusinessDataGI
# Anforderung: EAKTE-232 (https://jira.muenchen.de/browse/EAKTE-232)

# Link zum agilen Fachkonzept: ??

# Voraussetzung der Aktenplaneinträge: FAI "TestString" muss daran gesetzt sein (das wird durch die Tests nicht abgedeckt) (COO-ID: COO.2150.9150.1.326893)

@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1229096)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.3359)

@eakte
Funktionalität: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen
  Dieser SOAP-Call wird benötigt, um in der eGov-Suite einen Vorgang inkl. Dokumenten und Schriftstücke zu erzeugen – die Lokalisierung erfolgt über das Fachdatum.

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Anlegen eines neuen Vorgang und neuem Dokument ohne Schriftstück
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen
    Und eine Sachakte mit dem Titel "Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Vorgang nach Fachdatum in Akte anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Akte - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {aktecooid}          |
      | reference  | <Fachdatum-Referenz> |
      | value      | <Fachdatum-Wert>     |
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut           | Wert               |
      | userlogin          | test.regression        |
      | businessterm       | <Fachdatum-Coo-ID> |
      | businessvalue      | <Fachdatum-Wert>   |
      | shortnameprocedure | <Titel Vorgang>    |
      | shortnamedocument  | <Titel Dokument>   |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    # Überprüfung des Vorgangs
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert            |
      | status         | 0               |
      | shortname      | <Titel Vorgang> |
      | referrednumber | {aktecooid}     |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" mit 1 Elementen zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_objaddress |
      | {dokumentcooid}           |
    # Überprüfung des Dokuments
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadIncomingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert             |
      | status         | 0                |
      | shortname      | <Titel Dokument> |
      | referrednumber | {vorgangcooid}   |

    Beispiele:
      | Fachdatum-Referenz | Fachdatum-Coo-ID       | Fachdatum-Wert                          | Titel Vorgang                                                                                  | Titel Dokument                                                                                  |
      | TestString         | COO.2150.9150.1.326893 | UpdateBusinessDataValueGI-{zufallsuuid} | Testautomatisierung - Vorgang für den Call CreateCompleteProcedureBusinessDataGI-{zufallsuuid} | Testautomatisierung - Dokument für den Call CreateCompleteProcedureBusinessDataGI-{zufallsuuid} |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Anlegen eines neuen Vorgang und neuem Dokument mit Schriftstück
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen
    Und eine Sachakte mit dem Titel "Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Vorgang nach Fachdatum in Akte anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Akte - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {aktecooid}          |
      | reference  | <Fachdatum-Referenz> |
      | value      | <Fachdatum-Wert>     |
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateCompleteProcedureBusinessDataGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert               |
      | userlogin          | test.regression        |
      | businessterm       | <Fachdatum-Coo-ID> |
      | businessvalue      | <Fachdatum-Wert>   |
      | shortnameprocedure | <Titel Vorgang>    |
      | shortnamedocument  | <Titel Dokument>   |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objidcontent" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    # Überprüfung des Vorgangs
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert            |
      | status         | 0               |
      | shortname      | <Titel Vorgang> |
      | referrednumber | {aktecooid}     |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" mit 1 Elementen zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_objaddress |
      | {dokumentcooid}           |
    # Überprüfung des Dokuments
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadIncomingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert             |
      | status         | 0                |
      | shortname      | <Titel Dokument> |
      | referrednumber | {vorgangcooid}   |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument.pdf        | pdf                          | PDF-Dokument            |
    # Schriftstück auslesen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadContentObjectGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {schriftstueckcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage unter dem Attribut "giattachmenttype" die Werte zurückgegeben
      | Attribut                     | Wert             |
      | LHMBAI_15_1700_filename      | Testdokument.pdf |
      | LHMBAI_15_1700_fileextension | pdf              |

    Beispiele:
      | Fachdatum-Referenz | Fachdatum-Coo-ID       | Fachdatum-Wert                          | Titel Vorgang                                                                                  | Titel Dokument                                                                                  |
      | TestString         | COO.2150.9150.1.326893 | UpdateBusinessDataValueGI-{zufallsuuid} | Testautomatisierung - Vorgang für den Call CreateCompleteProcedureBusinessDataGI-{zufallsuuid} | Testautomatisierung - Dokument für den Call CreateCompleteProcedureBusinessDataGI-{zufallsuuid} |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Anlegen eines neuen Dokument ohne Schriftstück (existierenden Vorgang)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Akte - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {aktecooid}          |
      | reference  | <Fachdatum-Referenz> |
      | value      | <Fachdatum-Wert>     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Vorgang - erzeugen (wenn diese nicht bereits existiert)
    Angenommen ein Vorgang mit dem Titel "<Titel Vorgang>" unter der Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid_nachErstellung" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut           | Wert               |
      | userlogin          | test.regression        |
      | businessterm       | <Fachdatum-Coo-ID> |
      | businessvalue      | <Fachdatum-Wert>   |
      | shortnameprocedure | <Titel Vorgang>    |
      | shortnamedocument  | <Titel Dokument>   |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    Dann wird bei den abgespeicherten Parametern "vorgangcooid_nachErstellung" und "vorgangcooid" der gleiche Inhalt zurückgegeben
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    # Überprüfung des Dokuments
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadIncomingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert             |
      | status         | 0                |
      | shortname      | <Titel Dokument> |
      | referrednumber | {vorgangcooid}   |
    Und bei der Antwort der SOAP-Anfrage wird das Attribute "gimetadatatype" nicht zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "referrednumber" der Inhalt "{vorgangcooid_nachErstellung}" zurückgegeben

    Beispiele:
      | Fachdatum-Referenz | Fachdatum-Coo-ID       | Fachdatum-Wert                          | Titel Akte                                                                                           | Titel Vorgang                                                                                       | Titel Dokument                                                                                  |
      | TestString         | COO.2150.9150.1.326893 | UpdateBusinessDataValueGI-{zufallsuuid} | Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Vorgang nach Fachdatum in Akte anlegen | Testautomatisierung - Vorgang für den Call CreateCompleteProcedureBusinessDataGI - bereits angelegt | Testautomatisierung - Dokument für den Call CreateCompleteProcedureBusinessDataGI-{zufallsuuid} |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Anlegen eines neuen Dokument mit Schriftstück (existierenden Vorgang)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Akte - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {aktecooid}          |
      | reference  | <Fachdatum-Referenz> |
      | value      | <Fachdatum-Wert>     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Vorgang - erzeugen (wenn diese nicht bereits existiert)
    Angenommen ein Vorgang mit dem Titel "<Titel Vorgang>" unter der Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid_nachSuche" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateCompleteProcedureBusinessDataGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert               |
      | userlogin          | test.regression        |
      | businessterm       | <Fachdatum-Coo-ID> |
      | businessvalue      | <Fachdatum-Wert>   |
      | shortnameprocedure | <Titel Vorgang>    |
      | shortnamedocument  | <Titel Dokument>   |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objidcontent" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
    Dann wird bei den abgespeicherten Parametern "vorgangcooid_nachSuche" und "vorgangcooid" der gleiche Inhalt zurückgegeben
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    # Überprüfung des Dokuments
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadIncomingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert             |
      | status         | 0                |
      | shortname      | <Titel Dokument> |
      | referrednumber | {vorgangcooid}   |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument.pdf        | pdf                          | PDF-Dokument            |
    # Schriftstück auslesen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadContentObjectGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {schriftstueckcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage unter dem Attribut "giattachmenttype" die Werte zurückgegeben
      | Attribut                     | Wert             |
      | LHMBAI_15_1700_filename      | Testdokument.pdf |
      | LHMBAI_15_1700_fileextension | pdf              |

    Beispiele:
      | Fachdatum-Referenz | Fachdatum-Coo-ID       | Fachdatum-Wert                          | Titel Akte                                                                                           | Titel Vorgang                                                                                       | Titel Dokument                                                                                  |
      | TestString         | COO.2150.9150.1.326893 | UpdateBusinessDataValueGI-{zufallsuuid} | Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Vorgang nach Fachdatum in Akte anlegen | Testautomatisierung - Vorgang für den Call CreateCompleteProcedureBusinessDataGI - bereits angelegt | Testautomatisierung - Dokument für den Call CreateCompleteProcedureBusinessDataGI-{zufallsuuid} |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Anlegen eines neuen Schriftstücks (existierenden Vorgang und existierenden Dokument)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Akte - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {aktecooid}          |
      | reference  | <Fachdatum-Referenz> |
      | value      | <Fachdatum-Wert>     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Angenommen ein Vorgang mit dem Titel "<Titel Vorgang>" unter der Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid_nachSuche" abgespeichert
    Und ein Dokument vom Typ "Eingang" mit dem Titel "<Titel Dokument>" unter dem Vorgang mit Coo-Adresse "{vorgangcooid_nachSuche}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "dokumentcooid_nachSuche" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateCompleteProcedureBusinessDataGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert               |
      | userlogin          | test.regression        |
      | businessterm       | <Fachdatum-Coo-ID> |
      | businessvalue      | <Fachdatum-Wert>   |
      | shortnameprocedure | <Titel Vorgang>    |
      | shortnamedocument  | <Titel Dokument>   |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objidcontent" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
    Dann wird bei den abgespeicherten Parametern "vorgangcooid_nachSuche" und "vorgangcooid" der gleiche Inhalt zurückgegeben
    Dann wird bei den abgespeicherten Parametern "dokumentcooid_nachSuche" und "dokumentcooid" der gleiche Inhalt zurückgegeben
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    # Schriftstück auslesen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadContentObjectGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {schriftstueckcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage unter dem Attribut "giattachmenttype" die Werte zurückgegeben
      | Attribut                     | Wert             |
      | LHMBAI_15_1700_filename      | Testdokument.pdf |
      | LHMBAI_15_1700_fileextension | pdf              |

    Beispiele:
      | Fachdatum-Referenz | Fachdatum-Coo-ID       | Fachdatum-Wert                          | Titel Akte                                                                                           | Titel Vorgang                                                                                       | Titel Dokument                                                                                      |
      | TestString         | COO.2150.9150.1.326893 | UpdateBusinessDataValueGI-{zufallsuuid} | Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Vorgang nach Fachdatum in Akte anlegen | Testautomatisierung - Vorgang für den Call CreateCompleteProcedureBusinessDataGI - bereits angelegt | Testautomatisierung - Dokument für den Call CreateCompleteProcedureBusinessDataGI- bereits angelegt |


  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Anlegen eines neuen Vorgang und neuem Dokument ohne Schriftstück mit unterschiedlichen Rollen
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Vorgang nach Fachdatum in Akte anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Akte - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut    | Wert                                    |
      | userlogin   | <DMS-Nutzer>                            |
      | objaddress  | {aktecooid}                             |
      | reference   | TestString                              |
      | value       | UpdateBusinessDataValueGI-{zufallsuuid} |
      | joboe       | {organisationseinheit}                  |
      | jobposition | <Rolle>                                 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut           | Wert                                                                                                                |
      | userlogin          | <DMS-Nutzer>                                                                                                        |
      | businessterm       | COO.2150.9150.1.326893                                                                                              |
      | businessvalue      | UpdateBusinessDataValueGI-{zufallsuuid}                                                                             |
      | shortnameprocedure | Testautomatisierung - Vorgang für den Call CreateCompleteProcedureBusinessDataGI mit Rolle <Rolle> - {zufallsuuid}  |
      | shortnamedocument  | Testautomatisierung - Dokument für den Call CreateCompleteProcedureBusinessDataGI mit Rolle <Rolle> - {zufallsuuid} |
      | joboe              | {organisationseinheit}                                                                                              |
      | jobposition        | <Rolle>                                                                                                             |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    Beispiele:
      | DMS-Nutzer        | Rolle           |
      | m.muensterkoetter | Official        |
      | m.muensterkoetter | DocumentManager |

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Anlegen eines neuen Vorgangs und Dokument und leer lassen alle optionalen Felder
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Vorgang nach Fachdatum in Akte anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Akte - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                                    |
      | userlogin  | test.regression                             |
      | objaddress | {aktecooid}                             |
      | reference  | TestString                              |
      | value      | UpdateBusinessDataValueGI-{zufallsuuid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut      | Wert                                    |
      | userlogin     | test.regression                             |
      | businessterm  | COO.2150.9150.1.326893                  |
      | businessvalue | UpdateBusinessDataValueGI-{zufallsuuid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    # Überprüfung des Vorgangs
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert            |
      | status         | 0               |
      | referrednumber | {aktecooid}     |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" mit 1 Elementen zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_objaddress |
      | {dokumentcooid}           |
    # Überprüfung des Dokuments
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadIncomingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert             |
      | status         | 0                |
      | referrednumber | {vorgangcooid}   |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Anlegen eines neuen Vorgang, Dokument ohne Schriftstück und Parameter "shortnameprocedure" leer lassen
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Akte - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {aktecooid}          |
      | reference  | <Fachdatum-Referenz> |
      | value      | <Fachdatum-Wert>     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut          | Wert               |
      | userlogin         | test.regression        |
      | businessterm      | <Fachdatum-Coo-ID> |
      | businessvalue     | <Fachdatum-Wert>   |
      | shortnamedocument | <Titel Dokument>   |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    # Überprüfung des Dokuments
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadIncomingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert             |
      | status         | 0                |
      | shortname      | <Titel Dokument> |
      | referrednumber | {vorgangcooid}   |
    Und bei der Antwort der SOAP-Anfrage wird das Attribute "gimetadatatype" nicht zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "referrednumber" der Inhalt "{vorgangcooid}" zurückgegeben

    Beispiele:
      | Fachdatum-Referenz | Fachdatum-Coo-ID       | Fachdatum-Wert                          | Titel Akte                                                                                           | Titel Dokument                                                                                  |
      | TestString         | COO.2150.9150.1.326893 | UpdateBusinessDataValueGI-{zufallsuuid} | Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Vorgang nach Fachdatum in Akte anlegen | Testautomatisierung - Dokument für den Call CreateCompleteProcedureBusinessDataGI-{zufallsuuid} |


  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Anlegen eines neuen Vorgang und neuem Dokument ohne Schriftstück mit unterschiedlichen Rollen (Zugriff nicht erlaubt)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Vorgang nach Fachdatum in Akte anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Akte - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                                    |
      | userlogin  | test.regression                             |
      | objaddress | {aktecooid}                             |
      | reference  | TestString                              |
      | value      | UpdateBusinessDataValueGI-{zufallsuuid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut           | Wert                                                                                                                |
      | userlogin          | m.muensterkoetter                                                                                                   |
      | businessterm       | COO.2150.9150.1.326893                                                                                              |
      | businessvalue      | UpdateBusinessDataValueGI-{zufallsuuid}                                                                             |
      | shortnameprocedure | Testautomatisierung - Vorgang für den Call CreateCompleteProcedureBusinessDataGI mit Rolle <Rolle> - {zufallsuuid}  |
      | shortnamedocument  | Testautomatisierung - Dokument für den Call CreateCompleteProcedureBusinessDataGI mit Rolle <Rolle> - {zufallsuuid} |
      | joboe              | {organisationseinheit}                                                                                              |
      | jobposition        | <Rolle>                                                                                                             |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "2" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ihre Rechte für Objektklasse für Objekte mit Objektliste \"Sachakte\" (Zugriffsrecht \"Objekt erzeugen\") reichen nicht aus" zurückgegeben

    Beispiele:
      | Rolle            |
      | OfficialInCharge |
      | Head             |

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Anlegen eines Vorgangs nicht erfolgreich da Fachdatum der Sachakte nicht gefunden wurde
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut      | Wert                                    |
      | userlogin     | test.regression                             |
      | businessterm  | COO.2150.9150.1.326893                  |
      | businessvalue | UpdateBusinessDataValueGI-{zufallsuuid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "24" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Es konnte auf Basis des Fachdatums \"COO.2150.9150.1.326893\" mit Wert \"UpdateBusinessDataValueGI-{zufallsuuid}\" keine Akte ermittelt werden." zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Anlegen eines Vorgangs nicht erfolgreich da 2 Akten das gleiche Fachdatum gesetzt haben
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte 1 - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Akte 1 mit gleichem Fachdatum wie andere Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid1" abgespeichert
    # Akte 1 - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                                    |
      | userlogin  | test.regression                             |
      | objaddress | {aktecooid1}                            |
      | reference  | TestString                              |
      | value      | UpdateBusinessDataValueGI-{zufallsuuid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Akte 2 - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Akte 2 mit gleichem Fachdatum wie andere Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid2" abgespeichert
    # Akte 2 - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                                    |
      | userlogin  | test.regression                             |
      | objaddress | {aktecooid2}                            |
      | reference  | TestString                              |
      | value      | UpdateBusinessDataValueGI-{zufallsuuid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut      | Wert                                    |
      | userlogin     | test.regression                             |
      | businessterm  | COO.2150.9150.1.326893                  |
      | businessvalue | UpdateBusinessDataValueGI-{zufallsuuid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "25" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Auf Basis des Fachdatums \"COO.2150.9150.1.326893\" mit Wert \"UpdateBusinessDataValueGI-{zufallsuuid}\" konnte mehr als eine Akte ermittelt werden." zurückgegeben

    # ToDo: ich hätte hier einen Fehler erwartet -> Nachfrage bei Martina
  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Erfolgloses Anlegen eines kompletten Vorgangs mit 2 Vorgängen mit gleichem Titel
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Akte - Fachdatum setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {aktecooid}          |
      | reference  | <Fachdatum-Referenz> |
      | value      | <Fachdatum-Wert>     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Vorgang 1 anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert            |
      | userlogin      | test.regression     |
      | referrednumber | {aktecooid}     |
      | shortname      | <Titel Vorgang> |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Vorgang 2 anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert            |
      | userlogin      | test.regression     |
      | referrednumber | {aktecooid}     |
      | shortname      | <Titel Vorgang> |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut           | Wert               |
      | userlogin          | test.regression        |
      | businessterm       | <Fachdatum-Coo-ID> |
      | businessvalue      | <Fachdatum-Wert>   |
      | shortnameprocedure | <Titel Vorgang>    |
      | shortnamedocument  | <Titel Dokument>   |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    Beispiele:
      | Fachdatum-Referenz | Fachdatum-Coo-ID       | Fachdatum-Wert                          | Titel Akte                                                                                           | Titel Vorgang                                                                                    | Titel Dokument                                                                                   |
      | TestString         | COO.2150.9150.1.326893 | UpdateBusinessDataValueGI-{zufallsuuid} | Testautomatisierung - CreateCompleteProcedureBusinessDataGI - Vorgang nach Fachdatum in Akte anlegen | Testautomatisierung - Vorgang für den Call CreateCompleteProcedureBusinessDataGI - {zufallsuuid} | Testautomatisierung - Dokument für den Call CreateCompleteProcedureBusinessDataGI- {zufallsuuid} |

   # Hätte hier eine andere Fehlermeldung erwartet -> ist das ein Bug? (sowas wie: das übergebene Fachdatum ist nicht vom Typ Fachdatum, es ist vom Typ Sachakte)
  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Erfolgloses Anlegen mit ungültigen Fachdatum-Coo-ID (Coo-ID einer Akte)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut      | Wert                      |
      | userlogin     | test.regression               |
      | businessterm  | COO.2150.9151.1.1229669   |
      | businessvalue | UpdateBusinessDataValueGI |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "24" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Es konnte auf Basis des Fachdatums \"COO.2150.9151.1.1229669\" mit Wert \"UpdateBusinessDataValueGI\" keine Akte ermittelt werden." zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Erfolgloses Anlegen mit ungültigen Fachdatum-Coo-ID (Coo-Adresse existiert nicht)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut      | Wert                      |
      | userlogin     | test.regression               |
      | businessterm  | COO.1111.1111.1.0000000   |
      | businessvalue | UpdateBusinessDataValueGI |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"COO.1111.1111.1.0000000\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Erfolgloses Anlegen mit ungültigen Fachdatum-Coo-ID (Coo-Adresse ist keine Coo-ID)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut      | Wert                      |
      | userlogin     | test.regression               |
      | businessterm  | TestTest                  |
      | businessvalue | UpdateBusinessDataValueGI |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"TestTest\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Kompletten Vorgang nach Fachdatum in Akte anlegen - Erfolgloses Anlegen mit ungültiger Userlogin
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteProcedureBusinessDataGI" abruft
      | Attribut      | Wert                      |
      | userlogin     | user.existiertNicht       |
      | businessterm  | COO.2150.9150.1.326893    |
      | businessvalue | UpdateBusinessDataValueGI |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers" zurückgegeben
