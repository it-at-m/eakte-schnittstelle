#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Schnittstellenfunktion: UpdateBusinessDataValueGI
@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1179145)

@eakte
Funktionalität: eAkte - Anwendungsfälle - Fachdatum

  #Voraussetzung: Fachdatum muss am Aktenplan gesetzt sein

  Szenario: eAkte - Anwendungsfälle - Fachdatum - Setzen des Fachdatums "Geschlecht" vom Typ Aufzählungstyp mit einem korrekten Wert
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte zum setzen eines Fachdatums - Testausführung" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert         |
      | userlogin  | test.regression     |
      | objaddress | {aktencooid} |
      | reference  | Geschlecht   |
      | value      | 103          |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

  Szenario: eAkte - Anwendungsfälle - Fachdatum - Setzen des Fachdatums "Geschlecht" ohne Wert
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte zum setzen eines Fachdatums - Testausführung" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert         |
      | userlogin  | test.regression  |
      | objaddress | {aktencooid} |
      | reference  | Geschlecht   |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

  # Anforderungsticket: EAKTE-2084
  Szenario: eAkte - Anwendungsfälle - Fachdatum - Setzen des Fachdatums "Geschlecht" vom Typ Aufzählungstyp mit einem falschem Wert
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte zum setzen eines Fachdatums - Testausführung" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert         |
      | userlogin  | test.regression  |
      | objaddress | {aktencooid} |
      | reference  | Geschlecht   |
      | value      | TestTest     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "20" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültiger Fachdatumswert \"TestTest\" für Fachdatum \"Geschlecht\"" zurückgegeben

  Szenario: eAkte - Anwendungsfälle - Fachdatum - Setzen des Fachdatums welches es nicht gibt
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte zum setzen eines Fachdatums - Testausführung" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateBusinessDataValueGI" abruft
      | Attribut   | Wert                           |
      | userlogin  | test.regression                    |
      | objaddress | {aktencooid}                   |
      | reference  | EinNichtExistierendesFachdatum |
      | value      | TestTest                       |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "19" zurückgegeben