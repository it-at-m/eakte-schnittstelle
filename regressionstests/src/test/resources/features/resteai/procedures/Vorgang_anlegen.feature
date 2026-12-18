#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2023

@SpeicherDaten(dmsAktionLeseVorgang,ReadProcedureGI)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)
@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1055994)

@resteai
Funktionalität: REST EAI - Vorgänge - Vorgang anlegen

  Grundlage:
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Automatisch angelegte Akte - Vorgang anlegen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "Akte" abgespeichert

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: REST EAI - Vorgänge - Vorgang anlegen - Erfolgreich - Vorgang mit allen Feldern anlegen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut        | Wert                                  |
      | referrednumber  | {Akte}                           |
      | shortname       | <Name>                                |
      | filesubj        | <Betreff>                             |
      | objterms        | <Schlagworte>                         |
      | accdef          | <Zugriffsdefinition>                  |
      | fileruntimefrom | <Laufzeitbeginn>                      |
      | fileruntimetill | <Laufzeitende>                        |
      | procremark      | <BemerkungFuerProzessverantwortliche> |
      | filetype        | <Vorgangsart>                         |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseVorgang}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {objid}     |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                                  |
      | status          | 0                                     |
      | shortname       | <Name>                                |
      | filesubj        | <Betreff>                             |
      | objterms        | <Schlagworte>                         |
      | fileruntimefrom | <Laufzeitbeginn>                      |
      | fileruntimetill | <Laufzeitende>                        |
      | accdef          | <Zugriffsdefinition>                  |
      | procremark      | <BemerkungFuerProzessverantwortliche> |
      | filetype        | <Vorgangsart>                         |

    Beispiele:
      | Name                 | Betreff             | Schlagworte  | Zugriffsdefinition                                               | Laufzeitbeginn            | Laufzeitende              | BemerkungFuerProzessverantwortliche | Vorgangsart  |
      | Testvorgang REST EAI | Betreff Testvorgang | Schlag;Worte | Zugriffsdefinition für Schriftgutobjekte (allgemein bearbeitbar) | 2023-10-12T00:00:00+02:00 | 2025-12-31T00:00:00+01:00 | Warte auf Rückmeldung               | Elektronisch |


  Szenario: REST EAI - Vorgänge - Vorgang anlegen - Erfolgreich - Vorgang anlegen und optionale Felder leer lassen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut       | Wert        |
      | referrednumber | {Akte} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseVorgang}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {objid}     |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut | Wert                                                        |
      | status   | 0                                                           |
      | bostate  | Erstellt                                                    |
      | accdef   | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) |
      | filetype | Elektronisch                                                |
    Und werden bei der Antwort der SOAP-Anfrage die Attribute "filesubj;objterms;fileruntimefrom;fileruntimetill;procremark" nicht zurückgegeben

  Szenariogrundriss: REST EAI - Vorgänge - Vorgang anlegen - Erfolgreich - Vorgang mit dem Parameter Namen anlegen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut       | Wert        |
      | referrednumber | {Akte} |
      | shortname      | <Name>      |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseVorgang}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {objid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "shortname" der Inhalt "<Name>" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage die Attribute "filesubj;objterms;fileruntimefrom;fileruntimetill;procremark" nicht zurückgegeben

    Beispiele:
      | Name                                 |
      | Testvorgang über Testautomatisierung |

  Szenariogrundriss: REST EAI - Vorgänge - Vorgang anlegen - Erfolgreich - Vorgang mit mehreren Rollen anlegen
    Angenommen der Nutzer "m.muensterkoetter" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "<Rolle>" gesetzt wird
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut       | Wert        |
      | referrednumber | {Akte} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseVorgang}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {objid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    Beispiele:
      | Rolle            |
      | OfficialInCharge |
      | DocumentManager  |

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenario: REST EAI - Vorgänge - Vorgang anlegen - Erfolglos - Vorgang mit fehlerhaften Parametern anlegen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut       | Wert        |
      | referrednumber | {Akte} |
      | test1          | 123         |
      | test2          | 4567        |
      | test3          | testtest    |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 500 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "INTERN" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Unrecognized field \"test2\""

  Szenario: REST EAI - Vorgänge - Vorgang anlegen - Erfolglos - Vorgang mit fehlerhaften Parameter Zugriffsdefinition anlegen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut       | Wert                          |
      | referrednumber | {Akte}                   |
      | accdef         | Zugriffsdefinition ist falsch |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 7 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: \"Zugriffsdefinition\": \"Zugriffsdefinition ist falsch\" enthält einen ungültigen Wert."

  Szenario: REST EAI - Vorgänge - Vorgang anlegen - Erfolglos - Vorgang mit fehlerhaften Parameter Vorgangsart anlegen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut       | Wert                   |
      | referrednumber | {Akte}            |
      | filetype       | Vorgangsart ist falsch |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "\"Art des Vorgangs\" enthält einen ungültigen Wert."

  Szenario: REST EAI - Vorgänge - Vorgang anlegen - Erfolglos - Vorgang mit fehlerhaften COO-Adresse der Akte anlegen (Adresse eines Vorgangs)
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut       | Wert                    |
      | referrednumber | COO.2150.9151.1.1211676 |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.9151.1.1211676\" ist ungültig"

  Szenario: REST EAI - Vorgänge - Vorgang anlegen - Erfolglos - Vorgang mit nicht existierender Akten COO-Adresse anlegen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut       | Wert                    |
      | referrednumber | COO.2150.9151.1.1111000 |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.9151.1.1111000\" ist ungültig"

  Szenario: REST EAI - Vorgänge - Vorgang anlegen - Erfolglos - Vorgang mit ungültige COO-Adresse der Akte anlegen (kein Aufbau wie bei COO-Adressen)
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut       | Wert     |
      | referrednumber | Testtest |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"Testtest\""

  Szenario: REST EAI - Vorgänge - Vorgang anlegen - Erfolglos - Vorgang mit nicht existierenden Benutzer im DMS anlegen
    Angenommen der Nutzer "ex.nichtexistierenderBenutzer" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut       | Wert        |
      | referrednumber | {Akte} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers"

  Szenario: REST EAI - Vorgänge - Vorgang anlegen - Erfolglos - Vorgang mit nicht existierenden Rolle im DMS anlegen
    Angenommen der Nutzer "m.muensterkoetter" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "ExistiertNicht" gesetzt wird
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.vorgaenge.anlegen" die Daten anlegt
      | Attribut       | Wert        |
      | referrednumber | {Akte} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 22 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Rolle (ExistiertNicht|{organisationseinheit}) nicht identifizierbar"