#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1269168)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)

@resteai
Funktionalität: REST EAI - Akten - Akten lesen
  Hier wird eine Akte mit übergebener Coo-Adresse aus dem System gelesen und zurückgegeben.

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: REST EAI - Akten - Akte lesen - Erfolgreich - Akte mit mehreren zugewiesenen Vorgängen lesen
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Sachakte anlegen (neue Akte anlegen um sicherzustellen, dass keine weiteren Vorgänge in dieser Akte existieren)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut        | Wert                   |
      | userlogin       | test.regression               |
      | shortname       | <Name>                 |
      | filesubj        | <Betreff>              |
      | objterms        | <Schlagworte>          |
      | fileruntimefrom | <Laufzeitbeginn>       |
      | fileruntimetill | <Laufzeitende>         |
      | accdef          | <Zugriffsdefinition>   |
      | fileouobj       | {organisationseinheit} |
      | apentry         | {aktenplaneintrag}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktencooid" abspeichert
    # Vorgänge anlegen
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Akte lesen - Vorgang 1" unter der Sachakte mit der Coo-Adresse "{aktencooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid1" abgespeichert
    Und ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Akte lesen - Vorgang 2" unter der Sachakte mit der Coo-Adresse "{aktencooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid2" abgespeichert
    Und ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Akte lesen - Vorgang 3" unter der Sachakte mit der Coo-Adresse "{aktencooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid3" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.akte" mit der COO-Adresse "{aktencooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                           |
      | shortname       | <Name>                         |
      | filesubj        | <Betreff>                      |
      | objterms        | <Schlagworte>                  |
      | fileruntimefrom | <Laufzeitbeginn>               |
      | fileruntimetill | <Laufzeitende>                 |
      | accdef          | <Zugriffsdefinition>           |
      | fileouobj       | {organisationseinheit}         |
      | procedureaccdef | <Zugriffsdefinition-Vorgaenge> |
      | apentry         | {aktenplaneintrag}             |
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    Und bei der Antwort der REST-Anfrage enthält das Attribut "giobjecttype" eine Liste mit den Elementen
      | id              |
      | {vorgangcooid1} |
      | {vorgangcooid2} |
      | {vorgangcooid3} |

    Beispiele:
      | Name                                                               | Betreff     | Schlagworte  | Zugriffsdefinition                                          | Laufzeitbeginn            | Laufzeitende              | Zugriffsdefinition-Vorgaenge |
      | Testautomatisierung - REST EAI - Akte lesen - Akte - {zufallsuuid} | Testbetreff | Schlag;Worte | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | 2023-10-12T00:00:00+02:00 | 2025-12-31T00:00:00+01:00 | null                         |


  Szenariogrundriss: REST EAI - Akten - Akte lesen - Erfolgreich - Akte lesen ohne zugewiesenen Vorgängen (leere Liste von Vorgängen)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    # Sachakte wird angelegt um sicherzustellen, dass es keine Vorgänge innerhalb der Akte gibt
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und eine Sachakte mit dem Titel "<Name>" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.akte" mit der COO-Adresse "{aktencooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "shortname" der Inhalt "<Name>" zurückgegeben
    Und bei der Antwort der REST-Anfrage enthält das Attribut "giobjecttype" eine leere Liste

    Beispiele:
      | Name                                                               |
      | Testautomatisierung - REST EAI - Akte lesen - Akte - {zufallsuuid} |

  Szenariogrundriss: REST EAI - Akten - Akte lesen - Erfolgreich - Akte mit wenig gesetzten Daten lesen
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut  | Wert                   |
      | userlogin | test.regression            |
      | fileouobj | {organisationseinheit} |
      | apentry   | {aktenplaneintrag}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktencooid" abspeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.akte" mit der COO-Adresse "{aktencooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                           |
      | shortname       | <Name>                         |
      | filesubj        | <Betreff>                      |
      | objterms        | <Schlagworte>                  |
      | fileruntimefrom | <Laufzeitbeginn>               |
      | fileruntimetill | <Laufzeitende>                 |
      | accdef          | <Zugriffsdefinition>           |
      | fileouobj       | {organisationseinheit}         |
      | procedureaccdef | <Zugriffsdefinition-Vorgaenge> |
      | apentry         | {aktenplaneintrag}             |
    Und bei der Antwort der REST-Anfrage enthält das Attribut "giobjecttype" eine leere Liste

    Beispiele:
      | Name | Betreff | Schlagworte | Zugriffsdefinition                                          | Laufzeitbeginn | Laufzeitende | Zugriffsdefinition-Vorgaenge |
      | null | null    | null        | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | null           | null         | null                         |

  # Abfrage mit unterschiedlichen Rollen
  Szenariogrundriss: REST EAI - Akten - Akte lesen - Erfolgreich - Akte lesen mit unterschiedlichen Rollen
    # Voraussetzung herstellen
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    # Eigentlicher Test
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "<Rolle>" gesetzt wird
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.akte" mit der COO-Adresse "{aktencooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "shortname" der Inhalt "Testautomatisierung - REST EAI - Akte lesen - Akte" zurückgegeben

    Beispiele:
      | Rolle            |
      | OfficialInCharge |
      | Official         |
      | Head             |
      | DocumentManager  |

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenario: REST EAI - Akten - Akte lesen - Erfolglos - Lesen einer Akte als Fachadmins nicht erlaubt
     # Voraussetzung herstellen
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    # Eigentlicher Test
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "COO.2150.9150.1.3429" gesetzt wird
    Und der Header "jobposition" auf den Wert "OpAdmin" gesetzt wird
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.akte" mit der COO-Adresse "aktencooid" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 27 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Stelle \"Fachadministration\" darf nicht verwendet werden"

  Szenario: REST EAI - Akten - Akte lesen - Fehlerhaft - Akte lesen mit nicht existierender Akten COO-Adresse
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.akte" mit der COO-Adresse "COO.1111.1111.1.1000000" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 3 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: Objektadresse \"COO.1111.1111.1.1000000\""

  Szenario: REST EAI - Akten - Akte lesen - Fehlerhaft - Akte lesen mit fehlerhaften COO-Adresse (Adresse eines Vorgangs)
    # Voraussetzung herstellen
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Akte lesen - Vorgang 1" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Eigentlicher Test
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.akte" mit der COO-Adresse "{vorgangcooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"{vorgangcooid}\" ist ungültig"

  Szenario: REST EAI - Akten - Akte lesen - Fehlerhaft - Akte lesen mit ungültigen COO-Adresse (kein Aufbau wie bei COO-Adressen)
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.akte" mit der COO-Adresse "Testtest" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"Testtest\""

  Szenario: REST EAI - Akten - Akte lesen - Fehlerhaft - Akte lesen als nicht existierender Benutzer im DMS
     # Voraussetzung herstellen
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    # Eigentlicher Test
    Angenommen der Nutzer "ex.nichtexistierenderBenutzer" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.akte" mit der COO-Adresse "{aktencooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Invalid login: There is no user with this login or login corresponds to the technical user"

  Szenario: REST EAI - Akten - Akte lesen - Fehlerhaft - Akte lesen mit nicht existierender Rolle im DMS
     # Voraussetzung herstellen
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Akte lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    # Eigentlicher Test
    Angenommen der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "ExistiertNicht" gesetzt wird
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.akte" mit der COO-Adresse "{aktencooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 22 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Rolle (ExistiertNicht|{organisationseinheit}) nicht identifizierbar"