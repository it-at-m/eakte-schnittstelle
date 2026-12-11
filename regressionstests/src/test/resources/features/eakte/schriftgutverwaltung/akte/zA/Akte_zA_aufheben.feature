#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Schnittstellenfunktion: RevokeDepositObjectGI

@eakte
Funktionalität: eAkte - Schriftgutverwaltung - Akte - z.A. aufheben

  # Nur die Rolle Registrator darf die Aktion ausführen (Sachbearbeiter als Rolle reicht nicht aus)

  Szenario: eAkte - Schriftgutverwaltung - Akte - z.A. aufheben - Akte ohne Vorgängen z.A. aufheben
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut  | Wert                                                             |
      | userlogin | test.regression                                                      |
      | apentry   | COO.2150.9151.1.1077958                                          |
      | shortname | Testautomatisierung - Akte zA aufheben                           |
      | filesubj  | Anlegen einer Akte um diese z.A. zu setzen und wieder aufzuheben |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # COO-Adresse abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle abspeichert
    # Akte z.A. setzen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {objid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "RevokeDepositObjectGI" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {objid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und enthält bei der Antwort der SOAP-Anfrage das Attribut "objname" den Inhalt "Testautomatisierung - Akte zA aufheben"

  Szenario: eAkte - Schriftgutverwaltung - Akte - z.A. aufheben - Akte mit z.A. gesetzten Vorgängen z.A. aufheben
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut  | Wert                                                             |
      | userlogin | test.regression                                                         |
      | apentry   | COO.2150.9151.1.1077958                                          |
      | shortname | Testautomatisierung - Akte mit Vorgang zA aufheben               |
      | filesubj  | Anlegen einer Akte um diese z.A. zu setzen und wieder aufzuheben |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktencooid" abspeichert
    # Anlegen eines Vorgangs
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert         |
      | userlogin      | test.regression  |
      | referrednumber | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    # Vorgang z.A. setzen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Akte z.A. setzen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut   | Wert         |
      | userlogin  | test.regression  |
      | objaddress | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "RevokeDepositObjectGI" abruft
      | Attribut   | Wert         |
      | userlogin  | test.regression  |
      | objaddress | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und enthält bei der Antwort der SOAP-Anfrage das Attribut "objname" den Inhalt "Testautomatisierung - Akte mit Vorgang zA aufheben"


  Szenario: eAkte - Schriftgutverwaltung - Akte - z.A. aufheben - Akte mit zwei z.A. gesetzten Vorgängen z.A. aufheben
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut  | Wert                                                             |
      | userlogin | test.regression                                                      |
      | apentry   | COO.2150.9151.1.1077958                                          |
      | shortname | Testautomatisierung - Akte mit Vorgang zA aufheben               |
      | filesubj  | Anlegen einer Akte um diese z.A. zu setzen und wieder aufzuheben |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktencooid" abspeichert
    # Anlegen eines Vorgangs 1
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert         |
      | userlogin      | test.regression  |
      | referrednumber | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid1" abspeichert
    # Anlegen eines Vorgangs 2
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert         |
      | userlogin      | test.regression  |
      | referrednumber | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid2" abspeichert
    # Vorgang 1 z.A. setzen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {vorgangcooid1} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
     # Vorgang 2 z.A. setzen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {vorgangcooid2} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Akte z.A. setzen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut   | Wert         |
      | userlogin  | test.regression  |
      | objaddress | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Vorgang 2 z.A. aufheben -> nicht möglich
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "RevokeDepositObjectGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {vorgangcooid2} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "16" zurückgegeben
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "RevokeDepositObjectGI" abruft
      | Attribut   | Wert         |
      | userlogin  | test.regression  |
      | objaddress | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Und enthält bei der Antwort der SOAP-Anfrage das Attribut "objname" den Inhalt "Testautomatisierung - Akte mit Vorgang zA aufheben"