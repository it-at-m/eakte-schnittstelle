#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2023

@SpeicherDaten(dmsAktionLeseVorgang,ReadProcedureGI)
@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1073609)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)

@resteai
Funktionalität: REST EAI - Vorgänge - Vorgang ändern
  Der Inhalt eines Vorgangs kann über den Call /procedures/{procedureaddress} geändert werden

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: REST EAI - Vorgänge - Vorgang ändern -  Erfolgreich - Ändern eines Vorgangs von mehreren Parametern
    # Voraussetzung herstellen: Akte und Vorgang anlegen bzw. prüfen ob sie vorhanden sind
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" die Daten ändert
      | Attribut        | Wert             |
      | filesubj        | <Betreff>        |
      | objterms        | <Schlagworte>    |
      | fileruntimefrom | <Laufzeitbeginn> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseVorgang}" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert             |
      | status          | 0                |
      | filesubj        | <Betreff>        |
      | objterms        | <Schlagworte>    |
      | fileruntimefrom | <Laufzeitbeginn> |

    Beispiele:
      | Betreff            | Schlagworte | Laufzeitbeginn            |
      | Geänderter Betreff | Futtertest  | 2024-02-19T00:00:00+01:00 |

  Szenariogrundriss: REST EAI - Vorgänge - Vorgang ändern -  Erfolgreich - Ändern vom Betreff in einem Vorgang
    # Voraussetzung herstellen: Akte und Vorgang anlegen bzw. prüfen ob sie vorhanden sind
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" die Daten ändert
      | Attribut | Wert      |
      | filesubj | <Betreff> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseVorgang}" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut | Wert      |
      | status   | 0         |
      | filesubj | <Betreff> |

    Beispiele:
      | Betreff                                  |
      | Testfall 2: erneutes Ändern des Betreffs |

  Szenariogrundriss: REST EAI - Vorgänge - Vorgang ändern -  Erfolgreich - Ändern von allen Parametern in einem Vorgang
    # Voraussetzung herstellen: Akte und Vorgang anlegen bzw. prüfen ob sie vorhanden sind
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" die Daten ändert
      | Attribut                     | Wert                               |
      | shortname                    | <Name>                             |
      | filesubj                     | <Betreff>                          |
      | objterms                     | <Schlagworte>                      |
      | accdef                       | <Zugriffsdefinition>               |
      | fileruntimefrom              | <Laufzeitbeginn>                   |
      | fileruntimetill              | <Laufzeitende>                     |
      | procremark                   | <Bemerkung Prozessverantwortliche> |
      | filetype                     | <Vorgangsart>                      |
      | filearchivetimeOffltdeadline | <Archivierung>                     |
      | filelifetimeOffltdeadline    | <Dateilebenszeit>                  |
      | offltdispstate               | <Aussonderungsart>                 |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseVorgang}" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                               |
      | status          | 0                                  |
      | shortname       | <Name>                             |
      | filesubj        | <Betreff>                          |
      | objterms        | <Schlagworte>                      |
      | fileruntimefrom | <Laufzeitbeginn>                   |
      | fileruntimetill | <Laufzeitende>                     |
      | accdef          | <Zugriffsdefinition>               |
      | procremark      | <Bemerkung Prozessverantwortliche> |
      | filetype        | <Vorgangsart>                      |

    Beispiele:
      | Name                                                                        | Betreff            | Schlagworte  | Zugriffsdefinition                                               | Laufzeitbeginn            | Laufzeitende              | Bemerkung Prozessverantwortliche | Vorgangsart | Archivierung | Dateilebenszeit | Aussonderungsart |
      | Testautomatisierung - REST EAI - Ändern eines Vorgangs - Vorgang_bearbeitet | Geänderter Betreff | Schlag;Worte | Zugriffsdefinition für Schriftgutobjekte (allgemein bearbeitbar) | 2023-02-20T00:00:00+01:00 | 2025-12-31T00:00:00+01:00 | Warte auf Rückmeldung            | Hybrid      | 5 Jahre      | 5 Jahre         | DISPSTATE_DM_B   |

  Szenario: REST EAI - Vorgänge - Vorgang ändern -  Erfolgreich - Ändern von keinen Parameter in einem Vorgang
    # Voraussetzung herstellen: Akte und Vorgang anlegen bzw. prüfen ob sie vorhanden sind
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseVorgang}" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

  Szenariogrundriss: REST EAI - Vorgänge - Vorgang ändern -  Erfolgreich - Ändern eines Vorgangs mit unterschiedlichen Rollen
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs mit unterschiedlichen Rollen - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "x-organisationseinheit" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "x-rolle" auf den Wert "<Rolle>" gesetzt wird
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" die Daten ändert
      | Attribut | Wert                                    |
      | filesubj | Betreff wird mit Rolle <Rolle> geändert |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseVorgang}" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut | Wert                                    |
      | status   | 0                                       |
      | filesubj | Betreff wird mit Rolle <Rolle> geändert |

    Beispiele:
      | Rolle            |
      | DocumentManager  |
      | OfficialInCharge |
      | Head             |

  Szenariogrundriss: REST EAI - Vorgänge - Vorgang ändern -  Erfolgreich - Ändern der Zugriffsdefinition eines Vorgangs
     # Voraussetzung herstellen: Akte und Vorgang anlegen bzw. prüfen ob sie vorhanden sind
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Andere Zugriffsdefinition" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" die Daten ändert
      | Attribut | Wert                 |
      | accdef   | <Zugriffsdefinition> |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    # Daten im DMS überprüfen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionLeseVorgang}" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut | Wert                 |
      | status   | 0                    |
      | accdef   | <Zugriffsdefinition> |

    Beispiele:
      | Zugriffsdefinition                                          |
      | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) |

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  # ToDo: Vorgang der z.A. gesetzt ist, darf nicht mehr geändert werden
  ## Vorgang anlegen
  ## z.A. setzen
  ## Call aufrufen

  Szenario: REST EAI - Vorgänge - Vorgang ändern - Erfolglos - Ändern eines Vorgangs unter Verschluss
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Vorgang unter Verschluss" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "COO.2150.9151.1.1055994" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateProcedureGI" abruft
      | Attribut  | Wert                                    |
      | userlogin | test.regression                             |
      | objaddress | {vorgangcooid}                         |
      | accdef    | Zugriffsdefinition für Verschlusssachen |
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ihre Rechte für Objekt \"{vorgangcooid}\" (Eigentümer/in \"Sündram, Anne\", Zugriffsrecht \"Eigenschaften lesen\") reichen nicht aus"

  Szenario: REST EAI - Vorgänge - Vorgang ändern - Erfolglos - Ändern eines Vorgangs und mitschicken von fehlerhaften Parametern
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" die Daten ändert
      | Attribut | Wert     |
      | test1    | 123      |
      | test2    | 4567     |
      | test3    | testtest |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 500 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 2 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "INTERN" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Unrecognized field \"test1\""

  Szenario: REST EAI - Vorgänge - Vorgang ändern - Erfolglos - Ändern eines Vorgangs und mitschicken eines fehlerhaften Inhaltes bei Zugriffsdefinition Vorgänge
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" die Daten ändert
      | Attribut | Wert                          |
      | accdef   | Zugriffsdefinition ist falsch |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 7 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: \"Zugriffsdefinition\": \"Zugriffsdefinition ist falsch\" enthält einen ungültigen Wert."

  Szenario: REST EAI - Vorgänge - Vorgang ändern - Erfolglos - Ändern eines Vorgangs mit einer fehlerhaften COO-Adresse des Vorgangs (Adresse einer Akte)
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{aktencooid}" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"{aktencooid}\" ist ungültig"

  Szenario: REST EAI - Vorgänge - Vorgang ändern - Erfolglos - Ändern eines Vorgangs mit nicht existierendes Vorgangs COO-Adresse
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "COO.1000.1111.1.1111000" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 3 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: Objektadresse \"COO.1000.1111.1.1111000\""

  Szenario: REST EAI - Vorgänge - Vorgang ändern - Erfolglos - Ändern eines Vorgangs mit ungültige COO-Adresse (kein Aufbau wie bei COO-Adressen)
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "Testtest" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"Testtest\""

  Szenario: REST EAI - Vorgänge - Vorgang ändern - Erfolglos - Ändern eines Vorgangs mit nicht existierenden Benutzer im DMS
    Angenommen der Nutzer "ex.nichtexistierenderBenutzer" im DMS führt die Aktionen aus
    Und ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers"

  Szenario: REST EAI - Vorgänge - Vorgang ändern - Erfolglos - Ändern eines Vorgangs mit nicht existierenden Rolle im DMS
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "ExistiertNicht" gesetzt wird
    Und ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Ändern eines Vorgangs - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" die Daten ändert
      |  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 22 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Rolle (ExistiertNicht|{organisationseinheit}) nicht identifizierbar"