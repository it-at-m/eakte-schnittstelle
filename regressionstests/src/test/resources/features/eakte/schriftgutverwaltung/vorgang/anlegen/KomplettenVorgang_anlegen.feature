#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Schnittstellenfunktion: CreateCompleteProcedureGI
# Anforderung: EAKTE-232 (https://jira.muenchen.de/browse/EAKTE-232)

# Link zum agilen Fachkonzept: (bisher nicht angelegt)

@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1229096)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.3359)
@SpeicherDaten(APICall,CreateCompleteProcedureGI)

@eakte
Funktionalität: eAkte - Schriftgutverwaltung - Kompletten Vorgang anlegen
  Dieser SOAP-Call wird benötigt, um in der eGov-Suite einen Vorgang inkl. Dokumenten und Schriftstücke zu erzeugen.

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Kompletten Vorgang anlegen - Anlegen eines neuen Vorgang und neuem Dokument ohne Schriftstück
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen bzw. überprüfen ob diese vorhanden ist
    Und eine Sachakte mit dem Titel "Testautomatisierung - CreateCompleteProcedureGI - Kompletten Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{APICall}" abruft
      | Attribut           | Wert             |
      | userlogin          | test.regression      |
      | file               | {aktecooid}      |
      | shortnameprocedure | <Titel Vorgang>  |
      | shortnamedocument  | <Titel Dokument> |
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
      | Titel Vorgang                                                      | Titel Dokument                                                      |
      | Testautomatisierung - Vorgang für den Call {APICall}-{zufallsuuid} | Testautomatisierung - Dokument für den Call {APICall}-{zufallsuuid} |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Kompletten Vorgang anlegen - Anlegen eines neuen Vorgang und neuem Dokument mit Schriftstück
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen bzw. überprüfen ob diese vorhanden ist
    Und eine Sachakte mit dem Titel "Testautomatisierung - CreateCompleteProcedureGI - Kompletten Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "{APICall}" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert             |
      | userlogin          | test.regression      |
      | file               | {aktecooid}      |
      | shortnameprocedure | <Titel Vorgang>  |
      | shortnamedocument  | <Titel Dokument> |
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
      | Titel Vorgang                                                      | Titel Dokument                                                      |
      | Testautomatisierung - Vorgang für den Call {APICall}-{zufallsuuid} | Testautomatisierung - Dokument für den Call {APICall}-{zufallsuuid} |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Kompletten Vorgang anlegen - Anlegen eines neuen Dokument ohne Schriftstück (existierenden Vorgang)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen bzw. überprüfen ob diese vorhanden ist
    Und eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    Und ein Vorgang mit dem Titel "<Titel Vorgang>" unter der Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid_nachSuche" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{APICall}" abruft
      | Attribut           | Wert             |
      | userlogin          | test.regression      |
      | file               | {aktecooid}      |
      | shortnameprocedure | <Titel Vorgang>  |
      | shortnamedocument  | <Titel Dokument> |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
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
    Und bei der Antwort der SOAP-Anfrage wird das Attribute "gimetadatatype" nicht zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "referrednumber" der Inhalt "{vorgangcooid_nachSuche}" zurückgegeben

    Beispiele:
      | Titel Akte                                                                   | Titel Vorgang                                        | Titel Dokument                                                      |
      | Testautomatisierung - CreateCompleteProcedureGI - Kompletten Vorgang anlegen | Testautomatisierung - Vorgang für den Call {APICall} | Testautomatisierung - Dokument für den Call {APICall}-{zufallsuuid} |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Kompletten Vorgang anlegen - Anlegen eines neuen Dokument mit Schriftstück (existierenden Vorgang)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen bzw. überprüfen ob diese vorhanden ist
    Und eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    Und ein Vorgang mit dem Titel "<Titel Vorgang>" unter der Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid_nachSuche" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "{APICall}" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert             |
      | userlogin          | test.regression      |
      | file               | {aktecooid}      |
      | shortnameprocedure | <Titel Vorgang>  |
      | shortnamedocument  | <Titel Dokument> |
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
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "referrednumber" der Inhalt "{vorgangcooid_nachSuche}" zurückgegeben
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
      | Titel Akte                                                                   | Titel Vorgang                                        | Titel Dokument                                                      |
      | Testautomatisierung - CreateCompleteProcedureGI - Kompletten Vorgang anlegen | Testautomatisierung - Vorgang für den Call {APICall} | Testautomatisierung - Dokument für den Call {APICall}-{zufallsuuid} |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Kompletten Vorgang anlegen - Anlegen eines neuen Schriftstücks (existierenden Vorgang und existierenden Dokument)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen bzw. überprüfen ob diese vorhanden ist
    Und eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    Und ein Vorgang mit dem Titel "<Titel Vorgang>" unter der Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid_nachSuche" abgespeichert
    Und ein Dokument vom Typ "Eingang" mit dem Titel "<Titel Dokument>" unter dem Vorgang mit Coo-Adresse "{vorgangcooid_nachSuche}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "dokumentcooid_nachSuche" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "{APICall}" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert             |
      | userlogin          | test.regression      |
      | file               | {aktecooid}      |
      | shortnameprocedure | <Titel Vorgang>  |
      | shortnamedocument  | <Titel Dokument> |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objidcontent" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
    Dann wird bei den abgespeicherten Parametern "vorgangcooid_nachSuche" und "vorgangcooid" der gleiche Inhalt zurückgegeben
    Und wird bei den abgespeicherten Parametern "dokumentcooid_nachSuche" und "dokumentcooid" der gleiche Inhalt zurückgegeben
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
      | Titel Akte                                                   | Titel Vorgang                                        | Titel Dokument                                        |
      | Testautomatisierung - {APICall} - Kompletten Vorgang anlegen | Testautomatisierung - Vorgang für den Call {APICall} | Testautomatisierung - Dokument für den Call {APICall} |


  Szenariogrundriss: eAkte - Schriftgutverwaltung - Kompletten Vorgang anlegen - Anlegen eines neuen Vorgang und neuem Dokument ohne Schriftstück mit unterschiedlichen Rollen
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "Testautomatisierung - {APICall} - Kompletten Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "{APICall}" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert                                                                                                    |
      | userlogin          | m.muensterkoetter                                                                                       |
      | file               | {aktecooid}                                                                                             |
      | shortnameprocedure | Testautomatisierung - Vorgang für den Call CreateCompleteProcedureGI mit Rolle <Rolle> - {zufallsuuid}  |
      | shortnamedocument  | Testautomatisierung - Dokument für den Call CreateCompleteProcedureGI mit Rolle <Rolle> - {zufallsuuid} |
      | joboe              | {organisationseinheit}                                                                                  |
      | jobposition        | <Rolle>                                                                                                 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    Beispiele:
      | Rolle           |
      | Official        |
      | DocumentManager |

  Szenario: eAkte - Schriftgutverwaltung - Kompletten Vorgang anlegen - Anlegen eines neuen Vorgangs und Dokument und leer lassen alle optionalen Felder
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen bzw. überprüfen ob diese vorhanden ist
    Und eine Sachakte mit dem Titel "Testautomatisierung - {APICall} - Kompletten Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
   #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{APICall}" abruft
      | Attribut  | Wert        |
      | userlogin | ex.pelzl |
      | file      | {aktecooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    # Überprüfung des Vorgangs
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert           |
      | userlogin  | ex.pelzl    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert        |
      | status         | 0           |
      | referrednumber | {aktecooid} |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" mit 1 Elementen zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_objaddress |
      | {dokumentcooid}           |
    # Überprüfung des Dokuments
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadIncomingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | ex.pelzl     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert           |
      | status         | 0              |
      | referrednumber | {vorgangcooid} |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Kompletten Vorgang anlegen - Anlegen eines neuen Vorgang, Dokument ohne Schriftstück und Parameter "shortnameprocedure" leer lassen
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{APICall}" abruft
      | Attribut          | Wert             |
      | userlogin         | ex.pelzl      |
      | file              | {aktecooid}      |
      | shortnamedocument | <Titel Dokument> |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    # Überprüfung des Dokuments
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadIncomingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | ex.pelzl     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert             |
      | status         | 0                |
      | shortname      | <Titel Dokument> |
      | referrednumber | {vorgangcooid}   |
    Und bei der Antwort der SOAP-Anfrage wird das Attribute "gimetadatatype" nicht zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "referrednumber" der Inhalt "{vorgangcooid}" zurückgegeben

    Beispiele:
      | Titel Akte                                                   | Titel Dokument                                                      |
      | Testautomatisierung - {APICall} - Kompletten Vorgang anlegen | Testautomatisierung - Dokument für den Call {APICall}-{zufallsuuid} |

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Kompletten Vorgang anlegen - Anlegen eines neuen Vorgang und neuem Dokument ohne Schriftstück mit unterschiedlichen Rollen (Zugriff nicht erlaubt)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "Testautomatisierung - {APICall} - Kompletten Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "{APICall}" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert                                                                                                    |
      | userlogin          | m.muensterkoetter                                                                                       |
      | file               | {aktecooid}                                                                                             |
      | shortnameprocedure | Testautomatisierung - Vorgang für den Call CreateCompleteProcedureGI mit Rolle <Rolle> - {zufallsuuid}  |
      | shortnamedocument  | Testautomatisierung - Dokument für den Call CreateCompleteProcedureGI mit Rolle <Rolle> - {zufallsuuid} |
      | joboe              | {organisationseinheit}                                                                                  |
      | jobposition        | <Rolle>                                                                                                 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "2" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ihre Rechte für Objektklasse für Objekte mit Objektliste \"Sachakte\" (Zugriffsrecht \"Objekt erzeugen\") reichen nicht aus" zurückgegeben

    Beispiele:
      | Rolle            |
      | OfficialInCharge |
      | Head             |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Kompletten Vorgang anlegen - Erfolgloses Anlegen eines kompletten Vorgangs mit 2 Vorgängen mit gleichem Titel
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte - erzeugen (wenn diese nicht bereits existiert)
    Und eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Vorgang 1 anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert            |
      | userlogin      | ex.pelzl     |
      | referrednumber | {aktecooid}     |
      | shortname      | <Titel Vorgang> |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Vorgang 2 anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert            |
      | userlogin      | ex.pelzl     |
      | referrednumber | {aktecooid}     |
      | shortname      | <Titel Vorgang> |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{APICall}" abruft
      | Attribut           | Wert             |
      | userlogin          | ex.pelzl      |
      | file               | {aktecooid}      |
      | shortnameprocedure | <Titel Vorgang>  |
      | shortnamedocument  | <Titel Dokument> |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    Beispiele:
      | Titel Akte                                                   | Titel Vorgang                                                        | Titel Dokument                                                       |
      | Testautomatisierung - {APICall} - Kompletten Vorgang anlegen | Testautomatisierung - Vorgang für den Call {APICall} - {zufallsuuid} | Testautomatisierung - Dokument für den Call {APICall}- {zufallsuuid} |

  Szenario: eAkte - Schriftgutverwaltung - Kompletten Vorgang nach Fachdatum in Akte anlegen - Erfolgloses Anlegen mit ungültigen Fachdatum-Coo-ID (Coo-ID eines Vorgangs)
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - Vorgang für den Call {APICall}" unter der Sachakte mit dem Titel "Testautomatisierung - {APICall} - Kompletten Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{APICall}" abruft
      | Attribut  | Wert           |
      | userlogin | ex.pelzl    |
      | file      | {vorgangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "5" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.9151.1.1230567\" ist ungültig, da das übergebene Objekt von der Objektklasse \"Vorgang\" ist und dies nicht mit der/den erwarteten Objektklasse/n \"Sachakte\" übereinstimmt." zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Kompletten Vorgang nach Fachdatum in Akte anlegen - Erfolgloses Anlegen mit ungültigen Fachdatum-Coo-ID (Coo-Adresse existiert nicht)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{APICall}" abruft
      | Attribut  | Wert                    |
      | userlogin | ex.pelzl             |
      | file      | COO.1111.1111.1.0000000 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"COO.1111.1111.1.0000000\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Kompletten Vorgang nach Fachdatum in Akte anlegen - Erfolgloses Anlegen mit ungültigen Fachdatum-Coo-ID (Coo-Adresse ist keine Coo-ID)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{APICall}" abruft
      | Attribut  | Wert        |
      | userlogin | ex.pelzl |
      | file      | TestTest    |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"TestTest\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Kompletten Vorgang nach Fachdatum in Akte anlegen - Erfolgloses Anlegen mit ungültiger Userlogin
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - {APICall} - Kompletten Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{APICall}" abruft
      | Attribut  | Wert                |
      | userlogin | user.existiertNicht |
      | file      | {aktecooid}         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers" zurückgegeben