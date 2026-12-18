#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2026

@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1077958)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)

  @resteai
Funktionalität: REST EAI - Unterschrift - Unterschrift setzen

  Szenariogrundriss: Positiv - Unterschrift erstellen an Ausgang

    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte heraussuchen
    Und eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Ausgang" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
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
    Und ein Dokument vom Typ "Ausgang" mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Ausgang - Ausgang" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "augsgangscooid" abgespeichert

    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.unterschrift" mit dem Body und mit der COO-Adresse "{augsgangscooid}" abruft
      | Attribut      | Wert                |
      | signaturetype | <UnterschriftCOOID> |
      | remark        | <UnterschriftName>  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 204 zurückgegeben

    Beispiele:
      | UnterschriftName             | UnterschriftCOOID   |
      | Freigabe ablehnen            | COO.1.1001.1.198662 |
      | Fregeben                     | COO.1.1001.1.198663 |
      | Genehmigen                   | COO.1.1001.1.4541 |
      | Genehmigen ablehnen          | COO.1.1001.1.66778 |
      | Gesehen                      | COO.1.1.1.7064 |
      | Kenntnis nehmen              | COO.15.1700.1.64525 |
      | Mitzeichnen                  | COO.1.1001.1.16616 |
      | Mitzeichnung ablehnen        | COO.1.1001.1.16617 |
      | Nicht abschließen            | COO.1.1001.1.470518 |
      | Nicht Weiterleiten           | COO.1.1001.1.198808 |
      | Prüfen                       | COO.1.1001.1.198684 |
      | Prüfung ablehnen             | COO.1.1001.1.198683 |
      | Schlusszeichnen              | COO.1.1001.1.4568 |
      | Schlusszeichnung ablehnen    | COO.1.1001.1.16619 |
      | Stellung nehmen              | COO.15.1700.1.64521 |
      | Versand bestätigen           | COO.1.1001.1.4571 |
      | Verwerfen                    | COO.1.1001.1.198713 |
      | Zur Bearbeitung weiterleiten | COO.1.1001.1.198807 |
      | Zur Genehmigung weiterleiten | COO.1.1001.1.198709 |

    Beispiele:
      | Name                                                                     | Betreff                     | Schlagworte | Laufzeitbeginn            | Laufzeitende              | Zugriffsdefinition                                          | Bemerkung Prozessverantwortliche | Vorgangsart  |
      | Testautomatisierung - REST EAI - Vorgang lesen - Vorgang - {zufallsuuid} | Testvorgang vom Testprojekt | Futtertest  | 2023-01-01T00:00:00+01:00 | 2024-12-31T00:00:00+01:00 | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Warte auf Rückmeldung            | Elektronisch |

  Szenariogrundriss: Positiv - Unterschrift erstellen an Eingang

    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte heraussuchen
    Und eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Eingang" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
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
    # Eingangsdokumente anlegen
    Und ein Dokument vom Typ "Eingang" mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Eingang - Eingang" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "einggangscooid" abgespeichert

    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.unterschrift" mit dem Body und mit der COO-Adresse "{einggangscooid}" abruft
      | Attribut      | Wert                |
      | signaturetype | <UnterschriftCOOID> |
      | remark        | <UnterschriftName>  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 204 zurückgegeben

    Beispiele:
      | UnterschriftName             | UnterschriftCOOID   |
      | Freigabe ablehnen            | COO.1.1001.1.198662 |
      | Fregeben                     | COO.1.1001.1.198663 |
      | Gesehen                      | COO.1.1.1.7064      |
      | Kenntnis nehmen              | COO.15.1700.1.64525 |
      | Nicht abschließen            | COO.1.1001.1.470518 |
      | Nicht Weiterleiten           | COO.1.1001.1.198808 |
      | Prüfen                       | COO.1.1001.1.198684 |
      | Prüfung ablehnen             | COO.1.1001.1.198683 |
      | Verwerfen                    | COO.1.1001.1.198713 |
      | Zur Bearbeitung weiterleiten | COO.1.1001.1.198807 |
      | Zur Genehmigung weiterleiten | COO.1.1001.1.198709 |

    Beispiele:
      | Name                                                                     | Betreff                     | Schlagworte | Laufzeitbeginn            | Laufzeitende              | Zugriffsdefinition                                          | Bemerkung Prozessverantwortliche | Vorgangsart  |
      | Testautomatisierung - REST EAI - Vorgang lesen - Vorgang - {zufallsuuid} | Testvorgang vom Testprojekt | Futtertest  | 2023-01-01T00:00:00+01:00 | 2024-12-31T00:00:00+01:00 | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Warte auf Rückmeldung            | Elektronisch |

  Szenariogrundriss: Positiv - Unterschrift erstellen an Internem Dokument

    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    # Akte heraussuchen
    Und eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Internem Dokument" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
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
    # Eingangsdokumente anlegen
    Und ein Dokument vom Typ "Intern" mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Internem Dokument - Internes Dokument" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "interncooid" abgespeichert

    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.unterschrift" mit dem Body und mit der COO-Adresse "{interncooid}" abruft
      | Attribut      | Wert                |
      | signaturetype | <UnterschriftCOOID> |
      | remark        | <UnterschriftName>  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 204 zurückgegeben

    Beispiele:
      | UnterschriftName             | UnterschriftCOOID   |
      | Freigabe ablehnen            | COO.1.1001.1.198662 |
      | Fregeben                     | COO.1.1001.1.198663 |
      | Genehmigen                   | COO.1.1001.1.4541 |
      | Genehmigen ablehnen          | COO.1.1001.1.66778 |
      | Gesehen                      | COO.1.1.1.7064 |
      | Kenntnis nehmen              | COO.15.1700.1.64525 |
      | Mitzeichnen                  | COO.1.1001.1.16616 |
      | Mitzeichnung ablehnen        | COO.1.1001.1.16617 |
      | Nicht abschließen            | COO.1.1001.1.470518 |
      | Nicht Weiterleiten           | COO.1.1001.1.198808 |
      | Prüfen                       | COO.1.1001.1.198684 |
      | Prüfung ablehnen             | COO.1.1001.1.198683 |
      | Schlusszeichnen              | COO.1.1001.1.4568 |
      | Schlusszeichnung ablehnen    | COO.1.1001.1.16619 |
      | Stellung nehmen              | COO.15.1700.1.64521 |
      | Verwerfen                    | COO.1.1001.1.198713 |
      | Zur Bearbeitung weiterleiten | COO.1.1001.1.198807 |
      | Zur Genehmigung weiterleiten | COO.1.1001.1.198709 |


    Beispiele:
      | Name                                                                     | Betreff                     | Schlagworte | Laufzeitbeginn            | Laufzeitende              | Zugriffsdefinition                                          | Bemerkung Prozessverantwortliche | Vorgangsart  |
      | Testautomatisierung - REST EAI - Vorgang lesen - Vorgang - {zufallsuuid} | Testvorgang vom Testprojekt | Futtertest  | 2023-01-01T00:00:00+01:00 | 2024-12-31T00:00:00+01:00 | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Warte auf Rückmeldung            | Elektronisch |

#  Szenariogrundriss: Positiv - Unterschrift erstellen an Schriftstück
#
#    #----------------------------
#    # Voraussetzung herstellen
#    #----------------------------
#    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Schriftstück - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Schriftstück - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
#    Und ein Dokument vom Typ "<Typ Dokument>" mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - <Typ Dokument>" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "eingangcooid" abgespeichert
#    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
#      | Attribut       | Wert           |
#      | userlogin      | test.regression    |
#      | referrednumber | {eingangcooid} |
#    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
#    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
#    #----------------------------
#    # Eigentlicher Test
#    #----------------------------
#    Wenn der Nutzer über die REST-EAI den Endpunkt "url.unterschrift" mit dem Body und mit der COO-Adresse "{schriftstueckcooid}" abruft
#      | Attribut      | Wert                |
#      | signaturetype | <UnterschriftCOOID> |
#      | remark        | <UnterschriftName>  |
#    Dann wird bei der Antwort der REST-Anfrage der Status Code 204 zurückgegeben
#
#    Beispiele:
#      | UnterschriftName             | UnterschriftCOOID   |
#      | Freigabe ablehnen            | COO.1.1001.1.198662 |
#      | Fregeben                     | COO.1.1001.1.198663 |
#      | Gesehen                      | COO.1.1.1.7064      |
#      | Kenntnis nehmen              | COO.15.1700.1.64525 |
#      | Nicht abschließen            | COO.1.1001.1.470518 |
#      | Nicht Weiterleiten           | COO.1.1001.1.198808 |
#      | Prüfen                       | COO.1.1001.1.198684 |
#      | Prüfung ablehnen             | COO.1.1001.1.198683 |
#      | Verwerfen                    | COO.1.1001.1.198713 |
#      | Zur Bearbeitung weiterleiten | COO.1.1001.1.198807 |
#      | Zur Genehmigung weiterleiten | COO.1.1001.1.198709 |
#
#    Beispiele:
#      | Typ Dokument |
#      | Eingang      |
#      | Ausgang      |
#      | Intern       |



  #Hintergrund: Negativ Test - Invalide Unterschrift an Eingang


#  Szenariogrundriss:
#    #----------------------------
#    # Voraussetzung herstellen
#    #----------------------------
#    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
#    # Akte heraussuchen
#    Und eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Eingang" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
#    # Vorgang anlegen
#    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
#      | Attribut        | Wert                               |
#      | userlogin       | test.regression                           |
#      | referrednumber  | {aktencooid}                       |
#      | shortname       | <Name>                             |
#      | filesubj        | <Betreff>                          |
#      | objterms        | <Schlagworte>                      |
#      | fileruntimefrom | <Laufzeitbeginn>                   |
#      | fileruntimetill | <Laufzeitende>                     |
#      | accdef          | <Zugriffsdefinition>               |
#      | procremark      | <Bemerkung Prozessverantwortliche> |
#      | filetype        | <Vorgangsart>                      |
#    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
#    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
#    # Eingangsdokumente anlegen
#    Und ein Dokument vom Typ "Eingang" mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Eingang - Eingang" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "einggangscooid" abgespeichert
#
#    Beispiele:
#      | Name                                                                     | Betreff                     | Schlagworte | Laufzeitbeginn            | Laufzeitende              | Zugriffsdefinition                                          | Bemerkung Prozessverantwortliche | Vorgangsart  |
#      | Testautomatisierung - REST EAI - Vorgang lesen - Vorgang - {zufallsuuid} | Testvorgang vom Testprojekt | Futtertest  | 2023-01-01T00:00:00+01:00 | 2024-12-31T00:00:00+01:00 | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Warte auf Rückmeldung            | Elektronisch |
#
#    #----------------------------
#    # Eigentlicher Test
#    #----------------------------
#    Wenn der Nutzer über die REST-EAI den Endpunkt "url.unterschrift" mit dem Body und mit der COO-Adresse "{schriftstueckcooid}" abruft
#      | Attribut      | Wert                |
#      | signaturetype | <UnterschriftCOOID> |
#      | remark        | <UnterschriftName>  |
#    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
#
#    Beispiele:
#      | UnterschriftName             | UnterschriftCOOID   |
#      | Genehmigen                   | COO.1.1001.1.4541   |
#      | Genehmigen ablehnen          | COO.1.1001.1.66778 |
#      | Mitzeichnen                  | COO.1.1001.1.16616 |
#      | Mitzeichnung ablehnen        | COO.1.1001.1.16617 |
#      | Schlusszeichnen              | COO.1.1001.1.4568 |
#      | Schlusszeichnung ablehnen    | COO.1.1001.1.16619 |
#      | Stellung nehmen              | COO.15.1700.1.64521 |

#Positiv
#  SOAP Call "Objekt" erstellen -> COOID
#  REST Call Unterschrift_setzen mit Body
#    "signaturetype": "COO.1.1001.1.6485",
#    "remark": "String"
#  -> 204
#  keine Validierung durch Calls möglich

#
#Funktionalität: REST EAI - Unterschrift - Unterschrift setzen
#
#  Szenariogrundriss: Positiv - Unterschrift erstellen an Ausgang
#
#    #----------------------------
#    # Voraussetzung herstellen
#    #----------------------------
#    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
#    # Akte heraussuchen
#    Und eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Ausgang" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
#    # Vorgang anlegen
#    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
#      | Attribut        | Wert                               |
#      | userlogin       | test.regression                           |
#      | referrednumber  | {aktencooid}                       |
#      | shortname       | <Name>                             |
#      | filesubj        | <Betreff>                          |
#      | objterms        | <Schlagworte>                      |
#      | fileruntimefrom | <Laufzeitbeginn>                   |
#      | fileruntimetill | <Laufzeitende>                     |
#      | accdef          | <Zugriffsdefinition>               |
#      | procremark      | <Bemerkung Prozessverantwortliche> |
#      | filetype        | <Vorgangsart>                      |
#    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
#    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
#    # Ausgangsdokumente anlegen
#    Und ein Dokument vom Typ "Ausgang" mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Ausgang - Ausgang" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "augsgangscooid" abgespeichert
#
#    #----------------------------
#    # Eigentlicher Test
#    #----------------------------
#    Wenn der Nutzer über die REST-EAI den Endpunkt "url.unterschrift" mit dem Body und mit der COO-Adresse "{augsgangscooid}" abruft
#      | Attribut      | Wert                |
#      | signaturetype | <UnterschriftCOOID> |
#      | remark        | <UnterschriftName>  |
#    Dann wird bei der Antwort der REST-Anfrage der Status Code 204 zurückgegeben
#
#    Beispiele:
#      | UnterschriftName             | UnterschriftCOOID   |
#      | Freigabe ablehnen            | COO.1.1001.1.198662 |
#      | Fregeben                     | COO.1.1001.1.198663 |
#      | Genehmigen                   | COO.1.1001.1.4541 |
#      | Genehmigen ablehnen          | COO.1.1001.1.66778 |
#      | Gesehen                      | COO.1.1.1.7064 |
#      | Kenntnis nehmen              | COO.15.1700.1.64525 |
#      | Mitzeichnen                  | COO.1.1001.1.16616 |
#      | Mitzeichnung ablehnen        | COO.1.1001.1.16617 |
#      | Nicht abschließen            | COO.1.1001.1.470518 |
#      | Nicht Weiterleiten           | COO.1.1001.1.198808 |
#      | Prüfen                       | COO.1.1001.1.198684 |
#      | Prüfung ablehnen             | COO.1.1001.1.198683 |
#      | Schlusszeichnen              | COO.1.1001.1.4568 |
#      | Schlusszeichnung ablehnen    | COO.1.1001.1.16619 |
#      | Stellung nehmen              | COO.15.1700.1.64521 |
#      | Versand bestätigen           | COO.1.1001.1.4571 |
#      | Verwerfen                    | COO.1.1001.1.198713 |
#      | Zur Bearbeitung weiterleiten | COO.1.1001.1.198807 |
#      | Zur Genehmigung weiterleiten | COO.1.1001.1.198709 |
#
#    Beispiele:
#      | Name                                                                     | Betreff                     | Schlagworte | Laufzeitbeginn            | Laufzeitende              | Zugriffsdefinition                                          | Bemerkung Prozessverantwortliche | Vorgangsart  |
#      | Testautomatisierung - REST EAI - Vorgang lesen - Vorgang - {zufallsuuid} | Testvorgang vom Testprojekt | Futtertest  | 2023-01-01T00:00:00+01:00 | 2024-12-31T00:00:00+01:00 | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Warte auf Rückmeldung            | Elektronisch |
#
#  Szenariogrundriss: Positiv - Unterschrift erstellen an Eingang
#
#    #----------------------------
#    # Voraussetzung herstellen
#    #----------------------------
#    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
#    # Akte heraussuchen
#    Und eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Eingang" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
#    # Vorgang anlegen
#    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
#      | Attribut        | Wert                               |
#      | userlogin       | test.regression                           |
#      | referrednumber  | {aktencooid}                       |
#      | shortname       | <Name>                             |
#      | filesubj        | <Betreff>                          |
#      | objterms        | <Schlagworte>                      |
#      | fileruntimefrom | <Laufzeitbeginn>                   |
#      | fileruntimetill | <Laufzeitende>                     |
#      | accdef          | <Zugriffsdefinition>               |
#      | procremark      | <Bemerkung Prozessverantwortliche> |
#      | filetype        | <Vorgangsart>                      |
#    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
#    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
#    # Eingangsdokumente anlegen
#    Und ein Dokument vom Typ "Eingang" mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Eingang - Eingang" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "einggangscooid" abgespeichert
#
#    #----------------------------
#    # Eigentlicher Test
#    #----------------------------
#    Wenn der Nutzer über die REST-EAI den Endpunkt "url.unterschrift" mit dem Body und mit der COO-Adresse "{einggangscooid}" abruft
#      | Attribut      | Wert                |
#      | signaturetype | <UnterschriftCOOID> |
#      | remark        | <UnterschriftName>  |
#    Dann wird bei der Antwort der REST-Anfrage der Status Code 204 zurückgegeben
#
#    Beispiele:
#      | UnterschriftName             | UnterschriftCOOID   |
#      | Freigabe ablehnen            | COO.1.1001.1.198662 |
#      | Fregeben                     | COO.1.1001.1.198663 |
#      | Gesehen                      | COO.1.1.1.7064      |
#      | Kenntnis nehmen              | COO.15.1700.1.64525 |
#      | Nicht abschließen            | COO.1.1001.1.470518 |
#      | Nicht Weiterleiten           | COO.1.1001.1.198808 |
#      | Prüfen                       | COO.1.1001.1.198684 |
#      | Prüfung ablehnen             | COO.1.1001.1.198683 |
#      | Verwerfen                    | COO.1.1001.1.198713 |
#      | Zur Bearbeitung weiterleiten | COO.1.1001.1.198807 |
#      | Zur Genehmigung weiterleiten | COO.1.1001.1.198709 |
#
#    Beispiele:
#      | Name                                                                     | Betreff                     | Schlagworte | Laufzeitbeginn            | Laufzeitende              | Zugriffsdefinition                                          | Bemerkung Prozessverantwortliche | Vorgangsart  |
#      | Testautomatisierung - REST EAI - Vorgang lesen - Vorgang - {zufallsuuid} | Testvorgang vom Testprojekt | Futtertest  | 2023-01-01T00:00:00+01:00 | 2024-12-31T00:00:00+01:00 | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Warte auf Rückmeldung            | Elektronisch |
#
#  Szenariogrundriss: Positiv - Unterschrift erstellen an Internem Dokument
#
#    #----------------------------
#    # Voraussetzung herstellen
#    #----------------------------
#    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
#    # Akte heraussuchen
#    Und eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Internem Dokument" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
#    # Vorgang anlegen
#    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
#      | Attribut        | Wert                               |
#      | userlogin       | test.regression                           |
#      | referrednumber  | {aktencooid}                       |
#      | shortname       | <Name>                             |
#      | filesubj        | <Betreff>                          |
#      | objterms        | <Schlagworte>                      |
#      | fileruntimefrom | <Laufzeitbeginn>                   |
#      | fileruntimetill | <Laufzeitende>                     |
#      | accdef          | <Zugriffsdefinition>               |
#      | procremark      | <Bemerkung Prozessverantwortliche> |
#      | filetype        | <Vorgangsart>                      |
#    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
#    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
#    # Eingangsdokumente anlegen
#    Und ein Dokument vom Typ "Intern" mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Internem Dokument - Internes Dokument" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "interncooid" abgespeichert
#
#    #----------------------------
#    # Eigentlicher Test
#    #----------------------------
#    Wenn der Nutzer über die REST-EAI den Endpunkt "url.unterschrift" mit dem Body und mit der COO-Adresse "{interncooid}" abruft
#      | Attribut      | Wert                |
#      | signaturetype | <UnterschriftCOOID> |
#      | remark        | <UnterschriftName>  |
#    Dann wird bei der Antwort der REST-Anfrage der Status Code 204 zurückgegeben
#
#    Beispiele:
#      | UnterschriftName             | UnterschriftCOOID   |
#      | Freigabe ablehnen            | COO.1.1001.1.198662 |
#      | Fregeben                     | COO.1.1001.1.198663 |
#      | Genehmigen                   | COO.1.1001.1.4541 |
#      | Genehmigen ablehnen          | COO.1.1001.1.66778 |
#      | Gesehen                      | COO.1.1.1.7064 |
#      | Kenntnis nehmen              | COO.15.1700.1.64525 |
#      | Mitzeichnen                  | COO.1.1001.1.16616 |
#      | Mitzeichnung ablehnen        | COO.1.1001.1.16617 |
#      | Nicht abschließen            | COO.1.1001.1.470518 |
#      | Nicht Weiterleiten           | COO.1.1001.1.198808 |
#      | Prüfen                       | COO.1.1001.1.198684 |
#      | Prüfung ablehnen             | COO.1.1001.1.198683 |
#      | Schlusszeichnen              | COO.1.1001.1.4568 |
#      | Schlusszeichnung ablehnen    | COO.1.1001.1.16619 |
#      | Stellung nehmen              | COO.15.1700.1.64521 |
#      | Verwerfen                    | COO.1.1001.1.198713 |
#      | Zur Bearbeitung weiterleiten | COO.1.1001.1.198807 |
#      | Zur Genehmigung weiterleiten | COO.1.1001.1.198709 |
#
#
#    Beispiele:
#      | Name                                                                     | Betreff                     | Schlagworte | Laufzeitbeginn            | Laufzeitende              | Zugriffsdefinition                                          | Bemerkung Prozessverantwortliche | Vorgangsart  |
#      | Testautomatisierung - REST EAI - Vorgang lesen - Vorgang - {zufallsuuid} | Testvorgang vom Testprojekt | Futtertest  | 2023-01-01T00:00:00+01:00 | 2024-12-31T00:00:00+01:00 | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Warte auf Rückmeldung            | Elektronisch |
#
#  Szenariogrundriss: Positiv - Unterschrift erstellen an Schriftstück
#
#    #----------------------------
#    # Voraussetzung herstellen
#    #----------------------------
#    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Schriftstück - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Schriftstück - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
#    Und ein Dokument vom Typ "<Typ Dokument>" mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - <Typ Dokument>" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "eingangcooid" abgespeichert
#    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
#      | Attribut       | Wert           |
#      | userlogin      | test.regression    |
#      | referrednumber | {eingangcooid} |
#    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
#    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
#    #----------------------------
#    # Eigentlicher Test
#    #----------------------------
#    Wenn der Nutzer über die REST-EAI den Endpunkt "url.unterschrift" mit dem Body und mit der COO-Adresse "{schriftstueckcooid}" abruft
#      | Attribut      | Wert                |
#      | signaturetype | <UnterschriftCOOID> |
#      | remark        | <UnterschriftName>  |
#    Dann wird bei der Antwort der REST-Anfrage der Status Code 204 zurückgegeben
#
#    Beispiele:
#      | UnterschriftName             | UnterschriftCOOID   |
#      | Freigabe ablehnen            | COO.1.1001.1.198662 |
#      | Fregeben                     | COO.1.1001.1.198663 |
#      | Gesehen                      | COO.1.1.1.7064      |
#      | Kenntnis nehmen              | COO.15.1700.1.64525 |
#      | Nicht abschließen            | COO.1.1001.1.470518 |
#      | Nicht Weiterleiten           | COO.1.1001.1.198808 |
#      | Prüfen                       | COO.1.1001.1.198684 |
#      | Prüfung ablehnen             | COO.1.1001.1.198683 |
#      | Verwerfen                    | COO.1.1001.1.198713 |
#      | Zur Bearbeitung weiterleiten | COO.1.1001.1.198807 |
#      | Zur Genehmigung weiterleiten | COO.1.1001.1.198709 |
#
#    Beispiele:
#      | Typ Dokument |
#      | Eingang      |
#      | Ausgang      |
#      | Intern       |
#
#    Beispiele:
#      | Name                                                                     | Betreff                     | Schlagworte | Laufzeitbeginn            | Laufzeitende              | Zugriffsdefinition                                          | Bemerkung Prozessverantwortliche | Vorgangsart  |
#      | Testautomatisierung - REST EAI - Vorgang lesen - Vorgang - {zufallsuuid} | Testvorgang vom Testprojekt | Futtertest  | 2023-01-01T00:00:00+01:00 | 2024-12-31T00:00:00+01:00 | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Warte auf Rückmeldung            | Elektronisch |
#
#
#  Hintergrund: Negativ Test - Invalide Unterschrift an Eingang
#    #----------------------------
#    # Voraussetzung herstellen
#    #----------------------------
#    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
#    # Akte heraussuchen
#    Und eine Sachakte mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Eingang" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
#    # Vorgang anlegen
#    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
#      | Attribut        | Wert                               |
#      | userlogin       | test.regression                           |
#      | referrednumber  | {aktencooid}                       |
#      | shortname       | <Name>                             |
#      | filesubj        | <Betreff>                          |
#      | objterms        | <Schlagworte>                      |
#      | fileruntimefrom | <Laufzeitbeginn>                   |
#      | fileruntimetill | <Laufzeitende>                     |
#      | accdef          | <Zugriffsdefinition>               |
#      | procremark      | <Bemerkung Prozessverantwortliche> |
#      | filetype        | <Vorgangsart>                      |
#    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
#    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
#    # Eingangsdokumente anlegen
#    Und ein Dokument vom Typ "Eingang" mit dem Titel "Testautomatisierung - REST EAI - Unterschrift an Eingang - Eingang" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "einggangscooid" abgespeichert
#
#
#  Szenariogrundriss:
#    #----------------------------
#    # Eigentlicher Test
#    #----------------------------
#    Wenn der Nutzer über die REST-EAI den Endpunkt "url.unterschrift" mit dem Body und mit der COO-Adresse "{schriftstueckcooid}" abruft
#      | Attribut      | Wert                |
#      | signaturetype | <UnterschriftCOOID> |
#      | remark        | <UnterschriftName>  |
#    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
#
#    Beispiele:
#      | UnterschriftName             | UnterschriftCOOID   |
#      | Genehmigen                   | COO.1.1001.1.4541   |
#      | Genehmigen ablehnen          | COO.1.1001.1.66778 |
#      | Mitzeichnen                  | COO.1.1001.1.16616 |
#      | Mitzeichnung ablehnen        | COO.1.1001.1.16617 |
#      | Schlusszeichnen              | COO.1.1001.1.4568 |
#      | Schlusszeichnung ablehnen    | COO.1.1001.1.16619 |
#      | Stellung nehmen              | COO.15.1700.1.64521 |
#
##Positiv
##  SOAP Call "Objekt" erstellen -> COOID
##  REST Call Unterschrift_setzen mit Body
##    "signaturetype": "COO.1.1001.1.6485",
##    "remark": "String"
##  -> 204
##  keine Validierung durch Calls möglich
##
##  -> truth table für Objektarten und zu erwartender Responsecode
##
##
##Negativ
##  REST Call Unterschrift_setzen an Objekt das nicht Aus-/Eingang/Internal/Schriftstück ist -> 400
##  REST Call mit falscher Rolle/joboe -> 401
##
##
##unterschriften arten:
##
##  Ausgang:
##  - Freigabe ablehnen (COO.1.1001.1.198662)
##  - Fregeben (COO.1.1001.1.198663)
##  - Genehmigen (COO.1.1001.1.4541)
##  - Genehmigen ablehnen (COO.1.1001.1.66778)
##  - Gesehen (COO.1.1.1.7064)
##  - Kenntnis nehmen (COO.15.1700.1.64525)
##  - Mitzeichnen (COO.1.1001.1.16616)
##  - Mitzeichnung ablehnen (COO.1.1001.1.16617)
##  - Nicht abschließen (COO.1.1001.1.470518)
##  - Nicht Weiterleiten (COO.1.1001.1.198808)
##  - Prüfen (COO.1.1001.1.198684)
##  - Prüfung ablehnen (COO.1.1001.1.198683)
##  - Schlusszeichnen (COO.1.1001.1.4568)
##  - Schlusszeichnung ablehnen (COO.1.1001.1.16619)
##  - Stellung nehmen (COO.15.1700.1.64521)
##  - Versand bestätigen (COO.1.1001.1.4571)
##  - Verwerfen (COO.1.1001.1.198713)
##  - Zur Bearbeitung weiterleiten (COO.1.1001.1.198807)
##  - Zur Genehmigung weiterleiten (COO.1.1001.1.198709)
##
##  Eingang: (COOIDs identisch)
##  - Freigabe ablehnen (COO.1.1001.1.198662)
##  - Fregeben (COO.1.1001.1.198663)
##  - Gesehen (COO.1.1.1.7064)
##  - Kenntnis nehmen (COO.15.1700.1.64525)
##  - Nicht abschließen (COO.1.1001.1.470518)
##  - Nicht Weiterleiten (COO.1.1001.1.198808)
##  - Prüfen (COO.1.1001.1.198684)
##  - Prüfung ablehnen (COO.1.1001.1.198683)
##  - Verwerfen (COO.1.1001.1.198713)
##  - Zur Bearbeitung weiterleiten (COO.1.1001.1.198807)
##  - Zur Genehmigung weiterleiten (COO.1.1001.1.198709)
##
##  Schriftstück in Ein/Ausgang/Internal (kein kenntnis nehmen)
##  - Freigabe ablehnen (COO.1.1001.1.198662)
##  - Fregeben (COO.1.1001.1.198663)
##  - Gesehen (COO.1.1.1.7064)
##  - Nicht abschließen (COO.1.1001.1.470518)
##  - Nicht Weiterleiten (COO.1.1001.1.198808)
##  - Prüfen (COO.1.1001.1.198684)
##  - Prüfung ablehnen (COO.1.1001.1.198683)
##  - Verwerfen (COO.1.1001.1.198713)
##  - Zur Bearbeitung weiterleiten (COO.1.1001.1.198807)
##  - Zur Genehmigung weiterleiten (COO.1.1001.1.198709)
##
##  Internes Dokument: (Ausgang - Versand bestätigen)
##  - Freigabe ablehnen (COO.1.1001.1.198662)
##  - Fregeben (COO.1.1001.1.198663)
##  - Genehmigen (COO.1.1001.1.4541)
##  - Genehmigen ablehnen (COO.1.1001.1.66778)
##  - Gesehen (COO.1.1.1.7064)
##  - Kenntnis nehmen (COO.15.1700.1.64525)
##  - Mitzeichnen (COO.1.1001.1.16616)
##  - Mitzeichnung ablehnen (COO.1.1001.1.16617)
##  - Nicht abschließen (COO.1.1001.1.470518)
##  - Nicht Weiterleiten (COO.1.1001.1.198808)
##  - Prüfen (COO.1.1001.1.198684)
##  - Prüfung ablehnen (COO.1.1001.1.198683)
##  - Schlusszeichnen (COO.1.1001.1.4568)
##  - Schlusszeichnung ablehnen (COO.1.1001.1.16619)
##  - Stellung nehmen (COO.15.1700.1.64521)
##  - Verwerfen (COO.1.1001.1.198713)
##  - Zur Bearbeitung weiterleiten (COO.1.1001.1.198807)
##  - Zur Genehmigung weiterleiten (COO.1.1001.1.198709)