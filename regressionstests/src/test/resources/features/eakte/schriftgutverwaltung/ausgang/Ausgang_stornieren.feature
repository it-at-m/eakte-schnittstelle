#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Schnittstellenfunktion: CancelObjectGI
# Anforderung: ??
# Call ist eigentlich obsolete, da man den Call "SetSignatureObjectGI" nutzen kann

# Link zum agilen Fachkonzept: https://confluence.muenchen.de/display/PGLeakte/E-Akte+Ausgang+stornieren (allerdings wird hier der Call "SetSignatureObjectGI" empfohlen)

@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1077958)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)

@eakte
Funktionalität: eAkte - Schriftgutverwaltung - Ausgang - Stornieren
  Dieser SOAP-Call wird benötigt, um in der eGov-Suite ein Objekt zu stornieren.
  Stornieren wird verwendet, wenn fälschlicherweise ein Dokument erstellt worden ist. Nach dem Stornieren kann das
  stornierte Objekt über die Schnittstelle nicht mehr ausgelesen werden. Das Aufheben von stornierten Objekten ist nur in der eGov-Suite möglich.

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenario: eAkte - Schriftgutverwaltung - Ausgang - Stornieren - Stornieren eines Ausgangs ohne Schriftstück
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Stornieren eines Objekts" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Stornieren eines Objekts" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Ausgangsdokument anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateOutgoingGI" abruft
      | Attribut       | Wert                                         |
      | userlogin      | test.regression                                  |
      | referrednumber | {vorgangcooid}                               |
      | shortname      | Testautomatisierung - Ausgang zum Stornieren |
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "ausgangscooid" abspeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung der Ergebnisse
    # Wenn das Dokument storniert wurde, gibt es eine Fehlermeldung über die Schnittstelle
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadOutgoingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "6" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"{ausgangscooid}\" ist storniert." zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Ausgang - Stornieren - Stornieren eines Ausgangs mit Schriftstück
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Stornieren eines Objekts" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Stornieren eines Objekts" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Ausgangsdokument anlegen
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateOutgoingGI" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert                                         |
      | userlogin      | test.regression                                  |
      | referrednumber | {vorgangcooid}                               |
      | shortname      | Testautomatisierung - Ausgang zum Stornieren |
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "ausgangscooid" abspeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung der Ergebnisse
    # Wenn das Dokument storniert wurde, gibt es eine Fehlermeldung über die Schnittstelle
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadOutgoingGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "6" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"{ausgangscooid}\" ist storniert." zurückgegeben

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Ausgang - Stornieren - Stornieren eines Ausgangs mit mehreren Rollen
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Stornieren eines Objekts" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Stornieren eines Objekts" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Ausgangsdokument anlegen
    Wenn der Nutzer im DMS auf dem System "k2" über die Aktion "CreateOutgoingGI" und den Schriftstücken "Testdokument.pdf" die Daten anlegt
      | Attribut       | Wert                                         |
      | userlogin      | <DMS-Nutzer>                                 |
      | referrednumber | {vorgangcooid}                               |
      | shortname      | Testautomatisierung - Ausgang zum Stornieren |
      | joboe          | {organisationseinheit}                       |
      | jobposition    | <Rolle>                                      |
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "ausgangscooid" abspeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut    | Wert                   |
      | userlogin   | <DMS-Nutzer>           |
      | objaddress  | {ausgangscooid}        |
      | joboe       | {organisationseinheit} |
      | jobposition | <Rolle>                |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung der Ergebnisse
    # Wenn das Dokument storniert wurde, gibt es eine Fehlermeldung über die Schnittstelle
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadOutgoingGI" abruft
      | Attribut    | Wert                   |
      | userlogin   | <DMS-Nutzer>           |
      | objaddress  | {ausgangscooid}        |
      | joboe       | {organisationseinheit} |
      | jobposition | <Rolle>                |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "6" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"{ausgangscooid}\" ist storniert." zurückgegeben

    Beispiele:
      | DMS-Nutzer        | Rolle            |
      | m.muensterkoetter | OfficialInCharge |
      | m.muensterkoetter | Official         |
      | m.muensterkoetter | Head             |
      | test.regression       | Registrar        |
      | m.muensterkoetter | DocumentManager  |

  #---------------------------------------------------------------------------------------------------------------------
  # Nicht erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenario: eAkte - Schriftgutverwaltung - Ausgang - Stornieren - Stornieren eines Ausgangs welches schon storniert ist
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Stornieren eines Objekts" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Stornieren eines Objekts" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Ausgangsdokument anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateOutgoingGI" abruft
      | Attribut       | Wert                                         |
      | userlogin      | test.regression                                  |
      | referrednumber | {vorgangcooid}                               |
      | shortname      | Testautomatisierung - Ausgang zum Stornieren |
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "ausgangscooid" abspeichert
    # 1. mal stornieren
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    # 2. mal stornieren
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "6" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"{ausgangscooid}\" ist storniert." zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Ausgang - Stornieren - Stornieren eines Ausgangs mit ungültiger Coo-Adresse (Coo-Adresse existiert nicht)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert                    |
      | userlogin  | test.regression             |
      | objaddress | COO.1111.1111.1.0000000 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"COO.1111.1111.1.0000000\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Ausgang - Stornieren - Stornieren eines Ausgangs mit ungültiger Coo-Adresse (Coo-Adresse ist keine Coo-ID)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | TestTest    |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"TestTest\"" zurückgegeben

  Szenario:eAkte - Schriftgutverwaltung - Ausgang - Stornieren - Stornieren eines Ausgangs mit ungültiger Userlogin
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert                    |
      | userlogin  | user.existiertNicht     |
      | objaddress | COO.2150.9151.1.1206988 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültiger Login: Es existiert kein Benutzer mit diesem Login oder Login entspricht dem Technischen Benutzers" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Ausgang - Stornieren - Stornieren eines Aktenplaneintrags mit fehlender Berechtigung
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert               |
      | userlogin  | test.regression        |
      | objaddress | {aktenplaneintrag} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "2" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ihre Rechte für Aktenplaneintrag \"971/Test2_betreffseinheit\" (Zugriffsrecht \"Dokumentstatus ändern\") reichen nicht aus" zurückgegeben
