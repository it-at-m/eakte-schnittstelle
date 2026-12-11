#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

@SpeicherDaten(dmsAktionLeseAkte,ReadFileGI)
#@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)
#@SpeicherDatenSpeicherDaten(aktenplaneintragcooid,COO.2150.9151.1.1073609)
@SpeicherDatenSpeicherDaten(aktenplaneintragcooid,COO.2150.8801.2.1122030)
@SpeicherDaten(organisationseinheit,COO.2150.8800.1.13257)

@resteai @testt
Funktionalität: REST EAI - Akten - Akten anlegen

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: REST EAI - Akten - Akten anlegen - Erfolgreich - Akte mit allen Feldern anlegen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut        | Wert                          |
      | shortname       | <Name>                        |
      | filesubj        | <Betreff>                     |
      | objterms        | <Schlagworte>                 |
      | apentry         | {aktenplaneintragcooid}       |
      | fileruntimefrom | <Laufzeitbeginn>              |
      | fileruntimetill | <Laufzeitende>                |
      | accdef          | <Zugriffsdefinition>          |
      | fileouobj       | {organisationseinheit}        |
      | procedureaccdef | <Zugriffsdefinition Vorgänge> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseAkte}" abruft
      | Attribut   | Wert     |
      | userlogin  | test.regression |
      | objaddress | {objid}  |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                          |
      | status          | 0                             |
      | shortname       | <Name>                        |
      | filesubj        | <Betreff>                     |
      | objterms        | <Schlagworte>                 |
      | accdef          | <Zugriffsdefinition>          |
      | fileruntimefrom | <Laufzeitbeginn>              |
      | fileruntimetill | <Laufzeitende>                |
      | fileouobj       | {organisationseinheit}        |
      | procedureaccdef | <Zugriffsdefinition Vorgänge> |

    Beispiele:
      | Name                             | Betreff                                          | Schlagworte  | Zugriffsdefinition                                               | Laufzeitbeginn            | Laufzeitende              | Zugriffsdefinition Vorgänge                                      |
      | Testakte aus Testautomatisierung | Diese Akte wurde über einen Cucumbertest erzeugt | Schlag;Worte | Eigene Organisationseinheit und Linienorganisation | 2023-10-12T00:00:00+02:00 | 2025-12-31T00:00:00+01:00 | Eigene Organisationseinheit und Linienorganisation |


  Szenario: REST EAI - Akten - Akten anlegen - Erfolgreich - Leere Akte anlegen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut | Wert                    |
      | apentry  | {aktenplaneintragcooid} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseAkte}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {objid}     |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert                                                        |
      | status    | 0                                                           |
      | accdef    | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) |
      | fileouobj | {organisationseinheit}                                      |
    Und werden bei der Antwort der SOAP-Anfrage die Attribute "filesubj;objterms;fileruntimefrom;fileruntimetill;procedureaccdef;giobjecttype" nicht zurückgegeben

  Szenariogrundriss: REST EAI - Akten - Akten anlegen - Erfolgreich - Akte nur mit Namen anlegen (der Rest wird automatisch gesetzt bzw. gar nicht gesetzt)
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut  | Wert                    |
      | shortname | <Name>                  |
      | apentry   | {aktenplaneintragcooid} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseAkte}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {objid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "shortname" der Inhalt "<Name>" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage die Attribute "filesubj;objterms;fileruntimefrom;fileruntimetill;procedureaccdef;giobjecttype" nicht zurückgegeben

    Beispiele:
      | Name                             |
      | Testakte aus Testautomatisierung |

  Szenariogrundriss: REST EAI - Akten - Akten anlegen - Erfolgreich - Anlegen einer Akte mit unterschiedlichen Rollen
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "<Rolle>" gesetzt wird
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut | Wert                    |
      | apentry  | {aktenplaneintragcooid} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # COO-Adresse des Ausgangs abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der REST-EAI abspeichert
    # Daten im DMS überprüfen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseAkte}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {objid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    Beispiele:
      | Rolle            |
      | Official         |
      | DocumentManager  |
      | OfficialInCharge |

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  #Deprecated
  #Szenario: REST EAI - Akten - Akten anlegen - Erfolglos - Anlegen einer Akte als Fachadmins nicht erlaubt
  #  Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
  #  Und der Header "joboe" auf den Wert "COO.2150.9150.1.3429" gesetzt wird
  #  Und der Header "jobposition" auf den Wert "OpAdmin" gesetzt wird
  #  Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
  #    |  |
  #  Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
  #  Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 27 zurückgegeben
  #  Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
  #  Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Stelle \"Fachadministration\" darf nicht verwendet werden"

  Szenario: REST EAI - Akten - Akten anlegen - Erfolglos - Anlegen einer Akte ohne Aktenplaneintrag Coo-Id
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"\""

  Szenario: REST EAI - Akten - Akten anlegen - Erfolglos - Anlegen einer Akte als Sachbearbeiter*in nicht erlaubt
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "OfficialInCharge" gesetzt wird
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut | Wert                    |
      | apentry  | {aktenplaneintragcooid} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ihre Rechte für Objektklasse für Objekte mit Objektliste \"Sachakte\" (Zugriffsrecht \"Objekt erzeugen\") reichen nicht aus"

  Szenario: REST EAI - Akten - Akten anlegen - Erfolglos - Anlegen einer Akte und mitschicken von fehlerhaften Parametern
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut | Wert                    |
      | apentry  | {aktenplaneintragcooid} |
      | test1    | 123                     |
      | test2    | 4567                    |
      | test3    | testtest                |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 500 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "INTERN" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Unrecognized field \"test2\""

  Szenario: REST EAI - Akten - Akten anlegen - Erfolglos - Anlegen einer Akte und mitschicken eines fehlerhaften Inhaltes bei Zugriffsdefinition
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut | Wert                          |
      | apentry  | {aktenplaneintragcooid}       |
      | accdef   | Zugriffsdefinition ist falsch |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 7 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: \"Zugriffsdefinition\": \"Zugriffsdefinition ist falsch\" enthält einen ungültigen Wert."

  Szenario: REST EAI - Akten - Akten anlegen - Erfolglos - Anlegen einer Akte und mitschicken eines fehlerhaften Inhaltes beim Parameter Zugriffsdefinition Vorgänge
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut        | Wert                                       |
      | apentry         | {aktenplaneintragcooid}                    |
      | procedureaccdef | Zugriffsdefinition für Vorgänge ist falsch |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 7 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: \"Zugriffsdefinition\": \"Zugriffsdefinition für Vorgänge ist falsch\" enthält einen ungültigen Wert."

  Szenario: REST EAI - Akten - Akten anlegen - Erfolglos - Anlegen einer Akte und mitschicken einer fehlerhafte COO-Adresse des Aktenplans (Adresse eines Vorgangs)
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut | Wert                    |
      | apentry  | COO.2150.9151.1.1074274 |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.9151.1.1074274\" ist ungültig"

  Szenario: REST EAI - Akten - Akten anlegen - Erfolglos - Anlegen einer Akte mit nicht existierender Akten COO-Adresse
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut | Wert                    |
      | apentry  | COO.2150.9151.1.1111000 |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.9151.1.1111000\" ist ungültig"

  Szenario: REST EAI - Akten - Akten anlegen - Erfolglos - Anlegen einer Akte mit ungültiger COO-Adresse (kein Aufbau wie bei COO-Adressen)
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut | Wert     |
      | apentry  | Testtest |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"Testtest\""

  Szenario: REST EAI - Akten - Akten anlegen - Erfolglos - Anlegen einer Akte mit nicht existierenden Benutzer aus DMS
    Angenommen der Nutzer "ex.nichtexistierenderBenutzer" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut | Wert                    |
      | apentry  | {aktenplaneintragcooid} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Invalid login: There is no user with this login or login corresponds to the technical user"

  Szenario: REST EAI - Akten - Akten anlegen - Erfolglos - Anlegen einer Akte mit nicht existierenden Rolle aus DMS
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "ExistiertNicht" gesetzt wird
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.anlegen" die Daten anlegt
      | Attribut | Wert                    |
      | apentry  | {aktenplaneintragcooid} |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 22 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Rolle (ExistiertNicht|{organisationseinheit}) nicht identifizierbar"