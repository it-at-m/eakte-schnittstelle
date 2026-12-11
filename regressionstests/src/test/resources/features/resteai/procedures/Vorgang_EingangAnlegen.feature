#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2023

@SpeicherDaten(cooid1,COO.2150.9151.1.1208484)
@SpeicherDaten(dmsAktionsnameLeseEingaenge,ReadIncomingGI)

@resteai
Funktionalität: REST EAI - Vorgänge - Anlegen von eines Eingangs

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiches Anlegen eines Eingangs
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: REST EAI - Vorgänge - Anlegen von eines Eingangs - Erfolgreich - Anlegen eines Eingangs in einem existierenden Vorgang
    # Anlegen des Eingangs über die REST EAI
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "{cooid1}" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut        | Wert               |
      | shortname       | <Name>             |
      | filesubj        | <Betreff>          |
      | objterms        | <Schlagworte>      |
      | sonstigeAnlagen | <Sonstige Anlagen> |
    # Antwort von REST EAI überprüfen
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # COO-Adresse des Eingangs abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseEingaenge}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert               |
      | status         | 0                  |
      | shortname      | <Name>             |
      | filesubj       | <Betreff>          |
      | objterms       | <Schlagworte>      |
      | incattachments | <Sonstige Anlagen> |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |

    Beispiele:
      | Name                 | Betreff                               | Schlagworte | Sonstige Anlagen |
      | Eingangstestdokument | Testeingangsdokument in einem Vorgang | Futtertest  | Bebauungsplan    |


  Szenario: REST EAI - Vorgänge - Anlegen von eines Eingangs - Erfolgreich - Anlegen eines Eingangs ohne Ausgangsparametern
    # Anlegen des Eingangs über die REST EAI
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "{cooid1}" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "Testvorgang"
    # COO-Adresse des Eingangs abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseEingaenge}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "shortname" der Inhalt "Testvorgang" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |

  Szenariogrundriss: REST EAI - Vorgänge - Anlegen von eines Eingangs - Erfolgreich - Anlegen eines Eingangs mit einem größeren Schriftstück
    # Anlegen des Eingangs über die REST EAI
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "{cooid1}" und den Schriftstücken "<Datei mit Endung>" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "Testvorgang"
    # COO-Adresse des Eingangs abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseEingaenge}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "shortname" der Inhalt "Testvorgang" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | <Dateiname>             | pdf                          | PDF-Dokument            |

    Beispiele:
      | Dateiname         | Datei mit Endung      |
      | Testdokument_40MB | Testdokument_40MB.pdf |
      | Testdokument_80MB | Testdokument_80MB.pdf |


  Szenariogrundriss: REST EAI - Vorgänge - Anlegen von eines Eingangs - Erfolgreich - Anlegen eines Ausgangs mit der Übergabe von allen Ausgangsparametern
    # Anlegen des Eingangs über die REST EAI
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "{cooid1}" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut               | Wert                    |
      | shortname              | <Name>                  |
      | filesubj               | <Betreff>               |
      | objterms               | <Schlagworte>           |
      | accdef                 | <Zugriffsdefinition>    |
      | fremdGeschaeftszeichen | <Fremdgeschäftszeichen> |
      | hinweise               | <Hinweise>              |
      | sonstigeAnlagen        | <Sonstige Anlagen>      |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # COO-Adresse des Eingangs abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseEingaenge}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                    |
      | status          | 0                       |
      | shortname       | <Name>                  |
      | filesubj        | <Betreff>               |
      | objterms        | <Schlagworte>           |
      | accdef          | <Zugriffsdefinition>    |
      | foreignnr       | <Fremdgeschäftszeichen> |
      | documentremarks | <Hinweise>              |
      | incattachments  | <Sonstige Anlagen>      |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |

    Beispiele:
      | Name                         | Betreff                               | Schlagworte | Zugriffsdefinition                                          | Fremdgeschäftszeichen                  | Hinweise                  | Sonstige Anlagen |
      | Testdokument mit allen Daten | Testausgangsdokument in einem Vorgang | Futtertest  | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | A2016-10-2016-Landeshauptstadt-München | Antrag auf Baugenehmigung | Bebauungsplan    |


  Szenariogrundriss: REST EAI - Vorgänge - Anlegen von eines Eingangs - Erfolgreich - Anlegen eines Ausgangs mit der Übergabe von mehreren Dokumenten
    # Anlegen des Eingangs über die REST EAI
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "{cooid1}" und den Schriftstücken "Testdokument.pdf;Testdokument2.pdf" die Daten anlegt
      | Attribut        | Wert               |
      | shortname       | <Name>             |
      | filesubj        | <Betreff>          |
      | objterms        | <Schlagworte>      |
      | sonstigeAnlagen | <Sonstige Anlagen> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # COO-Adresse des Eingangs abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseEingaenge}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert               |
      | status         | 0                  |
      | shortname      | <Name>             |
      | filesubj       | <Betreff>          |
      | objterms       | <Schlagworte>      |
      | incattachments | <Sonstige Anlagen> |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument2           | pdf                          | PDF-Dokument            |

    Beispiele:
      | Name                                           | Betreff                               | Schlagworte    | Sonstige Anlagen |
      | Anlegen eines Eingangs mit mehreren Dokumenten | Testausgangsdokument in einem Vorgang | Futtertest;BuB | Bebauungsplan    |


  Szenariogrundriss: REST EAI - Vorgänge - Anlegen von eines Eingangs - Erfolgreich - Anlegen eines Eingangs mit einer anderen Zugriffsdefinition
    # Anlegen des Eingangs über die REST EAI
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "{cooid1}" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut  | Wert                 |
      | shortname | <Name>               |
      | accdef    | <Zugriffsdefinition> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # COO-Adresse des Eingangs abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseEingaenge}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert                 |
      | status    | 0                    |
      | shortname | <Name>               |
      | accdef    | <Zugriffsdefinition> |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |

    Beispiele:
      | Name                                        | Zugriffsdefinition                                       |
      | Testdokument mit anderer Zugriffsdefinition | Zugriffsdefinition für Schriftgutobjekte des Eigentümers |


  Szenariogrundriss: REST EAI - Vorgänge - Anlegen von eines Eingangs - Erfolgreich - Anlegen eines Eingangs ohne Dokumenten
    # Anlegen des Eingangs über die REST EAI
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "{cooid1}" und den Schriftstücken "" die Daten anlegt
      | Attribut  | Wert   |
      | shortname | <Name> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # COO-Adresse des Eingangs abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseEingaenge}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "shortname" der Inhalt "<Name>" zurückgegeben

    Beispiele:
      | Name                           |
      | Testeingang ohne Schriftstücke |

  Szenariogrundriss: REST EAI - Vorgänge - Anlegen von eines Eingangs - Erfolgreich - Anlegen eines Eingangs mit unterschiedlichen Rollen
    # Anlegen des Eingangs über die REST EAI
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "COO.2150.9150.1.3359" gesetzt wird
    Und der Header "jobposition" auf den Wert "<Rolle>" gesetzt wird
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "{cooid1}" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut  | Wert                                  |
      | shortname | Eingang anlegen mit der Rolle <Rolle> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und bei der Antwort der REST-Anfrage enthält das Attribut "schriftstuecke" eine Liste mit den Elementen
      | name         |
      | Testdokument |
    # COO-Adresse des Eingangs abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseEingaenge}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "shortname" der Inhalt "Eingang anlegen mit der Rolle <Rolle>" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |

    Beispiele:
      | Rolle            |
      | DocumentManager  |
      | OfficialInCharge |

  #---------------------------------------------------------------------------------------------------------------------
  # Fehlerhaftes Anlegen eines Eingangs
  #---------------------------------------------------------------------------------------------------------------------

  # 400er Fehler
  Szenario: REST EAI - Vorgänge - Anlegen von eines Eingangs - Fehlerhaft - Anlegen eines Eingangs mit Übergabe eines nicht existierenden Objekts (COO-Adresse)
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "COO.2150.9151.0.1206980" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 3 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: Objektadresse"
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben

  Szenario: REST EAI - Vorgänge - Anlegen von eines Eingangs - Fehlerhaft - Anlegen eines Eingangs mit Übergabe einer ungültigen COO-Adresse
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "TestTestTest" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"TestTestTest\""
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben

  Szenario: REST EAI - Vorgänge - Anlegen von eines Eingangs - Fehlerhaft - Anlegen eines Eingangs mit Übergabe einer fehlerhaften Zugriffsdefinition
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "{cooid1}" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut | Wert                          |
      | accdef   | Zugriffsdefinition ist falsch |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 7 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: \"Zugriffsdefinition\": \"Zugriffsdefinition ist falsch\" enthält einen ungültigen Wert."

  Szenario: REST EAI - Vorgänge - Anlegen von eines Eingangs - Fehlerhaft - Anlegen eines Eingangs mit fehlerhaften Benutzer im DMS
    Angenommen der Nutzer "ex.nichtexistierenderBenutzer" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "{cooid1}" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers"

  Szenario: REST EAI - Vorgänge - Anlegen von eines Eingangs - Fehlerhaft - Anlegen eines Eingangs mit fehlerhaften COO-Adresse (kein Vorgang)
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "COO.2150.9151.1.1208330" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.9151.1.1208330\" ist ungültig, da das übergebene Objekt von der Objektklasse \"Eingang\" ist und dies nicht mit der/den erwarteten Objektklasse/n \"Vorgang\" übereinstimmt."

  # 500er Fehler
  Szenario: REST EAI - Vorgänge - Anlegen von eines Eingangs - Fehlerhaft - Anlegen eines Eingangs mit fehlerhaften Parametern
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge.eingaenge" mit der COO-Adresse "{cooid1}" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut | Wert     |
      | test1    | 123      |
      | test2    | 4567     |
      | test3    | testtest |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 500 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "INTERN" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Unrecognized field \"test1\""