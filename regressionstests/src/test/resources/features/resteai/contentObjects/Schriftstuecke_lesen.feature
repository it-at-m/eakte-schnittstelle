#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2023

@SpeicherDaten(dmsAktionsnameLeseSchriftstueck,ReadContentObjectGI)
# Akteneintrag und ou für v1 / k2 26
@SpeicherDaten(aktenplaneintrag,COO.2150.8801.2.1122030)
@SpeicherDaten(organisationseinheit,COO.2150.8800.1.13257)

@resteai
Funktionalität: REST EAI - Schriftstücke - Schriftstücke lesen

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiches Lesen eines Schriftstücks
  #---------------------------------------------------------------------------------------------------------------------

  #url.schriftstuecke=/contentObjects/<cooid>

  Szenariogrundriss: REST EAI - Schriftstücke - Schriftstücke lesen - Erfolgreich - Lesen eines Schriftstück im <Dokumententyp>

    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Schriftstücken auslesen - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Schriftstücken auslesen - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "<Dokumententyp>" mit dem Titel "Testautomatisierung - REST EAI - Schriftstücken auslesen - <Dokumententyp>" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "documentcooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "<Schriftstueckname>" die Daten anlegt
      | Attribut       | Wert           |
      | userlogin      | test.regression |
      | referrednumber | {documentcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dateicoid" abspeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.schriftstuecke" mit der COO-Adresse "{dateicoid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und wird bei der Antwort der REST-Abfrage eine identische Datei (Größe und Inhalt) wie die Datei "<Schriftstueckname>" zurückgegeben
    Wenn der Nutzer die Antwort der REST-Schnittstelle unter der Bezeichnung "schriftstueckRESTBase64" abspeichert
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "{dmsAktionsnameLeseSchriftstueck}" abruft
      | Attribut   | Wert                    |
      | userlogin  | test.regression             |
      | objaddress | {dateicoid}|
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "giattachmenttype.LHMBAI_15_1700_filecontent" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckSOAPBase64" abspeichert
    # Vergleich der Rückgabe des Schriftstück-Inhalts an REST EAI und an DMS SOAP SST
    Dann wird bei den abgespeicherten Parametern "schriftstueckRESTBase64" und "schriftstueckSOAPBase64" der gleiche Inhalt zurückgegeben

    # Contsize in KB auf nächstmögliche Größe gerundet
    Beispiele: Eingang
      | Dokumententyp | Schriftstueckname    |
      | Eingang | data.txt              |
      | Eingang | Testdokument.pdf      |
      | Eingang | TestdokumentWord.docx |
    Beispiele: Ausgang
      | Dokumententyp | Schriftstueckname    |
      | Ausgang | data.txt              |
      | Ausgang | Testdokument.pdf      |
      | Ausgang | TestdokumentWord.docx |
    Beispiele: Intern
      | Dokumententyp | Schriftstueckname    |
      | Intern | data.txt              |
      | Intern | Testdokument.pdf      |
      | Intern | TestdokumentWord.docx |



  # TODO: was ist ein leeres Dokument?
  Szenario: REST EAI - Schriftstücke - Schriftstücke lesen - Erfolgreich - Lesen eines leeren Dokuments
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.schriftstuecke" mit der COO-Adresse "COO.2150.9151.1.1227791" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und wird bei der Antwort der REST-Abfrage eine Datei mit der Größe von 0 Bytes zurückgegeben



  Szenariogrundriss: REST EAI - Schriftstücke - Schriftstücke lesen - Erfolgreich - Schriftstück lesen mit unterschiedlichen Rollen

    # Testvorbereitung:
    # Erzeugen/Anlegen unter dem Aktenplaneintrag von Akte, Vorgang, Dokument und Schriftstück
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Schriftstücken auslesen - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Schriftstücken auslesen - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "<Dokumententyp>" mit dem Titel "Testautomatisierung - REST EAI - Schriftstücken auslesen - <Dokumententyp>" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "documentcooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "<Schriftstueckname>" die Daten anlegt
      | Attribut       | Wert           |
      | userlogin      | test.regression |
      | referrednumber | {documentcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "dateicoid" abspeichert

    # Annehmen einer anderen Users und Rolle
    Angenommen der Nutzer "m.muensterkoetter" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "COO.2150.8800.1.13257" gesetzt wird
    Und der Header "jobposition" auf den Wert "OfficialInCharge" gesetzt wird
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.schriftstuecke" mit der COO-Adresse "{dateicoid}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und wird bei der Antwort der REST-Abfrage eine identische Datei (Größe und Inhalt) wie die Datei "<Schriftstueckname>" zurückgegeben

    Beispiele:
     | Dokumententyp | Rolle       | Schriftstueckname |
     | Eingang |  OfficialInCharge |   data.txt  |
     | Eingang |  Official         |   data.txt  |
     | Eingang |  Head             |    data.txt |
     | Eingang |  DocumentManager  |   data.txt  |


  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenario: REST EAI - Schriftstücke - Schriftstücke lesen - Erfolglos - Schriftstück lesen mit Rolle Fachadmin nicht erlaubt
    Angenommen der Nutzer "m.muensterkoetter" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "COO.2150.9150.1.3429" gesetzt wird
    Und der Header "jobposition" auf den Wert "OpAdmin" gesetzt wird
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.schriftstuecke" mit der COO-Adresse "{cooid1}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 27 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Stelle \"Fachadministration\" darf nicht verwendet werden"

  Szenario: REST EAI - Schriftstücke - Schriftstücke lesen - Erfolglos - Schriftstück lesen mit nicht existierender Schriftstück COO-Adresse
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.schriftstuecke" mit der COO-Adresse "COO.2222.1111.1.1230000" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 3 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Input Parameter: Objektadresse \"COO.2222.1111.1.1230000\""

  Szenario: REST EAI - Schriftstücke - Schriftstücke lesen - Erfolglos - Schriftstück lesen mit fehlerhaften COO-Adresse (Adresse eines Vorgangs)
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.schriftstuecke" mit der COO-Adresse "COO.2150.9151.1.1206986" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.9151.1.1206986\" ist ungültig"

  Szenario: REST EAI - Schriftstücke - Schriftstücke lesen - Erfolglos - Schriftstück lesen mit ungültigen COO-Adresse (kein Aufbau wie bei COO-Adressen)
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.schriftstuecke" mit der COO-Adresse "Testtest" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültige Objektadresse \"Testtest\""

  Szenario: REST EAI - Schriftstücke - Schriftstücke lesen - Erfolglos - Schriftstück lesen als nicht existierender Benutzer im DMS
    Angenommen der Nutzer "ex.nichtexistierenderBenutzer" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.schriftstuecke" mit der COO-Adresse "{cooid1}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt -1 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers"

  Szenario: REST EAI - Schriftstücke - Schriftstücke lesen - Erfolglos - Schriftstück lesen mit nicht existierender Rolle im DMS
    Angenommen der Nutzer "m.muensterkoetter" im DMS führt die Aktionen aus
    Und der Header "joboe" auf den Wert "{organisationseinheit}" gesetzt wird
    Und der Header "jobposition" auf den Wert "ExistiertNicht" gesetzt wird
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.schriftstuecke" mit der COO-Adresse "{cooid1}" abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 22 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Rolle (ExistiertNicht|{organisationseinheit}) nicht identifizierbar"