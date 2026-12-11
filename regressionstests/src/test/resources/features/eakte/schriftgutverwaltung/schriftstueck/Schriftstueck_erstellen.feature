#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Schnittstellenfunktion: CreateContentObjectGI
# Anforderung: EAKTE-1488 (https://jira.muenchen.de/browse/EAKTE-1488)

# Link zum agilen Fachkonzept: https://confluence.muenchen.de/x/nYfIEw

@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1077958)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)

@eakte
Funktionalität: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen
  Dieser SOAP-Call wird benötigt, um in der eGov-Suite ein Schriftstück in einem Dokument zu erstellen.

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erfolgreich ein Schriftstück an unterschiedlichen Dokumenttypen erzeugen (Eingang, Ausgang, Intern)
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "<Typ Dokument>" mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - <Typ Dokument>" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "eingangcooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert           |
      | userlogin      | test.regression    |
      | referrednumber | {eingangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadContentObjectGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression             |
      | objaddress | {schriftstueckcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage unter dem Attribut "giattachmenttype" die Werte zurückgegeben
      | Attribut                     | Wert             |
      | LHMBAI_15_1700_filename      | Testdokument.pdf |
      | LHMBAI_15_1700_fileextension | pdf              |
    Und wird bei der Antwort der SOAP-Anfrage unter dem Attribut "giattachmenttype.LHMBAI_15_1700_filecontent" der gleiche Inhalt wie bei der Datei "Testdokument.pdf" zurückgegeben

    Beispiele:
      | Typ Dokument |
      | Eingang      |
      | Ausgang      |
      | Intern       |

  Szenario: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erfolgreich ein leeres Schriftstück erzeugen (leer lassen des Parameters "giattachmenttype")
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "Eingang" mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - Eingang" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "eingangcooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateContentObjectGI" abruft
      | Attribut       | Wert           |
      | userlogin      | test.regression    |
      | referrednumber | {eingangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadContentObjectGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {schriftstueckcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage unter dem Attribut "giattachmenttype" die Werte zurückgegeben
    # Als LHMBAI_15_1700_filecontent wird ein Enter mitgegeben. Das wird automatisch mit angelegt
      | Attribut                     | Wert |
      | LHMBAI_15_1700_fileextension | txt  |
      | LHMBAI_15_1700_filecontent   | DQo= |
      | LHMBAI_15_1700_contsize      | 0    |

  Szenario: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erfolgreich ein Schriftstück ohne Referenz zum Dokument erzeugen (leer lassen des Parameters "referrednumber")
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut  | Wert        |
      | userlogin | test.regression |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadContentObjectGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {schriftstueckcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage unter dem Attribut "giattachmenttype" die Werte zurückgegeben
      | Attribut                     | Wert             |
      | LHMBAI_15_1700_filename      | Testdokument.pdf |
      | LHMBAI_15_1700_fileextension | pdf              |
    Und wird bei der Antwort der SOAP-Anfrage unter dem Attribut "giattachmenttype.LHMBAI_15_1700_filecontent" der gleiche Inhalt wie bei der Datei "Testdokument.pdf" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erfolgreich ein leeres Schriftstück erzeugen ohne Dokument (leer lassen der Parameter "referrednumber" und "giattachmenttype")
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateContentObjectGI" abruft
      | Attribut  | Wert        |
      | userlogin | test.regression |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadContentObjectGI" abruft
      | Attribut   | Wert                 |
      | userlogin  | test.regression          |
      | objaddress | {schriftstueckcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage unter dem Attribut "giattachmenttype" die Werte zurückgegeben
    # Als LHMBAI_15_1700_filecontent wird ein Enter mitgegeben. Das wird automatisch mit angelegt
      | Attribut                     | Wert |
      | LHMBAI_15_1700_fileextension | txt  |
      | LHMBAI_15_1700_filecontent   | DQo= |
      | LHMBAI_15_1700_contsize      | 0    |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erfolgreich ein Schriftstück mit unterschiedlichen Rollen
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - Vorgang mit unterschiedlichen Rollen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "Eingang" mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - Eingang" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "eingangcooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert                   |
      | userlogin      | m.muensterkoetter      |
      | referrednumber | {eingangcooid}         |
      | joboe          | {organisationseinheit} |
      | jobposition    | <Rolle>                |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "schriftstueckcooid" abspeichert
    #----------------------------
    # Überprüfung der Daten
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadContentObjectGI" abruft
      | Attribut    | Wert                   |
      | userlogin   | m.muensterkoetter      |
      | objaddress  | {schriftstueckcooid}   |
      | joboe       | {organisationseinheit} |
      | jobposition | <Rolle>                |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und werden bei der Antwort der SOAP-Anfrage unter dem Attribut "giattachmenttype" die Werte zurückgegeben
      | Attribut                     | Wert             |
      | LHMBAI_15_1700_filename      | Testdokument.pdf |
      | LHMBAI_15_1700_fileextension | pdf              |
    Und wird bei der Antwort der SOAP-Anfrage unter dem Attribut "giattachmenttype.LHMBAI_15_1700_filecontent" der gleiche Inhalt wie bei der Datei "Testdokument.pdf" zurückgegeben

    Beispiele:
      | Rolle            |
      | OfficialInCharge |
      | Official         |
      | Head             |
      | DocumentManager  |

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  # falsche referrednumber

  Szenario: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erstellen eines Schriftstücks als Fachadmin nicht erlaubt
    #----------------------------
    # Voraussetzung herstellen
    #----------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - Vorgang mit unterschiedlichen Rollen" unter der Sachakte mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - Sachakte" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "Eingang" mit dem Titel "Testautomatisierung - REST EAI - Schriftstück an einem Dokument erzeugen - Eingang" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "eingangcooid" abgespeichert
    #----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert                 |
      | userlogin      | test.regression          |
      | referrednumber | {eingangcooid}       |
      | joboe          | COO.2150.9150.1.3429 |
      | jobposition    | OpAdmin              |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "27" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Stelle \"Fachadministration\" darf nicht verwendet werden" zurückgegeben

  # Wenn der Parameter "giattachmenttype" falsch mitgegeben wird, dann entsteht ein HTTP 500er Fehler
  Szenario: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erfolgloses Erstellen eines Schriftstücks da der Parameter "giattachmenttype" falsch mitgegeben wird
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut         | Wert        |
      | userlogin        | test.regression |
      | giattachmenttype | TestTest    |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "faultcode" der Inhalt "soap-env:Server" zurückgegeben
    Und enthält bei der Antwort der SOAP-Anfrage das Attribut "faultstring" den Inhalt "Das Argument ist ungültig"

  Szenario: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erfolgloses Erstellen eines Schriftstücks mit ungültigen Parameter "referrednumber" (Adresse eines Aktenplans)
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert               |
      | userlogin      | test.regression        |
      | referrednumber | {aktenplaneintrag} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "5" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"{aktenplaneintrag}\" ist ungültig, da das übergebene Objekt von der Objektklasse \"Aktenplaneintrag\" ist und dies nicht mit der/den erwarteten Objektklasse/n \"Eingang/Ausgang/Internes Dokument\" übereinstimmt." zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erfolgloses Erstellen eines Schriftstücks mit ungültigen Parameter "referrednumber" (Coo-Adresse existiert nicht)
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert                    |
      | userlogin      | test.regression             |
      | referrednumber | COO.1111.1111.1.0000000 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"COO.1111.1111.1.0000000\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erfolgloses Erstellen eines Schriftstücks mit ungültigen Parameter "referrednumber" (Coo-Adresse ist keine Coo-ID)
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert        |
      | userlogin      | test.regression |
      | referrednumber | TestTest    |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"TestTest\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Schriftstück - Schriftstück erstellen - Erfolgloses Erstellen eines Schriftstücks mit ungültigen Nutzer
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateContentObjectGI" und einem Schriftstück "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert                |
      | userlogin      | user.existiertNicht |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers" zurückgegeben