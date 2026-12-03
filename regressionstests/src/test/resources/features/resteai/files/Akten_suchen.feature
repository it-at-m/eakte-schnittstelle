#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Schnittstellenfunktion: SearchFileGI

# Link zum agilen Fachkonzept: ??

# Fehler tritt auf, wenn es in dem Aktenplan eine Akte gibt, die unter Verschluss ist (auch wenn der Titel nicht die gesuchte Akte ist)
# Aktuelle Rückmeldung: ist kein Bugticket wert, da so ein Szenario nicht auftritt

@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1159723)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)


  @resteai
  Funktionalität: REST EAI - Akten - Akten suchen

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: REST EAI - Akten - Akten suchen - Erfolgreich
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
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Akte suchen - Vorgang 1" unter der Sachakte mit der Coo-Adresse "{aktencooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid1" abgespeichert
    Und ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Akte suchen - Vorgang 2" unter der Sachakte mit der Coo-Adresse "{aktencooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid2" abgespeichert
    Und ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Akte suchen - Vorgang 3" unter der Sachakte mit der Coo-Adresse "{aktencooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid3" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.akte.suchen" die Daten anlegt
      | Attribut        | Wert                          |
      | apentry         | {aktenplaneintragcooid}       |
      | filereference   | <Aktenreferenz>               |
      | objmlname       | <Zugriffsdefinition>          |
      | filesubj        | <Betreff>                     |
    Und bei der Antwort der REST-Anfrage enthält das Attribut "giobjecttype" eine Liste mit den Elementen
      | id              |
      | {vorgangcooid1} |
      | {vorgangcooid2} |
      | {vorgangcooid3} |

    Beispiele:
      | Name                                                                | Betreff     | Schlagworte  | Zugriffsdefinition                                          | Laufzeitbeginn            | Laufzeitende              |
      | Testautomatisierung - REST EAI - Akte suchen - Akte - {zufallsuuid} | Testbetreff | Schlag;Worte | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | 2023-10-12T00:00:00+02:00 | 2025-12-31T00:00:00+01:00 |


    Szenario: REST EAI - Akten - Akten suchen - Erfolglos
