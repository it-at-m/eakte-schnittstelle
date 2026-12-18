#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2026


  @template
Funktionalität: REST EAI - Test Template
  Dummy Test zum kopieren und abändern

  Szenariogrundriss: REST EAI - Test Template - Erfolgreicher Test

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    #Preconditions via SOAP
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
    Und der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktencooid" abspeichert
    #COOID aus Response wird unter "aktencooid" abgespeichert für weitere Schritte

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


