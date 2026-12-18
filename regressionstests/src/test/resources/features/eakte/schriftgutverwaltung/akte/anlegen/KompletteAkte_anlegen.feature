#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Schnittstellenfunktion: CreateCompleteFileGI
# Anforderung: EAKTE-232 (https://jira.muenchen.de/browse/EAKTE-232)

# Link zum agilen Fachkonzept: ??

# Fehler tritt auf, wenn es in dem Aktenplan eine Akte gibt, die unter Verschluss ist (auch wenn der Titel nicht die gesuchte Akte ist)
# Aktuelle Rückmeldung: ist kein Bugticket wert, da so ein Szenario nicht auftritt

@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1077958)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)

@eakte
Funktionalität: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen
  Dieser SOAP-Call wird benötigt, um in der eGov-Suite eine Sachakte inkl. Vorgängen, Dokumenten und Schriftstücke zu erzeugen.

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Anlegen einer neuen Akte, neuen Vorgang und neuem Dokument ohne Schriftstück
    #---------------------------------------------------------------------------------
    # Aufruf des Calls
    #---------------------------------------------------------------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteFileGI" abruft
      | Attribut           | Wert                             |
      | userlogin          | test.regression                      |
      | apentry            | {aktenplaneintrag}               |
      | shortnamefile      | <Titel Akte> - {zufallsuuid}     |
      | shortnameprocedure | <Titel Vorgang> - {zufallsuuid}  |
      | shortnamedocument  | <Titel Dokument> - {zufallsuuid} |
      | fileouobj          | {organisationseinheit}           |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidfile" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktecooid" abspeichert
    Und der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #---------------------------------------------------------------------------------
    # Überprüfung der Daten
    #---------------------------------------------------------------------------------
    # Überprüfung der Akte
    # ReadFileGI für den Aktentitel und Vorgang darunter
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadFileGI" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {aktecooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert                         |
      | status    | 0                            |
      | shortname | <Titel Akte> - {zufallsuuid} |
      | apentry   | {aktenplaneintrag}           |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" mit 1 Elementen zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_objaddress |
      | {vorgangcooid}            |
    # Überprüfung des Vorgangs
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert                            |
      | status         | 0                               |
      | shortname      | <Titel Vorgang> - {zufallsuuid} |
      | referrednumber | {aktecooid}                     |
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
      | Attribut       | Wert                             |
      | status         | 0                                |
      | shortname      | <Titel Dokument> - {zufallsuuid} |
      | referrednumber | {vorgangcooid}                   |

    Beispiele:
      | Titel Akte                                                   | Titel Vorgang                                                   | Titel Dokument                                                   |
      | Testautomatisierung - Akte für den Call CreateCompleteFileGI | Testautomatisierung - Vorgang für den Call CreateCompleteFileGI | Testautomatisierung - Dokument für den Call CreateCompleteFileGI |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Anlegen einer neuen Akte, neuen Vorgang und neuem Dokument mit Schriftstück
    #---------------------------------------------------------------------------------
    # Aufruf des Calls
    #---------------------------------------------------------------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateCompleteFileGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert                             |
      | userlogin          | test.regression                      |
      | apentry            | {aktenplaneintrag}               |
      | shortnamefile      | <Titel Akte> - {zufallsuuid}     |
      | shortnameprocedure | <Titel Vorgang> - {zufallsuuid}  |
      | shortnamedocument  | <Titel Dokument> - {zufallsuuid} |
      | fileouobj          | {organisationseinheit}           |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidfile" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktecooid" abspeichert
    Und der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #---------------------------------------------------------------------------------
    # Überprüfung der Daten
    #---------------------------------------------------------------------------------
    # Überprüfung der Akte
    # ReadFileGI für den Aktentitel und Vorgang darunter
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadFileGI" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {aktecooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert                         |
      | status    | 0                            |
      | shortname | <Titel Akte> - {zufallsuuid} |
      | apentry   | {aktenplaneintrag}           |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" mit 1 Elementen zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "giobjecttype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_objaddress |
      | {vorgangcooid}            |
    # Überprüfung des Vorgangs
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert                            |
      | status         | 0                               |
      | shortname      | <Titel Vorgang> - {zufallsuuid} |
      | referrednumber | {aktecooid}                     |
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
      | Attribut       | Wert                             |
      | status         | 0                                |
      | shortname      | <Titel Dokument> - {zufallsuuid} |
      | referrednumber | {vorgangcooid}                   |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument.pdf        | pdf                          | PDF-Dokument            |

    Beispiele:
      | Titel Akte                                                   | Titel Vorgang                                                   | Titel Dokument                                                   |
      | Testautomatisierung - Akte für den Call CreateCompleteFileGI | Testautomatisierung - Vorgang für den Call CreateCompleteFileGI | Testautomatisierung - Dokument für den Call CreateCompleteFileGI |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Anlegen eines neuen Vorgang und neuem Dokument ohne Schriftstück (mit existierender Akte)
    #---------------------------------------------------------------------------------
    # Aufruf des Calls
    #---------------------------------------------------------------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteFileGI" abruft
      | Attribut           | Wert                             |
      | userlogin          | test.regression                      |
      | apentry            | {aktenplaneintrag}               |
      | shortnamefile      | <Titel Akte>                     |
      | shortnameprocedure | <Titel Vorgang> - {zufallsuuid}  |
      | shortnamedocument  | <Titel Dokument> - {zufallsuuid} |
      | fileouobj          | {organisationseinheit}           |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung ob die korrekte Akte gefunden wurde
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "objidfile" der Inhalt "COO.2150.9151.1.1161273" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidfile" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktecooid" abspeichert
    Und der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #---------------------------------------------------------------------------------
    # Überprüfung der Daten
    #---------------------------------------------------------------------------------
    # Überprüfung des Vorgangs
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert                            |
      | status         | 0                               |
      | shortname      | <Titel Vorgang> - {zufallsuuid} |
      | referrednumber | {aktecooid}                     |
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
      | Attribut       | Wert                             |
      | status         | 0                                |
      | shortname      | <Titel Dokument> - {zufallsuuid} |
      | referrednumber | {vorgangcooid}                   |

    Beispiele:
      | Titel Akte                                                                     | Titel Vorgang                                                   | Titel Dokument                                                   |
      | Testautomatisierung - Akte für den Call CreateCompleteFileGI - bestehende Akte | Testautomatisierung - Vorgang für den Call CreateCompleteFileGI | Testautomatisierung - Dokument für den Call CreateCompleteFileGI |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Anlegen eines neuen Vorgang und neuem Dokument mit Schriftstück (mit existierender Akte)
    #---------------------------------------------------------------------------------
    # Aufruf des Calls
    #---------------------------------------------------------------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateCompleteFileGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert                             |
      | userlogin          | test.regression                      |
      | apentry            | {aktenplaneintrag}               |
      | shortnamefile      | <Titel Akte>                     |
      | shortnameprocedure | <Titel Vorgang> - {zufallsuuid}  |
      | shortnamedocument  | <Titel Dokument> - {zufallsuuid} |
      | fileouobj          | {organisationseinheit}           |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung ob die korrekte Akte gefunden wurde
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "objidfile" der Inhalt "COO.2150.9151.1.1161273" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidfile" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktecooid" abspeichert
    Und der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #---------------------------------------------------------------------------------
    # Überprüfung der Daten
    #---------------------------------------------------------------------------------
    # Überprüfung des Vorgangs
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert                            |
      | status         | 0                               |
      | shortname      | <Titel Vorgang> - {zufallsuuid} |
      | referrednumber | {aktecooid}                     |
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
      | Attribut       | Wert                             |
      | status         | 0                                |
      | shortname      | <Titel Dokument> - {zufallsuuid} |
      | referrednumber | {vorgangcooid}                   |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument.pdf        | pdf                          | PDF-Dokument            |

    Beispiele:
      | Titel Akte                                                                     | Titel Vorgang                                                   | Titel Dokument                                                   |
      | Testautomatisierung - Akte für den Call CreateCompleteFileGI - bestehende Akte | Testautomatisierung - Vorgang für den Call CreateCompleteFileGI | Testautomatisierung - Dokument für den Call CreateCompleteFileGI |


  Szenariogrundriss: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Anlegen eines neuen Dokument ohne Schriftstück (mit existierender Akte und existierenden Vorgang)
    #---------------------------------------------------------------------------------
    # Aufruf des Calls
    #---------------------------------------------------------------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteFileGI" abruft
      | Attribut           | Wert                             |
      | userlogin          | test.regression                      |
      | apentry            | {aktenplaneintrag}               |
      | shortnamefile      | <Titel Akte>                     |
      | shortnameprocedure | <Titel Vorgang>                  |
      | shortnamedocument  | <Titel Dokument> - {zufallsuuid} |
      | fileouobj          | {organisationseinheit}           |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung ob die korrekte Akte gefunden wurde
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "objidfile" der Inhalt "COO.2150.9151.1.1161273" zurückgegeben
    # Überprüfung ob die korrekte Vorgang gefunden wurde
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "objidprocedure" der Inhalt "COO.2150.9151.1.1161289" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidfile" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktecooid" abspeichert
    Und der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #---------------------------------------------------------------------------------
    # Überprüfung der Daten
    #---------------------------------------------------------------------------------
    # Überprüfung des Dokuments
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadIncomingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert                             |
      | status         | 0                                |
      | shortname      | <Titel Dokument> - {zufallsuuid} |
      | referrednumber | {vorgangcooid}                   |
    Und bei der Antwort der SOAP-Anfrage wird das Attribute "gimetadatatype" nicht zurückgegeben

    Beispiele:
      | Titel Akte                                                                     | Titel Vorgang                                                                         | Titel Dokument                                                   |
      | Testautomatisierung - Akte für den Call CreateCompleteFileGI - bestehende Akte | Testautomatisierung - Vorgang für den Call CreateCompleteFileGI - bestehender Vorgang | Testautomatisierung - Dokument für den Call CreateCompleteFileGI |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Anlegen eines neuen Dokument mit Schriftstück (mit existierender Akte und existierenden Vorgang)
    #---------------------------------------------------------------------------------
    # Aufruf des Calls
    #---------------------------------------------------------------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateCompleteFileGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert                             |
      | userlogin          | test.regression                      |
      | apentry            | {aktenplaneintrag}               |
      | shortnamefile      | <Titel Akte>                     |
      | shortnameprocedure | <Titel Vorgang>                  |
      | shortnamedocument  | <Titel Dokument> - {zufallsuuid} |
      | fileouobj          | {organisationseinheit}           |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung ob die korrekte Akte gefunden wurde
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "objidfile" der Inhalt "COO.2150.9151.1.1161273" zurückgegeben
    # Überprüfung ob die korrekte Vorgang gefunden wurde
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "objidprocedure" der Inhalt "COO.2150.9151.1.1161289" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidfile" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktecooid" abspeichert
    Und der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #---------------------------------------------------------------------------------
    # Überprüfung der Daten
    #---------------------------------------------------------------------------------
    # Überprüfung des Dokuments
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadIncomingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert                             |
      | status         | 0                                |
      | shortname      | <Titel Dokument> - {zufallsuuid} |
      | referrednumber | {vorgangcooid}                   |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" mit 1 Elementen zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument.pdf        | pdf                          | PDF-Dokument            |

    Beispiele:
      | Titel Akte                                                                     | Titel Vorgang                                                                         | Titel Dokument                                                   |
      | Testautomatisierung - Akte für den Call CreateCompleteFileGI - bestehende Akte | Testautomatisierung - Vorgang für den Call CreateCompleteFileGI - bestehender Vorgang | Testautomatisierung - Dokument für den Call CreateCompleteFileGI |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Anlegen eines neuen Schriftstücks (mit existierender Akte, existierenden Vorgang und existierenden Dokument)
    #---------------------------------------------------------------------------------
    # Aufruf des Calls
    #---------------------------------------------------------------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateCompleteFileGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut           | Wert                   |
      | userlogin          | test.regression            |
      | apentry            | {aktenplaneintrag}     |
      | shortnamefile      | <Titel Akte>           |
      | shortnameprocedure | <Titel Vorgang>        |
      | shortnamedocument  | <Titel Dokument>       |
      | fileouobj          | {organisationseinheit} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung ob die korrekte Akte gefunden wurde
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "objidfile" der Inhalt "COO.2150.9151.1.1161273" zurückgegeben
    # Überprüfung ob die korrekte Vorgang gefunden wurde
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "objidprocedure" der Inhalt "COO.2150.9151.1.1161289" zurückgegeben
    # Überprüfung ob das korrekte Eingangsdokument gefunden wurde
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "objiddocument" der Inhalt "COO.2150.9151.1.1161299" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objidfile" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktecooid" abspeichert
    Und der Nutzer den Wert des Attributes "objidprocedure" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Und der Nutzer den Wert des Attributes "objiddocument" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dokumentcooid" abspeichert
    #---------------------------------------------------------------------------------
    # Überprüfung der Daten
    #---------------------------------------------------------------------------------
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

    Beispiele:
      | Titel Akte                                                                     | Titel Vorgang                                                                         | Titel Dokument                                                                          |
      | Testautomatisierung - Akte für den Call CreateCompleteFileGI - bestehende Akte | Testautomatisierung - Vorgang für den Call CreateCompleteFileGI - bestehender Vorgang | Testautomatisierung - Dokument für den Call CreateCompleteFileGI - bestehendes Dokument |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Anlegen einer neuen Akte, neuen Vorgang und neuem Dokument ohne Schriftstück mit unterschiedlichen Rollen
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteFileGI" abruft
      | Attribut           | Wert                                                                                               |
      | userlogin          | <DMS-Nutzer>                                                                                       |
      | apentry            | {aktenplaneintrag}                                                                                 |
      | shortnamefile      | Testautomatisierung - Akte für den Call CreateCompleteFileGI mit Rolle <Rolle> - {zufallsuuid}     |
      | shortnameprocedure | Testautomatisierung - Vorgang für den Call CreateCompleteFileGI mit Rolle <Rolle> - {zufallsuuid}  |
      | shortnamedocument  | Testautomatisierung - Dokument für den Call CreateCompleteFileGI mit Rolle <Rolle> - {zufallsuuid} |
      | joboe              | {organisationseinheit}                                                                             |
      | jobposition        | <Rolle>                                                                                            |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    Beispiele:
      | DMS-Nutzer | Rolle           |
      | test.regression   | Official        |
      | test.regression   | DocumentManager |

  Szenario: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Anlegen einer neuen Akte, Vorgang und Dokument und leer lassen alle optionalen Felder
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteFileGI" abruft
      | Attribut  | Wert               |
      | userlogin | test.regression        |
      | apentry   | {aktenplaneintrag} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und enthält bei der Antwort der SOAP-Anfrage das Attribut "objnamefile" den Inhalt "Test_Manuell"
    Und enthält bei der Antwort der SOAP-Anfrage das Attribut "objnameprocedure" den Inhalt "Test_Manuell"
    Und enthält bei der Antwort der SOAP-Anfrage das Attribut "objnamedocument" den Inhalt "Test_Manuell"

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Erfolgloses Anlegen einer neuen Akte, neuen Vorgang und neuem Dokument ohne Schriftstück mit unterschiedlichen Rollen (Zugriff nicht erlaubt)
    #---------------------------------------------------------------------------------
    # Aufruf des Calls
    #---------------------------------------------------------------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteFileGI" abruft
      | Attribut           | Wert                                                                                                |
      | userlogin          | m.muensterkoetter                                                                                   |
      | apentry            | {aktenplaneintrag}                                                                                  |
      | shortnamefile      | Testautomatisierung - Akte für den Call CreateCompleteFileGI mit Rolle <Rolle> - {zufallsuuid}      |
      | shortnameprocedure | Testautomatisierung - Vorgang für den Call CreateCompleteFileGI mit Rolle <Rolle> - {zufallsuuid}   |
      | shortnamedocument  | <Testautomatisierung - Dokument für den Call CreateCompleteFileGI mit Rolle <Rolle> - {zufallsuuid} |
      | joboe              | {organisationseinheit}                                                                              |
      | jobposition        | <Rolle>                                                                                             |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "2" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ihre Rechte für Objektklasse für Objekte mit Objektliste \"Sachakte\" (Zugriffsrecht \"Objekt erzeugen\") reichen nicht aus" zurückgegeben

    Beispiele:
      | Rolle            |
      | OfficialInCharge |
      | Head             |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Erfolgloses Anlegen da es 2 Akten mit dem selben Titel gibt
    # Vorbedingungen herstellen
    Angenommen es existieren 2 Akten mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2"
    # Eigentlicher Test
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteFileGI" abruft
      | Attribut      | Wert               |
      | userlogin     | test.regression        |
      | apentry       | {aktenplaneintrag} |
      | shortnamefile | <Titel Akte>       |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "28" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Es ist mehr als eine Akte mit dem Titel \"Testautomatisierung - Call Test CreateCompleteFileGI - Akte mit gleichem Titel wie andere Akte\" in der Betreffseinheit \"Test_Manuell\" vorhanden." zurückgegeben

    Beispiele:
      | Titel Akte                                                                                     |
      | Testautomatisierung - Call Test CreateCompleteFileGI - Akte mit gleichem Titel wie andere Akte |

  Szenario: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Erfolgloses Anlegen mit ungültigen Aktenplan-Coo-ID (Coo-ID einer Akte)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteFileGI" abruft
      | Attribut  | Wert                    |
      | userlogin | test.regression             |
      | apentry   | COO.2150.9151.1.1229669 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "5" zurückgegeben
    Und enthält bei der Antwort der SOAP-Anfrage das Attribut "errormessage" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.9151.1.1229669\" ist ungültig, da das übergebene Objekt von der Objektklasse \"Sachakte\" ist und dies nicht mit der/den erwarteten Objektklasse/n \"Aktenplaneintrag\" übereinstimmt."

  Szenario: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Erfolgloses Anlegen mit ungültigen Aktenplan-Coo-ID (Coo-Adresse existiert nicht)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteFileGI" abruft
      | Attribut  | Wert                    |
      | userlogin | test.regression             |
      | apentry   | COO.1111.1111.1.0000000 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"COO.1111.1111.1.0000000\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Erfolgloses Anlegen mit ungültigen Aktenplan-Coo-ID (Coo-Adresse ist keine Coo-ID)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteFileGI" abruft
      | Attribut  | Wert        |
      | userlogin | test.regression |
      | apentry   | TestTest    |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"TestTest\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Akte - Komplette Akte anlegen - Erfolgloses Anlegen mit ungültiger Userlogin
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateCompleteFileGI" abruft
      | Attribut  | Wert                |
      | userlogin | user.existiertNicht |
      | apentry   | {aktenplaneintrag}  |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers" zurückgegeben

