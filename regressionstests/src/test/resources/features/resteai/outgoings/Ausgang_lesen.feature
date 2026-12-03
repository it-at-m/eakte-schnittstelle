#language: de
@SpeicherDaten(aktenplaneintrag,COO.2150.8801.2.1085658)
@SpeicherDaten(organisationseinheit,COO.2150.8800.1.13625)
#@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1269168)
#@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)
  @test123

  #TODO: Alle Tests fertig schreiben
Funktionalität: REST-EAI - Ausgang lesen

  Szenariogrundriss: eAkte - Positiv - Ausgang lesen ohne Schriftstück
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Vorgang mit dem Titel "Testautomatisierung - Vorgang erstellen - Ausgang lesen" unter der Sachakte mit dem Titel "Testautomatisierung - Akte erstellen - Ausgang lesen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateOutgoingGI" abruft
      | Attribut       | Wert             |
      | userlogin      | test.regression         |
      | shortname      | <shortname>      |
      | referrednumber | <referrednumber> |
      | accdef         | <accdef>         |
      | filesubj       | <filesubj>       |
        # objterms muss momentan schon ein vorhandes im System sein. Ansonsten wird es nicht angelegt. Fabasoft wird hierzu noch nach dem Sollverhalten gefragt.
      | objterms       | <objterms>       |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "ausgangscooid" abspeichert
      #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.ausgaenge.obj" mit der COO-Adresse "{ausgangscooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert             |
      | shortname      | <shortname>      |
      | referrednumber | <referrednumber> |
      | accdef         | <accdef>         |
      | filesubj       | <filesubj>       |
      | objterms       | <objterms>       |

    Beispiele:
      | shortname                           | referrednumber | accdef                                                      | filesubj           | objterms |
      | Testautomatisierung - Ausgang lesen | {vorgangcooid} | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Ausgang an Vorgang | Test1    |

    # TODO: Test anpassen damit Array an gimetadatatype gelesen werden kann
  Szenariogrundriss: eAkte - Positiv - Ausgang lesen mit Schriftstück
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Vorgang mit dem Titel "Testautomatisierung - Vorgang erstellen - Ausgang lesen" unter der Sachakte mit dem Titel "Testautomatisierung - Akte erstellen - Ausgang lesen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und der Nutzer im DMS auf dem System "k2" über die Aktion "CreateOutgoingGI" und den Schriftstücken "data.txt" die Daten anlegt
      | Attribut       | Wert             |
      | userlogin      | test.regression         |
      | shortname      | <shortname>      |
      | referrednumber | <referrednumber> |
      | accdef         | <accdef>         |
      | filesubj       | <filesubj>       |
        # objterms muss momentan schon ein vorhandes im System sein. Ansonsten wird es nicht angelegt. Fabasoft wird hierzu noch nach dem Sollverhalten gefragt.
      | objterms       | <objterms>       |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "ausgangscooid" abspeichert
      #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.ausgaenge.obj" mit der COO-Adresse "{ausgangscooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut       | Wert             |
      | shortname      | <shortname>      |
      | referrednumber | <referrednumber> |
      | accdef         | <accdef>         |
      | filesubj       | <filesubj>       |
      | objterms       | <objterms>       |
    Und bei der Antwort der REST-Anfrage enthält das Attribut "gimetadatatype" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | filename        | data.txt                         |
      | fileextension   | txt                      |
      | contsize        | 4                  |

    Beispiele:
      | shortname                           | referrednumber | accdef                                                      | filesubj           | objterms |
      | Testautomatisierung - Ausgang lesen | {vorgangcooid} | Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar) | Ausgang an Vorgang | Test1    |


  Szenario: eAkte - Negativ - Ausgang lesen mit ungültiger Coo-Adresse
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.ausgaenge.obj" mit der COO-Adresse "COO-ID" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"COO-ID\""

    Szenario: eAkte - Negativ - Ausgang lesen mit nicht vorhandener COO-Adresse
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.ausgaenge.obj" mit der COO-Adresse "COO.2150.9151.1.1000000" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 3 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: Objektadresse \"COO.2150.9151.1.1000000\""

    Szenario: eAkte - Negativ - Ausgang lesen mit COO-Adresse eines Schriftstücks
      Wenn der Nutzer über die REST-EAI den Endpunkt "url.ausgaenge.obj" mit der COO-Adresse "COO.2150.9151.1.1200221" abruft
      Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
      Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
      Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
      Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.9151.1.1200221\" ist ungültig, da das übergebene Objekt von der Objektklasse \"PDF-Dokument\" ist und dies nicht mit der/den erwarteten Objektklasse/n \"Ausgang\" übereinstimmt."

  Szenario:  eAkte - Negativ - Ausgang lesen mit nicht vorhandenem Userlogin
    Angenommen der Nutzer "max.mustermann" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "COO.2150.9150.1.3429" gesetzt wird
    Und der Header "jobposition" auf den Wert "OpAdmin" gesetzt wird
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.ausgaenge.obj" mit der COO-Adresse "COO.2150.9151.1.1200220" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Invalid login: There is no user with this login or login corresponds to the technical user"

#Positiv
#  REST Call Ausgang anlegen variationen wie folgt:
#  Ausgang mit Schriftstück -->
#  Ausgang ohne Schriftstück --> abgestet
#  Ausgang optionale Ausgang-Parameter "leer"
#  Ausgang mit allen Parametern und Schriftstück
#  Ausgang mit mehreren Schriftstücken
#  Ausgang mit Ref auf existierendes Schriftstück
#  Ausgang mit anderen Zugriffsdefinitionen
#  Ausgang mit anderer Rolle -> evtl integriert in andere Tests
#  -> COOID
#
#  REST Call Auslesen an COOID -> 204
#  response mit Tabelle vergleichen
#  Match
#  Fertig
#
#Negativ
#  REST Call an invalider COOID -> 400
#  REST Call mit invalider Rolle/Joboe/Name -> 401


#{
#  "shortname": "2016 Anträge Firma XY",
#  "filesubj": "Alle Anträge der Firma XY aus dem Jahr 2016",
#  "objterms": "Firma XY; Anträge; Anträge 2016",
#  "accdef": "Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar)",
#  "objname": "Ausgangsschreiben zum Antrag auf Baugenehmigung Firma Mustermann (0010 A20011-4-0006-0006)",
#  "referrednumber": "COO.1.2301.1.1042432",
#  "referredincoming": "COO.1.2301.1.1042441",
#  "outgoingdate": "2016-10-26T18:16:29+01:00",
#  "subfiletype": "Vorlagen",
#  "incattachments": "Ausfüllhilfe Antrag auf Baugenehmigung",
#  "gimetadatatype": {
#  "objaddress": "COO.1.2301.1.1041875",
#  "filename": "Antrag auf Baugenehmigung",
#  "fileextension": "pdf",
#  "objclass": "PDF-Dokument",
#  "contsize": "243",
#  "objcreatedby": {
#  "string": [
#  "musterfraum"
#  ]
#  },
#  "objcreatedat": "2018-07-23T08:59:52+01:00",
#  "objchangedby": {
#  "string": [
#  "mustermannm"
#  ]
#  },
#  "objmodifiedat": "2018-07-23T09:23:52+01:00"
#  },
#  "searchalso": "Bescheide Firma Mustermann 2015",
#  "businessapp": "businessapp"
#}