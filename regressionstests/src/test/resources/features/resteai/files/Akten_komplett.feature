#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

@SpeicherDaten(dmsAktionLeseAkte,ReadFileGI)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)
@SpeicherDatenSpeicherDaten(aktenplaneintragcooid,COO.2150.9151.1.1073609)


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
      | Testakte aus Testautomatisierung | Diese Akte wurde über einen Cucumbertest erzeugt | Schlag;Worte | Zugriffsdefinition für Schriftgutobjekte (allgemein bearbeitbar) | 2023-10-12T00:00:00+02:00 | 2025-12-31T00:00:00+01:00 | Zugriffsdefinition für Schriftgutobjekte (allgemein bearbeitbar) |
