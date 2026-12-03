#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

@SpeicherDaten(dmsAktionLeseEingang,ReadIncomingGI)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)

@resteai
Funktionalität: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen
  Über den Endpunkt werden Eingänge im Arbeitsvorrat des übergebenen Nutzers anlegt, welche dort bestätigt werden können

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolgreich - Eingang im Arbeitsvorrat anlegen und setzen von allen Parametern mit einem Schriftstück
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut                  | Wert                         |
      | shortname                 | <Name>                       |
      | filesubj                  | <Betreff>                    |
      | objterms                  | <Schlagworte>                |
      | accdef                    | <Zugriffsdefinition>         |
      | fremdGeschaeftszeichen    | <Fremdgeschäftszeichen>      |
      | hinweise                  | <Hinweis>                    |
      | sonstigeAnlagen           | <Sonstige Anlagen>           |
      | nutzeOrganisationseinheit | <Nutze Organisationseinheit> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    Und bei der Antwort der REST-Anfrage enthält das Attribut "schriftstuecke" eine Liste mit den Elementen
      | name         |
      | Testdokument |
     # COO-Adresse abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseEingang}" abruft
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
      | documentremarks | <Hinweis>               |
      | incattachments  | <Sonstige Anlagen>      |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |

    Beispiele:
      | Name                 | Betreff                                               | Schlagworte  | Zugriffsdefinition                                               | Fremdgeschäftszeichen                  | Hinweis                   | Sonstige Anlagen | Nutze Organisationseinheit |
      | Testeingang REST EAI | Testeingang im Arbeitsvorrat über Testautomatisierung | Schlag;Worte | Zugriffsdefinition für Schriftgutobjekte (allgemein bearbeitbar) | A2016-10-2016-Landeshauptstadt-München | Antrag auf Baugenehmigung | Bebauungsplan    | false                      |

  Szenariogrundriss: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolgreich - Anlegen eines Eingangs im Arbeitsvorrat mit dem Setzen von allen Parametern ohne Schriftstück
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "" die Daten anlegt
      | Attribut                  | Wert                         |
      | shortname                 | <Name>                       |
      | filesubj                  | <Betreff>                    |
      | objterms                  | <Schlagworte>                |
      | accdef                    | <Zugriffsdefinition>         |
      | fremdGeschaeftszeichen    | <Fremdgeschäftszeichen>      |
      | hinweise                  | <Hinweis>                    |
      | sonstigeAnlagen           | <Sonstige Anlagen>           |
      | nutzeOrganisationseinheit | <Nutze Organisationseinheit> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    Und bei der Antwort der REST-Anfrage enthält das Attribut "schriftstuecke" eine leere Liste
     # COO-Adresse abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseEingang}" abruft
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
      | documentremarks | <Hinweis>               |
      | incattachments  | <Sonstige Anlagen>      |
    Und bei der Antwort der SOAP-Anfrage wird das Attribute "gimetadatatype" nicht zurückgegeben

    Beispiele:
      | Name                 | Betreff                                               | Schlagworte  | Zugriffsdefinition                                               | Fremdgeschäftszeichen                  | Hinweis                   | Sonstige Anlagen | Nutze Organisationseinheit |
      | Testeingang REST EAI | Testeingang im Arbeitsvorrat über Testautomatisierung | Schlag;Worte | Zugriffsdefinition für Schriftgutobjekte (allgemein bearbeitbar) | A2016-10-2016-Landeshauptstadt-München | Antrag auf Baugenehmigung | Bebauungsplan    | false                      |


  Szenario: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolgreich - Eingang im Arbeitsvorrat anlegen und dabei keine Ausgangsparametern und keine Schriftstücke übergeben
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseEingang}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage die Attribute "filesubj;objterms;documentremarks;incattachments;gimetadatatype" nicht zurückgegeben

  Szenario: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolgreich - Eingang im Arbeitsvorrat anlegen und dabei keine Ausgangsparameter und 2 Schriftstücken übergeben
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "Testdokument.pdf;Testdokument2.pdf" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und bei der Antwort der REST-Anfrage enthält das Attribut "schriftstuecke" eine Liste mit den Elementen
      | name          |
      | Testdokument  |
      | Testdokument2 |
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseEingang}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage die Attribute "filesubj;objterms;documentremarks;incattachments" nicht zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |
      | Testdokument2           | pdf                          | PDF-Dokument            |


  Szenariogrundriss: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolgreich - Eingang im Arbeitsvorrat anlegen mit Übergabe des Namens und mehrerer Schriftstücke
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "Testdokument.pdf;Testdokument2.pdf" die Daten anlegt
      | Attribut  | Wert   |
      | shortname | <Name> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    Und bei der Antwort der REST-Anfrage enthält das Attribut "schriftstuecke" eine Liste mit den Elementen
      | name          |
      | Testdokument  |
      | Testdokument2 |
     # COO-Adresse abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseEingang}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "shortname" der Inhalt "<Name>" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage die Attribute "filesubj;objterms;documentremarks;incattachments" nicht zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument            | pdf                          | PDF-Dokument            |
      | Testdokument2           | pdf                          | PDF-Dokument            |

    Beispiele:
      | Name                 |
      | Testeingang REST EAI |

  # ! ----------------------------
  # Vorsicht! nutzeOrganisationseinheit bewirkt, dass eine E-Mail an alle KM53 Mitglieder rausgeschickt wird. Daher ist der Testfall nicht als automatisierter Testfall zu empfehlen!
  # nutzeOrganisationseinheit: Wenn true, wird die Aktivität „Neuer Eingang“ an die OE (ohne Benutzer vorgeschrieben).

  # Szenario: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolgreich - Eingang im Arbeitsvorrat anlegen mit Übergabe des Parameter nutzeOrganisationseinheit
  #   Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
  #   Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
  #      | Attribut                  | Wert |
  #      | nutzeOrganisationseinheit | true |
  #   Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
  #   Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
  #   # Daten im DMS überprüfen
  #   Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseEingang}" abruft
  #     | userlogin   | objaddress |
  #     | test.regression | {cooid}    |
  #   Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

  # ! ----------------------------

  Szenariogrundriss: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolgreich - Eingang im Arbeitsvorrat anlegen mit mehreren Rollen
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "<Rolle>" gesetzt wird
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "cooid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseEingang}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {cooid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    Beispiele:
      | Rolle            |
      | DocumentManager  |
      | OfficialInCharge |

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenario: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolglos - Eingang im Arbeitsvorrat anlegen mit der Rolle Fachadmin nicht erlaubt
    Angenommen der Nutzer "m.muensterkoetter" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "COO.2150.9150.1.3429" gesetzt wird
    Und der Header "jobposition" auf den Wert "OpAdmin" gesetzt wird
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 27 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Stelle \"Fachadministration\" darf nicht verwendet werden"

  Szenario: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolglos - Eingang im Arbeitsvorrat anlegen und mitschicken von fehlerhaften Parametern
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut | Wert     |
      | test1    | 123      |
      | test2    | 4567     |
      | test3    | testtest |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 500 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "INTERN" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Unrecognized field \"test1\""

  Szenario: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolglos - Eingang im Arbeitsvorrat anlegen und mitschicken eines fehlerhaften Inhaltes bei der Zugriffsdefinition
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut | Wert                          |
      | accdef   | Zugriffsdefinition ist falsch |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 7 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: \"Zugriffsdefinition\": \"Zugriffsdefinition ist falsch\" enthält einen ungültigen Wert."

  Szenario: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolglos - Eingang im Arbeitsvorrat anlegen und mitschicken eines fehlerhaften Inhaltes beim Parameter nutzeOrganisationseinheit
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut                  | Wert                                 |
      | nutzeOrganisationseinheit | nutzeOrganisationseinheit ist falsch |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 500 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "INTERN" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Cannot deserialize value of type `boolean` from String \"nutzeOrganisationseinheit ist falsch\": only \"true\"/\"True\"/\"TRUE\" or \"false\"/\"False\"/\"FALSE\" recognized"

  Szenario: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolglos - Eingang im Arbeitsvorrat anlegen mit nicht existierenden Benutzer im DMS
    Angenommen der Nutzer "ex.nichtexistierenderBenutzer" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers"

  Szenario: REST EAI - Arbeitsvorrat - Eingang im Arbeitsvorrat anlegen - Erfolglos - Eingang im Arbeitsvorrat anlegen mit nicht existierenden Rolle im DMS
    Angenommen der Nutzer "m.muensterkoetter" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "ExistiertNicht" gesetzt wird
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.arbeitsvorrat.eingaenge" mit der COO-Adresse "" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 22 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Rolle (ExistiertNicht|{organisationseinheit}) nicht identifizierbar"