#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

@SpeicherDaten(dmsAktionLeseAkte,ReadFileGI)
#@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)
#@SpeicherDaten(organisationseinheit,COO.2150.9150.1.3359)
@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1073609)
#@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1229096)

@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)
#@SpeicherDaten(aktenplaneintrag,COO.2150.8801.2.1122030)

@resteai @testt
Funktionalität: REST EAI - Akten - Akten ändern

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: REST EAI - Akten - Akten ändern - Erfolgreich - Ändern eines Parameters in der Akte (Schlagworte)
    # Voraussetzung herstellen -> Akte anlegen
    Angenommen eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Eigentlicher Test
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "{aktecooid}" die Daten ändert
      | Attribut | Wert          |
      | objterms | <Schlagworte> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Titel Akte>"
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseAkte}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression     |
      | objaddress | {aktecooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "objterms" der Inhalt "<Schlagworte>" zurückgegeben

    Beispiele:
      | Titel Akte                                   | Schlagworte  |
      | Testautomatisierung - REST EAI - Akte ändern | Schlag;Worte |

  Szenariogrundriss: REST EAI - Akten - Akten ändern - Erfolgreich - Ändern mehrerer Parameter in der Akte (Betreff, Schlagworte, Laufzeitbeginn)
    # Voraussetzung herstellen -> Akte anlegen
    Angenommen eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Eigentlicher Test
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "{aktecooid}" die Daten ändert
      | Attribut        | Wert             |
      | filesubj        | <Betreff>        |
      | objterms        | <Schlagworte>    |
      | fileruntimefrom | <Laufzeitbeginn> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Titel Akte>"
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseAkte}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {aktecooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert             |
      | status          | 0                |
      | filesubj        | <Betreff>        |
      | objterms        | <Schlagworte>    |
      | fileruntimefrom | <Laufzeitbeginn> |

    Beispiele:
      | Titel Akte                                   | Betreff            | Schlagworte | Laufzeitbeginn            |
      | Testautomatisierung - REST EAI - Akte ändern | Geänderter Betreff | Futtertest  | 2023-10-12T00:00:00+02:00 |

  Szenariogrundriss: REST EAI - Akten - Akten ändern - Erfolgreich - Ändern von allen Parameter in der Akte
    # Voraussetzung herstellen -> Akte anlegen
    Angenommen eine Sachakte mit dem Titel "Testautomation - REST EAI - Akte ändern - Alle Parameter ändern" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Eigentlicher Test
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "{aktecooid}" die Daten ändert
      | Attribut                     | Wert                          |
      | shortname                    | <Name>                        |
      | filesubj                     | <Betreff>                     |
      | objterms                     | <Schlagworte>                 |
      | fileruntimefrom              | <Laufzeitbeginn>              |
      | fileruntimetill              | <Laufzeitende>                |
      | filearchivetimeOffltdeadline | <Archivierung>                |
      | filelifetimeOffltdeadline    | <Dateilebenszeit>             |
      | offltdispstate               | <Aussonderungsart>            |
      | procedureaccdef              | <Zugriffsdefinition Vorgänge> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseAkte}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {aktecooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                          |
      | status          | 0                             |
      | shortname       | <Name>                        |
      | filesubj        | <Betreff>                     |
      | objterms        | <Schlagworte>                 |
      | fileruntimefrom | <Laufzeitbeginn>              |
      | fileruntimetill | <Laufzeitende>                |
      | procedureaccdef | <Zugriffsdefinition Vorgänge> |
    # Andere Parameter können nicht beim Abrufen der Akte ausgelesen werden (es gibt auch keinen anderen Call dafür ... schade)

    Beispiele:
      | Name                                                                         | Betreff            | Schlagworte  | Laufzeitbeginn            | Laufzeitende              | Archivierung | Dateilebenszeit | Aussonderungsart   | Zugriffsdefinition Vorgänge                                      |
      | Testautomation - REST EAI - Akte ändern - Alle Parameter ändern - Bearbeitet | Geänderter Betreff | Schlag;Worte | 2023-10-12T00:00:00+02:00 | 2025-12-31T00:00:00+01:00 | 5 Jahre      | 5 Jahre         | DISPSTATE_TRANSFER | Zugriffsdefinition für Schriftgutobjekte (allgemein bearbeitbar) |

  Szenariogrundriss: REST EAI - Akten - Akten ändern - Erfolgreich - Ändern der Zugriffsdefinition der Vorgänge in einer Akte
    # Voraussetzung herstellen -> Akte anlegen
    Angenommen eine Sachakte mit dem Titel "<Titel Akte>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Eigentlicher Test
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "{aktecooid}" die Daten ändert
      | Attribut        | Wert                          |
      | procedureaccdef | <Zugriffsdefinition Vorgänge> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Titel Akte>"
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseAkte}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {aktecooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                          |
      | status          | 0                             |
      | procedureaccdef | <Zugriffsdefinition Vorgänge> |

    Beispiele:
      | Titel Akte                                   | Zugriffsdefinition Vorgänge                              |
      | Testautomatisierung - REST EAI - Akte ändern | Zugriffsdefinition für Schriftgutobjekte des Eigentümers |

  Szenario: REST EAI - Akten - Akten ändern - Erfolgreich - Kein Feld beim Ändern einer Akte ändern
    # Voraussetzung herstellen -> Akte anlegen
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte ändern" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Eigentlicher Test
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "{aktecooid}" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseAkte}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {aktecooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

  Szenariogrundriss: REST EAI - Akten - Akten ändern - Erfolgreich - Ändern einer Akte mit mehreren Rollen
     # Voraussetzung herstellen -> Akte anlegen
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte ändern - als eine spezielle Rolle" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    # Eigentlicher Test
    Und der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "<Rolle>" gesetzt wird
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "{aktecooid}" die Daten ändert
      | Attribut  | Wert                                                       |
      | shortname | Testautomatisierung - REST EAI - Akte ändern - als <Rolle> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "Testautomatisierung - REST EAI - Akte ändern - als <Rolle>"
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseAkte}" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {aktecooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert                                                       |
      | status    | 0                                                          |
      | shortname | Testautomatisierung - REST EAI - Akte ändern - als <Rolle> |

    Beispiele:
      | Rolle            |
      | Official         |
      | DocumentManager  |
      | OfficialInCharge |

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  #Deprecated
  #Szenario: REST EAI - Akten - Akten ändern - Erfolglos - Ändern einer Akte als Fachadmins nicht erlaubt
  #  Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte ändern" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
  #  Und der Nutzer "test.regression" im DMS führt die Aktionen aus
  #   Und der Header "joboe" auf den Wert "COO.2150.9150.1.3429" gesetzt wird
  #  Und der Header "joboe" auf den Wert "COO.2150.9150.1.13330" gesetzt wird
  #  Und der Header "jobposition" auf den Wert "OpAdmin" gesetzt wird
  #  Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "{aktecooid}" die Daten ändert
  #    | Attribut  | Wert                  |
  #    | shortname | Aktentitel bearbeitet |
  #  Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
  #  Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 27 zurückgegeben
  #  Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
  #  Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Stelle \"Fachadministration\" darf nicht verwendet werden"

  Szenario: REST EAI - Akten - Akten ändern - Erfolglos - Ändern einer Akte unter Verschluss
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "COO.2150.9151.1.1074481" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ihre Rechte für Objekt \"COO.2150.9151.1.1074481\" (Eigentümer/in \"Pelzl, Titus\", Zugriffsrecht \"Eigenschaften lesen\") reichen nicht aus"

  Szenario: REST EAI - Akten - Akten ändern - Erfolglos - Ändern einer Akte und mitschicken von fehlerhaften Parametern
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte ändern" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "{aktecooid}" die Daten ändert
      | Attribut | Wert     |
      | test1    | 123      |
      | test2    | 4567     |
      | test3    | testtest |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 500 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "INTERN" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Unrecognized field \"test1\""

  Szenario: REST EAI - Akten - Akten ändern - Erfolglos - Ändern einer Akte und mitschicken eines fehlerhaften Inhaltes bei Zugriffsdefinition Vorgänge
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte ändern" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "{aktecooid}" die Daten ändert
      | Attribut        | Wert                          |
      | procedureaccdef | Zugriffsdefinition ist falsch |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 7 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: \"Zugriffsdefinition\": \"Zugriffsdefinition ist falsch\" enthält einen ungültigen Wert."

  Szenario: REST EAI - Akten - Akten ändern - Erfolglos - Ändern einer Akte mit einer fehlerhaften COO-Adresse der Akte (Adresse eines Vorgangs)
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "COO.2150.9151.1.1075075" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.9151.1.1075075\" ist ungültig"

  Szenario: REST EAI - Akten - Akten ändern - Erfolglos - Ändern einer Akte mit nicht existierender Akten COO-Adresse
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "COO.0000.1111.1.1111000" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"COO.0000.1111.1.1111000\""

  Szenario: REST EAI - Akten - Akten ändern - Erfolglos - Ändern einer Akte mit ungültige COO-Adresse (kein Aufbau wie bei COO-Adressen)
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "Testtest" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"Testtest\""

  Szenario: REST EAI - Akten - Akten ändern - Erfolglos - Ändern einer Akte mit nicht existierenden Benutzer im DMS
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte ändern" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    Und der Nutzer "ex.nichtexistierenderBenutzer" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "{aktecooid}" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Invalid login: There is no user with this login or login corresponds to the technical user"

  Szenario: REST EAI - Akten - Akten ändern - Erfolglos - Ändern einer Akte mit nicht existierenden Rolle im DMS
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte ändern" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktecooid" abgespeichert
    Und der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "ExistiertNicht" gesetzt wird
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.akte" mit der COO-Adresse "{aktecooid}" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 22 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Rolle (ExistiertNicht|{organisationseinheit}) nicht identifizierbar"