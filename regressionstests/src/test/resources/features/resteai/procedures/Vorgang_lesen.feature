#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1073609)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)

@resteai
Funktionalität: REST EAI - Vorgänge - Vorgang lesen
  Hier wird das Lesen eines Vorgangs getestet

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------
  Szenariogrundriss: REST EAI - Vorgänge - Vorgang lesen - Erfolgreich - Vorgang mit allen Parametern und mehreren Dokumenten lesen
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte heraussuchen
    Und eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    # Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                               |
      | userlogin       | test.regression                           |
      | referrednumber  | {aktencooid}                       |
      | shortname       | <Name>                             |
      | filesubj        | <Betreff>                          |
      | objterms        | <Schlagworte>                      |
      | fileruntimefrom | <Laufzeitbeginn>                   |
      | fileruntimetill | <Laufzeitende>                     |
      | accdef          | <Zugriffsdefinition>               |
      | procremark      | <Bemerkung Prozessverantwortliche> |
      | filetype        | <Vorgangsart>                      |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    # Ausgangsdokumente anlegen
    Und ein Dokument vom Typ "Ausgang" mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Dokument 1" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "dokument1cooid" abgespeichert
    Und ein Dokument vom Typ "Eingang" mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Dokument 2" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "dokument2cooid" abgespeichert
    Und ein Dokument vom Typ "Intern" mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Dokument 3" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "dokument3cooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                               |
      | shortname       | <Name>                             |
      | filesubj        | <Betreff>                          |
      | objterms        | <Schlagworte>                      |
      | fileruntimefrom | <Laufzeitbeginn>                   |
      | fileruntimetill | <Laufzeitende>                     |
      | accdef          | <Zugriffsdefinition>               |
      | procremark      | <Bemerkung Prozessverantwortliche> |
      | filetype        | <Vorgangsart>                      |
      | referrednumber  | {aktencooid}                       |
      | objdocstate     | <Status>                           |
      | bostate         | <Bearbeitungsstatus>               |
      | objowngroup     | <Organisationseinheit>             |
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<Name>"
    Und bei der Antwort der REST-Anfrage enthält das Attribut "objecttype" eine Liste mit den Elementen
      | id               |
      | {dokument1cooid} |
      | {dokument2cooid} |
      | {dokument3cooid} |

    Beispiele:
      | Name                                                                     | Betreff                     | Schlagworte | Laufzeitbeginn            | Laufzeitende              | Zugriffsdefinition                                          | Bemerkung Prozessverantwortliche | Vorgangsart  | Status         | Bearbeitungsstatus | Organisationseinheit |
      | Testautomatisierung - REST EAI - Vorgang lesen - Vorgang - {zufallsuuid} | Testvorgang vom Testprojekt | Futtertest  | 2023-01-01T00:00:00+01:00 | 2024-12-31T00:00:00+01:00 | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Warte auf Rückmeldung            | Elektronisch | In Bearbeitung | Erstellt           | ITM-KM53 (DMS)       |


  Szenariogrundriss: REST EAI - Vorgänge - Vorgang lesen - Erfolgreich - Vorgang ohne Dokumente lesen (leere Liste von Dokumenten)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Vorgang mit dem Titel "<Name>" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "shortname" der Inhalt "<Name>" zurückgegeben
    Und bei der Antwort der REST-Anfrage enthält das Attribut "objecttype" eine leere Liste

    Beispiele:
      | Name                                                                     |
      | Testautomatisierung - REST EAI - Vorgang lesen - Vorgang - {zufallsuuid} |

  Szenariogrundriss: REST EAI - Vorgänge - Vorgang lesen - Erfolgreich - Vorgang mit wenigen Daten lesen (leerer Vorgang wurde angelegt)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte heraussuchen
    Und eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    # Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert         |
      | userlogin      | test.regression  |
      | referrednumber | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                               |
      | shortname       | <Name>                             |
      | objterms        | <Schlagworte>                      |
      | fileruntimefrom | <Laufzeitbeginn>                   |
      | fileruntimetill | <Laufzeitende>                     |
      | accdef          | <Zugriffsdefinition>               |
      | procremark      | <Bemerkung Prozessverantwortliche> |
      | filetype        | <Vorgangsart>                      |
      | referrednumber  | {aktencooid}                       |
      | objdocstate     | <Status>                           |
      | bostate         | <Bearbeitungsstatus>               |
      | objowngroup     | <Organisationseinheit>             |
    Und bei der Antwort der REST-Anfrage enthält das Attribut "objecttype" eine leere Liste

    Beispiele:
      | Name                                                  | Schlagworte | Laufzeitbeginn | Laufzeitende | Zugriffsdefinition                                          | Bemerkung Prozessverantwortliche | Vorgangsart  | Status         | Bearbeitungsstatus | Organisationseinheit |
      | Testautomatisierung - REST EAI - Vorgang lesen - Akte | null        | null           | null         | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | null                             | Elektronisch | In Bearbeitung | Erstellt           | ITM-KM53 (DMS)       |

  # Abfrage mit unterschiedlichen Rollen
  Szenariogrundriss: REST EAI - Vorgänge - Vorgang lesen - Erfolgreich - Vorgang lesen mit unterschiedlichen Rollen
    # Voraussetzung herstellen
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Eigentlicher Test
    Und der Nutzer "m.muensterkoetter" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "<Rolle>" gesetzt wird
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "shortname" der Inhalt "Testautomatisierung - REST EAI - Vorgang lesen - Vorgang" zurückgegeben

    Beispiele:
      | Rolle            |
      | OfficialInCharge |
      | Official         |
      | Head             |
      | DocumentManager  |

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenario: REST EAI - Vorgänge - Vorgang lesen - Erfolglos - Lesen eines Vorgangs als Fachadmins nicht erlaubt
    # Voraussetzung herstellen
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Eigentlicher Test
    Angenommen der Nutzer "m.muensterkoetter" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "COO.2150.9150.1.3429" gesetzt wird
    Und der Header "jobposition" auf den Wert "OpAdmin" gesetzt wird
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 27 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Stelle \"Fachadministration\" darf nicht verwendet werden"

  Szenario: REST EAI - Vorgänge - Vorgang lesen - Erfolglos - Vorgang lesen mit nicht existierender Vorgangs COO-Adresse
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.vorgaenge" mit der COO-Adresse "COO.1111.1111.1.2222000" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 3 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: Objektadresse \"COO.1111.1111.1.2222000\""

  Szenario: REST EAI - Vorgänge - Vorgang lesen - Erfolglos - Vorgang lesen mit fehlerhaften COO-Adresse (Adresse einer Sachakte)
    # Voraussetzung herstellen
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    # Eigentlicher Test
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.vorgaenge" mit der COO-Adresse "{aktencooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"{aktencooid}\" ist ungültig"

  Szenario: REST EAI - Vorgänge - Vorgang lesen - Erfolglos - Vorgang lesen mit ungültige COO-Adresse (kein Aufbau wie bei COO-Adressen)
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.vorgaenge" mit der COO-Adresse "Testtest" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"Testtest\""

  Szenario: REST EAI - Vorgänge - Vorgang lesen - Erfolglos - Vorgang lesen mit fehlerhaften Benutzer im DMS
    # Voraussetzung herstellen
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Eigentlicher Test
    Und der Nutzer "ex.nichtexistierenderBenutzer" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers"

  # Abfrage mit unterschiedlichen Rollen
  Szenario: REST EAI - Vorgänge - Vorgang lesen - Erfolglos - Vorgang lesen mit nicht existierender Rolle
    # Voraussetzung herstellen
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Vorgang lesen - Akte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Eigentlicher Test
    Und der Nutzer "test.regression" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "ExistiertNicht" gesetzt wird
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.vorgaenge" mit der COO-Adresse "{vorgangcooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 22 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Rolle (ExistiertNicht|{organisationseinheit}) nicht identifizierbar"