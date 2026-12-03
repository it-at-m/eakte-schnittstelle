#language: de


@resteai
Funktionalität: REST-EAI - Schriftstück Metadaten - Metadaten lesen

  # Akteneintrag und ou für v1 / k2 26
  @SpeicherDaten(aktenplaneintrag,COO.2150.8801.2.1122030)
  @SpeicherDaten(organisationseinheit,COO.2150.8800.1.13257)

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erfolgreich ein Schriftstück an unterschiedlichen Dokumenttypen erzeugen (Eingang, Ausgang, Intern)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Metadaten an Schriftstücken auslesen - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Metadaten an Schriftstücken auslesen - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "Eingang" mit dem Titel "Testautomatisierung - REST EAI - Metadaten an Schriftstücken auslesen - Eingang" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "eingangcooid" abgespeichert

    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "<Dokumentname>" die Daten anlegt
      | Attribut       | Wert           |
      | userlogin      | test.regression |
      | referrednumber | {eingangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.schriftstuecke.metadata" mit der COO-Adresse "{schriftstueckcooid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und bei der Antwort der REST-Anfrage enthält das Attribut "gimetadatatype" einen Body mit den Elementen
    | Attribut        | Wert |
    | filename        | <Dokumentname>                         |
    | fileextension   | <Extension>                |
    | contsize        | <Contsize>       |
    | objcreatedby    | test.regression  |
    | objchangedby    | test.regression  |


    # Contsize in KB auf nächstmögliche Größe gerundet
    Beispiele:
      | Dokumentname          | Extension | Contsize |
      | data.txt              | txt       | 4         |
      | Testdokument.pdf      | pdf       | 5         |
      | TestdokumentWord.docx | docx      | 17         |


#Positiv
#  SOAP Call Schriftstück_erstellen mit vorgefertigtem Dokument mit vorgefertigten Eigenschaften -> COOID
#  REST Call an COOID -> 204
#  Response eigenschaften vergleichen
#  - filename
#  - fileextension
#  - contsize
#  match
#  fertig
#
#  3 verschiedene Schriftstücke verwenden für Variation: txt, docx, pdf
#
#Sanity Test
#  SOAP Call Schriftstück_erstellen -> COOID
#  SOAP Call Schriftstück_metadaten_auslesen -> response body
#  REST Call -> 204
#  REST response mit SOAP response vergleichen
#
#  Deckt zusätzlich object-createdby, -createdat, -changedby, -modifiedat ab
#  Timing durch reguläre Internet-Delay ist andernfalls zu willkürlich
#
#
#Negativ
#  REST Call an non Schriftstück COOID -> 400
#  REST Call mit invalider Rolle/Joboe/Name -> 401