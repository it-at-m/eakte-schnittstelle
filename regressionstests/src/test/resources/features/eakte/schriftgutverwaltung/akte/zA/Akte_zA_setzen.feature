#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Schnittstellenfunktion: DepositObjectGI

# Anmerkung: Beim Anlegen eines Vorgangs über die Schnittstelle wird KEIN Laufweg gestartet. Das ist ein anderes Verhalten als über die GUI.
# Das ist vor allem beim z.A. setzen eines Vorgangs relevant. Grundsätzlich kann man einen Vorgang nur auf z.A. setzen, wenn es keinen aktiven Laufweg gibt.

@eakte
Funktionalität: eAkte - Schriftgutverwaltung - Akte - z.A. setzen

  # zA von Akte kann nicht gesetzt werden, wenn Laufweg (im Vorgang) aktiv ist

  # Nur die Rolle Registrator darf die Aktion ausführen (Sachbearbeiter als Rolle reicht nicht aus)

  Szenario: eAkte - Schriftgutverwaltung - Akte - z.A. setzen - Akte ohne Vorgängen z.A. setzen
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut  | Wert                                       |
      | userlogin | test.regression                                |
      | apentry   | COO.2150.9151.1.1077958                    |
      | shortname | Testautomatisierung - Akte zA setzen       |
      | filesubj  | Anlegen einer Akte um diese z.A. zu setzen |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # COO-Adresse abspeichern
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle abspeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    # Akte z.A. setzen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut   | Wert        |
      | userlogin  | test.regression |
      | objaddress | {objid}     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Akte - z.A. setzen - Akte mit z.A. gesetztem Vorgang auf z.A. setzen
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut  | Wert                                             |
      | userlogin | test.regression                                      |
      | apentry   | COO.2150.9151.1.1077958                          |
      | shortname | Testautomatisierung - Akte mit Vorgang zA setzen |
      | filesubj  | Anlegen einer Akte um diese z.A. zu setzen       |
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
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    # Akte z.A. setzen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut   | Wert         |
      | userlogin  | test.regression  |
      | objaddress | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben


  Szenario: eAkte - Schriftgutverwaltung - Akte - z.A. setzen - Akte mit z.A. gesetzten und nicht z.A. gesetzten Vorgängen auf z.A. setzen
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut  | Wert                                                       |
      | userlogin | test.regression                                                |
      | apentry   | COO.2150.9151.1.1077958                                    |
      | shortname | Testautomatisierung - Akte mit Vorgang zA setzen           |
      | filesubj  | Anlegen einer Akte mit 2 Vorgängen um diese z.A. zu setzen |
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
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    # Akte z.A. setzen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut   | Wert         |
      | userlogin  | test.regression  |
      | objaddress | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Akte - z.A. setzen - Akte mit zwei z.A. gesetzten Vorgängen auf z.A. setzen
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
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    # Akte z.A. setzen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut   | Wert         |
      | userlogin  | test.regression  |
      | objaddress | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben