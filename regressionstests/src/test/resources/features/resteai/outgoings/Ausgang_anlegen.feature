#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

@SpeicherDaten(aktenplaneintrag,COO.2150.8801.2.1122030)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.3359)
#@SpeicherDaten(dmsAktionsnameLeseAusgaenge,ReadIncomingGI)

@resteai
Funktionalität: REST EAI - Ausgänge - Ausgang anlegen
  Ein Ausgangsdokument wird erzeugt. Entweder wird dieser unter einem Vorgang gehängt (wenn die referrednumber angegeben wurde)
  oder auf den Schreibtisch des auszuführenden Nutzers.

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  @testPolina
  Szenariogrundriss: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolgreich - Erfolgreiches Anlegen eines Ausgangs mit einem Schriftstück
    # Voraussetzung herstellen: Akte und Vorgang anlegen bzw. prüfen ob sie vorhanden sind
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Anlegen des Ausgangs über die REST EAI
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert           |
      | referrednumber | {vorgangcooid} |
      | shortname      | <Name>         |
      | filesubj       | <Betreff>      |
      | objterms       | <Schlagworte>  |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    Und bei der Antwort der REST-Anfrage enthält das Attribut "giobjecttype" eine Liste mit den Elementen
      | name         |
      | Testdokument |
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI unter der Bezeichnung "dokumentcooid" abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseAusgaenge}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert          |
      | status    | 0             |
      | shortname | <Name>        |
      | filesubj  | <Betreff>     |
      | objterms  | <Schlagworte> |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |

    Beispiele:
      | Name                                                                           | Betreff                               | Schlagworte    |
      | Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Ausgangsdokument | Testausgangsdokument in einem Vorgang | Futtertest;BuB |

  Szenariogrundriss: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolgreich - Erfolgreiches Anlegen eines Ausgangs ohne Schriftstück
    # Voraussetzung herstellen: Akte und Vorgang anlegen bzw. prüfen ob sie vorhanden sind
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Anlegen des Ausgangs über die REST EAI
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut       | Wert           |
      | referrednumber | {vorgangcooid} |
      | shortname      | <Name>         |
      | filesubj       | <Betreff>      |
      | objterms       | <Schlagworte>  |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI unter der Bezeichnung "dokumentcooid" abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseAusgaenge}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert          |
      | status    | 0             |
      | shortname | <Name>        |
      | filesubj  | <Betreff>     |
      | objterms  | <Schlagworte> |
    Und wird bei der Antwort der SOAP-Anfrage das Attribut "gimetadatatype" nicht zurückgegeben

    Beispiele:
      | Name                                                                           | Betreff                               | Schlagworte    |
      | Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Ausgangsdokument | Testausgangsdokument in einem Vorgang | Futtertest;BuB |

  Szenario: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolgreich - Erfolgreiches Anlegen eines Ausgangs ohne optionalen Ausgangsparametern
   # Voraussetzung herstellen: Akte und Vorgang anlegen bzw. prüfen ob sie vorhanden sind
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Anlegen des Ausgangs über die REST EAI
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert           |
      | referrednumber | {vorgangcooid} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "Testautomatisierung - REST EAI"
    Und bei der Antwort der REST-Anfrage enthält das Attribut "giobjecttype" eine Liste mit den Elementen
      | name         |
      | Testdokument |
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI unter der Bezeichnung "dokumentcooid" abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseAusgaenge}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |

   # Anmerkungen: der Dokumenttyp (subfiletype) und das Dokumententemplate (doctemplate) hängen zusammen: man sucht im DMS nach dem Dokumenttyp (kann direkt bei der Auswahl ausgewählt werden).
  # Das Dokumententemplate ist dann die Vorlage innerhalb des Dokumenttyps (unter dem Tab "Initialisierung" eines Dokumenttypen zu finden).
  # Der Name des Dokumententemplates ist der Name der Vorlage.
  Szenariogrundriss: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolgreich - Erfolgreiches Anlegen eines Ausgangs mit allen Ausgangsparametern und einem Schriftstück
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    # !!! Eigentlich müsste man hier die Vorlage anlegen, die man braucht. Aber das geht nicht über die Schnittstelle -> Daher große Abhängigkeit zu Dokumenttyo "Test Dokumenttyp"
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "Eingang" mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Eingangsdokument" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "eingangsdokumentcooid" abgespeichert
    Und der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut         | Wert                  |
      | referrednumber   | {vorgangcooid}        |
      | shortname        | <Name>                |
      | filesubj         | <Betreff>             |
      | objterms         | <Schlagworte>         |
      | accdef           | <Zugriffsdefinition>  |
      | referredincoming | <Eingang-Cooid>       |
      | outgoingdate     | <Ausgangszeitpunkt>   |
      | subfiletype      | <Dokumenttyp>         |
      | doctemplate      | <Dokumenten-Template> |
      | incattachments   | <Sonstige Anlagen>    |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    Und bei der Antwort der REST-Anfrage enthält das Attribut "giobjecttype" eine Liste mit den Elementen
      | name                  |
      | Testdokument          |
      | <Dokumenten-Template> |
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI unter der Bezeichnung "dokumentcooid" abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseAusgaenge}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut         | Wert                 |
      | status           | 0                    |
      | shortname        | <Name>               |
      | filesubj         | <Betreff>            |
      | objterms         | <Schlagworte>        |
      | accdef           | <Zugriffsdefinition> |
      | incattachments   | <Sonstige Anlagen>   |
      | referredincoming | <Eingang-Cooid>      |
      | outgoingdate     | <Ausgangszeitpunkt>  |
      | subfiletype      | <Dokumenttyp>        |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | <Dokumenten-Template>   | odt                          | Textdokument            |

    Beispiele:
      | Name                                                                                           | Betreff                               | Schlagworte    | Zugriffsdefinition                                          | Eingang-Cooid           | Ausgangszeitpunkt         | Dokumenttyp      | Sonstige Anlagen | Dokumenten-Template       |
      | Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Ausgangsdokument - {zufallsuuid} | Testausgangsdokument in einem Vorgang | Futtertest;BuB | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | {eingangsdokumentcooid} | 2023-08-23T08:02:40+02:00 | Test Dokumenttyp | Bebauungsplan    | Vorlage_Schriftstück_Word |

  Szenariogrundriss: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolgreich - Erfolgreiches Anlegen eines Ausgangs mit Übergabe von mehreren Dokumenten
    # Voraussetzung herstellen: Akte und Vorgang anlegen bzw. prüfen ob sie vorhanden sind
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Anlegen des Ausgangs über die REST EAI
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" und den Schriftstücken "Testdokument.pdf;Testdokument2.pdf" die Daten anlegt
      | Attribut       | Wert           |
      | referrednumber | {vorgangcooid} |
      | shortname      | <Name>         |
      | filesubj       | <Betreff>      |
      | objterms       | <Schlagworte>  |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    Und bei der Antwort der REST-Anfrage enthält das Attribut "giobjecttype" eine Liste mit den Elementen
      | name          |
      | Testdokument  |
      | Testdokument2 |
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI unter der Bezeichnung "dokumentcooid" abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseAusgaenge}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert          |
      | status    | 0             |
      | shortname | <Name>        |
      | filesubj  | <Betreff>     |
      | objterms  | <Schlagworte> |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument2           | pdf                          | PDF-Dokument            |

    Beispiele:
      | Name                                                                           | Betreff                               | Schlagworte    |
      | Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Ausgangsdokument | Testausgangsdokument in einem Vorgang | Futtertest;BuB |

  Szenariogrundriss: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolgreich - Erfolgreiches Anlegen eines Ausgangs mit Referenz auf ein existierendes Eingangsdokument
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Dokument vom Typ "Eingang" mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Eingangsdokument - {zufallsuuid}" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "eingangsdokumentcooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut         | Wert            |
      | referrednumber   | {vorgangcooid}  |
      | shortname        | <Name>          |
      | referredincoming | <Eingang-Cooid> |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI unter der Bezeichnung "dokumentcooid" abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseAusgaenge}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut         | Wert            |
      | status           | 0               |
      | shortname        | <Name>          |
      | referredincoming | <Eingang-Cooid> |
    Und wird bei der Antwort der SOAP-Anfrage das Attribut "gimetadatatype" nicht zurückgegeben

    Beispiele:
      | Name                                                                                           | Eingang-Cooid           |
      | Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Ausgangsdokument - {zufallsuuid} | {eingangsdokumentcooid} |

  Szenariogrundriss: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolgreich - Anlegen eines Ausgangs mit Übergabe einer anderen Zugriffsdefinition
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut       | Wert                 |
      | referrednumber | {vorgangcooid}       |
      | shortname      | <Name>               |
      | accdef         | <Zugriffsdefinition> |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI unter der Bezeichnung "dokumentcooid" abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseAusgaenge}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert                 |
      | status    | 0                    |
      | shortname | <Name>               |
      | accdef    | <Zugriffsdefinition> |
    Und wird bei der Antwort der SOAP-Anfrage das Attribut "gimetadatatype" nicht zurückgegeben

    Beispiele:
      | Name                                                                                           | Zugriffsdefinition                                       |
      | Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Ausgangsdokument - {zufallsuuid} | Zugriffsdefinition für Schriftgutobjekte des Eigentümers |

  Szenariogrundriss: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolgreich - Anlegen eines Ausgangs mit unterschiedlichen Rollen
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Angenommen der Nutzer "m.muensterkoetter" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "<Rolle>" gesetzt wird
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut       | Wert                                                                                           |
      | referrednumber | {vorgangcooid}                                                                                 |
      | shortname      | Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Ausgangsdokument - {zufallsuuid} |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Ausgangsdokument - {zufallsuuid}"
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI unter der Bezeichnung "dokumentcooid" abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseAusgaenge}" abruft
      | Attribut   | Wert              |
      | userlogin  | m.muensterkoetter |
      | objaddress | {dokumentcooid}   |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert                                                                                           |
      | status    | 0                                                                                              |
      | shortname | Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Ausgangsdokument - {zufallsuuid} |
    Und wird bei der Antwort der SOAP-Anfrage das Attribut "gimetadatatype" nicht zurückgegeben

    Beispiele:
      | Rolle            |
      | DocumentManager  |
      | OfficialInCharge |
      | Head             |

  # Anlegen eines Ausgangs auf dem Schreibtisch (Aufruf des Calls ohne referrednumber)

  Szenariogrundriss: REST EAI - Ausgänge - Ausgang anlegen - Schreibtisch - Erfolgreich - Erfolgreiches Anlegen eines Ausgangs auf dem Schreibtisch mit einem Schriftstück
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut  | Wert          |
      | shortname | <Name>        |
      | filesubj  | <Betreff>     |
      | objterms  | <Schlagworte> |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    Und bei der Antwort der REST-Anfrage enthält das Attribut "giobjecttype" eine Liste mit den Elementen
      | name         |
      | Testdokument |
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI unter der Bezeichnung "dokumentcooid" abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseAusgaenge}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert          |
      | status    | 0             |
      | shortname | <Name>        |
      | filesubj  | <Betreff>     |
      | objterms  | <Schlagworte> |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |

    Beispiele:
      | Name                                                                                 | Betreff                                   | Schlagworte    |
      | Testautomatisierung - REST EAI - Ausgang auf Schreibtisch anlegen - Ausgangsdokument | Testausgangsdokument auf dem Schreibtisch | Futtertest;BuB |


  Szenariogrundriss: REST EAI - Ausgänge - Ausgang anlegen - Schreibtisch - Erfolgreich - Erfolgreiches Anlegen eines Ausgangs auf dem Schreibtisch ohne Schriftstück
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut  | Wert          |
      | shortname | <Name>        |
      | filesubj  | <Betreff>     |
      | objterms  | <Schlagworte> |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI unter der Bezeichnung "dokumentcooid" abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseAusgaenge}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {dokumentcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert          |
      | status    | 0             |
      | shortname | <Name>        |
      | filesubj  | <Betreff>     |
      | objterms  | <Schlagworte> |
    Und wird bei der Antwort der SOAP-Anfrage das Attribut "gimetadatatype" nicht zurückgegeben

    Beispiele:
      | Name                                                                                 | Betreff                                   | Schlagworte    |
      | Testautomatisierung - REST EAI - Ausgang auf Schreibtisch anlegen - Ausgangsdokument | Testausgangsdokument auf dem Schreibtisch | Futtertest;BuB |


  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenario: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolglos - Anlegen eines Ausgangs als Fachadmin nicht erlaubt
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und der Nutzer "m.muensterkoetter" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "COO.2150.9150.1.3429" gesetzt wird
    Und der Header "jobposition" auf den Wert "OpAdmin" gesetzt wird
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut       | Wert                                                                           |
      | referrednumber | {vorgangcooid}                                                                 |
      | shortname      | Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Ausgangsdokument |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 27 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Stelle \"Fachadministration\" darf nicht verwendet werden"

  Szenario: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolglos - Erfolgloses Anlegen eines Ausgangs mit fehlerhaften COO-Adresse (Coo-Adresse existiert nicht)
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut       | Wert                    |
      | referrednumber | COO.1111.1111.0.1100000 |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 3 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: Objektadresse"

  Szenario: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolglos - Erfolgloses Anlegen eines Ausgangs mit fehlerhaften COO-Adresse (Coo-Adresse einer Akte)
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut       | Wert         |
      | referrednumber | {aktencooid} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"{aktencooid}\" ist ungültig, da das übergebene Objekt von der Objektklasse \"Sachakte\" ist und dies nicht mit der/den erwarteten Objektklasse/n \"Vorgang\" übereinstimmt."

  Szenario: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolglos - Erfolgloses Anlegen eines Ausgangs mit fehlerhaften COO-Adresse (kein Aufbau wie eine Coo-Adresse)
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut       | Wert     |
      | referrednumber | TestTest |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"TestTest\""

  Szenario: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolglos - Erfolgloses Anlegen eines Vorgang und mitschicken eines fehlerhaften Inhaltes bei Zugriffsdefinition
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut       | Wert                          |
      | referrednumber | {vorgangcooid}                |
      | accdef         | Zugriffsdefinition ist falsch |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 7 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: \"Zugriffsdefinition\": \"Zugriffsdefinition ist falsch\" enthält einen ungültigen Wert."

  Szenario: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolglos - Erfolgloses Anlegen eines Ausgangs mit fehlerhaften Eingangs-COO-Adresse
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut         | Wert           |
      | referrednumber   | {vorgangcooid} |
      | referredincoming | {vorgangcooid} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"{vorgangcooid}\" ist ungültig, da das übergebene Objekt von der Objektklasse \"Vorgang\" ist und dies nicht mit der/den erwarteten Objektklasse/n \"Eingang\" übereinstimmt."

  Szenario: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolglos - Erfolgloses Anlegen eines Ausgangs mit ungültigen Parameter Dokumententyp
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut       | Wert           |
      | referrednumber | {vorgangcooid} |
      | subfiletype    | TestTest       |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "\"Dokumenttyp\" enthält einen ungültigen Wert."

  Szenario: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolglos - Erfolgloses Anlegen eines Ausgangs mit ungültigen Parameter Ausgangszeitpunkt
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut       | Wert           |
      | referrednumber | {vorgangcooid} |
      | outgoingdate   | TestTest       |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 500 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "INTERN" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Cannot deserialize value of type `java.time.OffsetDateTime` from String \"TestTest\""

  Szenario: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolglos - Erfolgloses Anlegen eines Ausgangs mit fehlerhaften Benutzer im DMS
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und der Nutzer "ex.nichtexistierenderBenutzer" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "COO.2150.9150.1.3429" gesetzt wird
    Und der Header "jobposition" auf den Wert "DocumentManager" gesetzt wird
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut       | Wert                                                                           |
      | referrednumber | {vorgangcooid}                                                                 |
      | shortname      | Testautomatisierung - REST EAI - Ausgang an Vorgang anlegen - Ausgangsdokument |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers"

  Szenario: REST EAI - Ausgänge - Ausgang anlegen - Vorgang - Erfolglos - Erfolgloses Anlegen eines Ausgangs mit fehlerhaften Parametern
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" die Daten anlegt
      | Attribut | Wert     |
      | test1    | 123      |
      | test2    | 4567     |
      | test3    | testtest |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 500 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "INTERN" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Unrecognized field \"test1\""