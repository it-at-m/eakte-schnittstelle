#language: de
@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1269168)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)
@resteai
@SpeicherDaten(dmsAktionAusgangLesen,ReadOutgoingGI)
Funktionalität: REST-EAI - Ausgang ändern

  Szenariogrundriss: eAkte - Positiv - Ausgang ändern ohne Schriftstück mit mehreren Parametern
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Vorgang mit dem Titel "Testautomatisierung - Vorgang erstellen - Ausgang ändern" unter der Sachakte mit dem Titel "Testautomatisierung - Akte erstellen - Ausgang ändern" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateOutgoingGI" abruft
      | Attribut       | Wert             |
      | userlogin      | test.regression         |
      | shortname      | <shortname>      |
      | referrednumber | <referrednumber> |
      | accdef         | <accdef>         |
      | filesubj       | <filesubj>       |
        # objterms muss momentan schon ein vorhandes im System sein. Ansonsten wird es nicht angelegt. Fabasoft wird hierzu noch nach dem Sollverhalten gefragt.
      | objterms       | <objterms>       |
      # TODO: Referredincoming hinzufügen | referredincoming | COO.1.2301.1.1042441 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "ausgangscooid" abspeichert
    #----------------------------
    # Erstellten Ausgang lesen
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionAusgangLesen}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression        |
      | objaddress | {ausgangscooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert        |
      | status    | 0           |
      | shortname | <shortname> |
      | accdef    | <accdef>    |
      | filesubj  | <filesubj>  |
      | objterms  | <objterms>  |
    #----------------------------
    # Eigentlicher Test zum ändern
    #----------------------------
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.ausgaenge.obj" mit der COO-Adresse "{ausgangscooid}" die Daten ändert
      | Attribut  | Wert               |
      | shortname | <shortnameChanged> |
      | accdef    | <accdefChanged>    |
      | filesubj  | <filesubjChanged>  |
      | objterms  | <objtermsChanged>  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<shortnameChanged>"

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionAusgangLesen}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression        |
      | objaddress | {ausgangscooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut | Wert              |
      | accdef   | <accdefChanged>   |
      | filesubj | <filesubjChanged> |
      | objterms | <objtermsChanged> |

    Beispiele:
      | shortname                            | referrednumber | accdef                                                      | filesubj           | objterms | shortnameChanged                       | accdefChanged                                                    | filesubjChanged            | objtermsChanged |
      | Testautomatisierung - Ausgang ändern | {vorgangcooid} | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Ausgang an Vorgang | Test1    | Testautomatisierung - Ausgang geändert | Zugriffsdefinition für Schriftgutobjekte (allgemein bearbeitbar) | Ausgang an Vorgang Changed | Test2           |


  Szenariogrundriss: eAkte - Positiv - Ausgang ändern mit Schriftstück mit mehreren Parametern
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Vorgang mit dem Titel "Testautomatisierung - Vorgang erstellen - Ausgang ändern" unter der Sachakte mit dem Titel "Testautomatisierung - Akte erstellen - Ausgang ändern" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateOutgoingGI" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert             |
      | userlogin      | test.regression         |
      | shortname      | <shortname>      |
      | referrednumber | <referrednumber> |
      | accdef         | <accdef>         |
      | filesubj       | <filesubj>       |
        # objterms muss momentan schon ein vorhandes im System sein. Ansonsten wird es nicht angelegt. Fabasoft wird hierzu noch nach dem Sollverhalten gefragt.
      | objterms       | <objterms>       |
      # TODO: Referredincoming hinzufügen | referredincoming | COO.1.2301.1.1042441 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "ausgangscooid" abspeichert
    #----------------------------
    # Erstellten Ausgang lesen
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionAusgangLesen}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression        |
      | objaddress | {ausgangscooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert        |
      | status    | 0           |
      | shortname | <shortname> |
      | accdef    | <accdef>    |
      | filesubj  | <filesubj>  |
      | objterms  | <objterms>  |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "gimetadatatype" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_filename | LHMBAI_15_1700_fileextension | LHMBAI_15_1700_objclass |
      | Testdokument.pdf        | pdf                          | PDF-Dokument            |

  #----------------------------
    # Eigentlicher Test zum ändern
    #----------------------------
    Wenn der Nutzer über die REST-EAI bei dem Endpunkt "url.ausgaenge.obj" mit der COO-Adresse "{ausgangscooid}" und den Schriftstücken "Testdokument.pdf;data.txt" die Daten ändert
      | Attribut  | Wert               |
      | shortname | <shortnameChanged> |
      | accdef    | <accdefChanged>    |
      | filesubj  | <filesubjChanged>  |
      | objterms  | <objtermsChanged>  |
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "objname" den Inhalt "<shortnameChanged>"
    Und bei der Antwort der REST-Anfrage enthält das Attribut "giobjecttype" eine Liste mit den Elementen
      | name         |
      | Testdokument |
      | data         |

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionAusgangLesen}" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression        |
      | objaddress | {ausgangscooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut | Wert              |
      | accdef   | <accdefChanged>   |
      | filesubj | <filesubjChanged> |
      | objterms | <objtermsChanged> |

    Beispiele:
      | shortname                            | referrednumber | accdef                                                      | filesubj           | objterms | shortnameChanged                       | accdefChanged                                                    | filesubjChanged            | objtermsChanged |
      | Testautomatisierung - Ausgang ändern | {vorgangcooid} | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Ausgang an Vorgang | Test1    | Testautomatisierung - Ausgang geändert | Zugriffsdefinition für Schriftgutobjekte (allgemein bearbeitbar) | Ausgang an Vorgang Changed | Test2           |

Szenariogrundriss:

  Beispiele:
#Positiv
#  REST Call Ausgang anlegen variationen wie folgt:
#  Ausgang mit Schriftstück
#  Ausgang ohne Schriftstück
#  Ausgang optionale Ausgang-Parameter "leer"
#  Ausgang mit allen Parametern und Schriftstück
#  Ausgang mit mehreren Schriftstücken
#  Ausgang mit Ref auf existierendes Schriftstück
#  Ausgang mit anderen Zugriffsdefinitionen
#  Ausgang mit anderer Rolle -> evtl integriert in andere Tests
#  -> COOID

#  REST Call mit folgenden Body + Variationen
#{
#  "shortname": "2016 Anträge Firma XY",
#  "filesubj": "Alle Anträge der Firma XY aus dem Jahr 2016",
#  "objterms": "Firma XY; Anträge; Anträge 2016",
#  "accdef": "Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar)",
#  "referredincoming": "COO.1.2301.1.1042441",
#  "outgoingdate": "2016-10-26T18:48:01+01:00",
#  "incattachments": "Ausfüllhilfe Antrag auf Baugenehmigung"
#}
#  +GIattachments
#  ->204
#  REST Call "Ausgang_lesen" -> 204
#  Response mit Body + Variationen vergleichen
#  Fertig
#
#Negativ
#  REST Call mit invaliden Body Parametern
#  REST Call an invalidem Objekt -> 400
#  REST Call an invalider COOID -> 400
#  REST Call mit invalider Rolle/Joboe/Name -> 401