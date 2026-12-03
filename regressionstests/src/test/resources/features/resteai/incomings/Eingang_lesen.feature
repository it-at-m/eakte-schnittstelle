#language: de
@SpeicherDaten(aktenplaneintrag,COO.2150.8801.2.1085658)
@SpeicherDaten(organisationseinheit,COO.2150.8800.1.13625)
@einganglesen



Funktionalität: REST-EAI - Eingang lesen

  Szenario: eAkte - Positiv - Eingang lesen ohne Schriftstück optionale Parameter NULL
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Vorgang mit dem Titel "Testautomatisierung - Vorgang erstellen - Eingang lesen" unter der Sachakte mit dem Titel "Testautomatisierung - Akte erstellen - Eingang lesen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateIncomingGI" abruft
      | userlogin      | test.regression       |
      | referrednumber | {vorgangcooid} |
      | shortname      | Testeingang    |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "eingangscooid" abspeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.eingaenge.obj" mit der COO-Adresse "{eingangscooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert           |
      | shortname       | Testeingang    |
      | filesubj        | null           |
      | objterms        | null           |
      | referrednumber  | {vorgangcooid} |
      | foreignnr       | null           |
      | documentremarks | null           |
      | incattachments  | null           |


  Szenario: eAkte - Positiv - Eingang lesen mit Schriftstück und allen optionalen Parameter
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Vorgang mit dem Titel "Testautomatisierung - Vorgang erstellen - Eingang lesen" unter der Sachakte mit dem Titel "Testautomatisierung - Akte erstellen - Eingang lesen" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und der Nutzer im DMS auf dem System "k2" über die Aktion "CreateIncomingGI" und den Schriftstücken "data.txt" die Daten anlegt
      | userlogin       | test.regression                         |
      | referrednumber  | {vorgangcooid}                   |
      | shortname       | Testeingang                      |
      | useou           | false                            |
      | accdef          | Eigener Mandant                  |
      #| joboe           | COO.2150.8800.1.13257            |
     # | jobposition     | DocumentManager                  |
      | foreignnr       | 123LHM                           |
      | filesubj        | Antrag zur Hausaufgabenbefreiung |
 #     | objterms       | Schule;Hausaufgaben               |
      | documentremarks | Antrag Hausaufgaben              |
      | incattachments  | Hausaufgaben                     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "eingangscooid" abspeichert
        #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.eingaenge.obj" mit der COO-Adresse "{eingangscooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | shortname       | Testeingang                      |
      | filesubj        | Antrag zur Hausaufgabenbefreiung |
      | referrednumber  | {vorgangcooid}                   |
      | foreignnr       | 123LHM                           |
      | documentremarks | Antrag Hausaufgaben              |
      | incattachments  | Hausaufgaben                     |
      | accdef          | Eigener Mandant                  |

  Szenario: eAkte - Negativ - Eingang lesen mit ungültiger Coo-Adresse
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.eingaenge.obj" mit der COO-Adresse "COO-ID" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"COO-ID\""

  Szenario: eAkte - Negativ - Eingang lesen mit nicht vorhandener COO-Adresse
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.eingaenge.obj" mit der COO-Adresse "COO.2150.9151.1.1000000" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 3 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: Objektadresse \"COO.2150.9151.1.1000000\""

  Szenario: eAkte - Negativ - Eingang lesen mit COO-Adresse eines Schriftstücks
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.eingaenge.obj" mit der COO-Adresse "COO.2150.8801.2.1084876" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.8801.2.1084876\" ist ungültig, da das übergebene Objekt von der Objektklasse \"Aktivität\" ist und dies nicht mit der/den erwarteten Objektklasse/n \"Eingangsdokument\" übereinstimmt."

  Szenario:  eAkte - Negativ - Eingang lesen mit nicht vorhandenem Userlogin
    Angenommen der Nutzer "max.mustermann" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "COO.2150.9150.1.3429" gesetzt wird
    Und der Header "jobposition" auf den Wert "OpAdmin" gesetzt wird
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.eingaenge.obj" mit der COO-Adresse "COO.2150.9151.1.1200220" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers"

 # {
 # "shortname": "2016 Anträge Firma XY",
 # "filesubj": "Alle Anträge der Firma XY aus dem Jahr 2016",
 # "objterms": "Firma XY; Anträge; Anträge 2016",
 # "accdef": "Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar)",
 # "objname": "Eingangspost vom 21.10.2016 (0010 A20 011-4-0006-0001)",
 # "referrednumber": "COO.1.2301.1.1042432",
 # "foreignnr": "A2016-10-2016-Landeshauptstadt-München",
 # "delivery": "2016-10-26T18:16:29+01:00",
 # "documentremarks": "Antrag auf Baugenehmigung",
 # "incattachments": "Ausfüllhilfe Antrag auf Baugenehmigung",
 # "gimetadatatype": {
 # "objaddress": "COO.1.2301.1.1041875",
 # "filename": "Antrag auf Baugenehmigung",
 # "fileextension": "pdf",
 # "objclass": "PDF-Dokument",
 # "contsize": "243",
 # "objcreatedby": {
 # "string": [
 # "musterfraum"
 # ]
 # },
 # "objcreatedat": "2018-07-23T08:59:52+01:00",
 # "objchangedby": {
 # "string": [
 # "mustermannm"
 # ]
 # },
 # "objmodifiedat": "2018-07-23T09:23:52+01:00"
 # }
 # }
