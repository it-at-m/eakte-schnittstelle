#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Schnittstellenfunktion: CancelObjectGI
# Anforderung: ??
# Call ist eigentlich obsolete, da man den Call "SetSignatureObjectGI" nutzen kann

# Link zum agilen Fachkonzept: https://confluence.muenchen.de/display/PGLeakte/E-Akte+Vorgang+stornieren (allerdings wird hier der Call "SetSignatureObjectGI" empfohlen)

@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1077958)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)

@eakte
Funktionalität: eAkte - Schriftgutverwaltung - Vorgang - Stornieren
  Dieser SOAP-Call wird benötigt, um in der eGov-Suite ein Objekt zu stornieren.
  Stornieren wird verwendet, wenn fälschlicherweise ein Dokument erstellt worden ist. Nach dem Stornieren kann das
  stornierte Objekt über die Schnittstelle nicht mehr ausgelesen werden. Das Aufheben von stornierten Objekten ist nur in der eGov-Suite möglich.

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Stornieren - Stornieren eines Vorgangs
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte für Stornieren eines Vorgangs" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert                                         |
      | userlogin      | test.regression                                  |
      | referrednumber | {aktencooid}                                 |
      | shortname      | Testautomatisierung - Vorgang zum Stornieren |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung der Ergebnisse
    # Wenn das Dokument storniert wurde, gibt es eine Fehlermeldung über die Schnittstelle
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "6" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"{vorgangcooid}\" ist storniert." zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Stornieren - Stornieren eines Vorgangs mit gestartetem Laufweg
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte für Stornieren eines Vorgangs" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert                                                                  |
      | userlogin      | test.regression                                                           |
      | referrednumber | {aktencooid}                                                          |
      | shortname      | Testautomatisierung - Vorgang mit gestarteten Workflow zum Stornieren |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "StartWorkflowGI" abruft
      | Attribut        | Wert                    |
      | userlogin       | test.regression             |
      | objaddress      | {vorgangcooid}          |
      | workflowpattern | COO.2150.9161.1.3636260 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung der Ergebnisse
    # Wenn das Dokument storniert wurde, gibt es eine Fehlermeldung über die Schnittstelle
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "6" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"{vorgangcooid}\" ist storniert." zurückgegeben

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Stornieren - Stornieren eines Vorgangs mit mehreren Rollen
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte für Stornieren eines Vorgangs" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert                                         |
      | userlogin      | <DMS-Nutzer>                                 |
      | referrednumber | {aktencooid}                                 |
      | shortname      | Testautomatisierung - Vorgang zum Stornieren |
      | joboe          | {organisationseinheit}                       |
      | jobposition    | <Rolle>                                      |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut    | Wert                   |
      | userlogin   | <DMS-Nutzer>           |
      | objaddress  | {vorgangcooid}         |
      | joboe       | {organisationseinheit} |
      | jobposition | <Rolle>                |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung der Ergebnisse
    # Wenn das Dokument storniert wurde, gibt es eine Fehlermeldung über die Schnittstelle
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut    | Wert                   |
      | userlogin   | <DMS-Nutzer>           |
      | objaddress  | {vorgangcooid}         |
      | joboe       | {organisationseinheit} |
      | jobposition | <Rolle>                |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "6" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"{vorgangcooid}\" ist storniert." zurückgegeben

    Beispiele:
      | DMS-Nutzer        | Rolle           |
      | m.muensterkoetter | Official        |
      | test.regression       | Registrar       |
      | m.muensterkoetter | DocumentManager |

  #---------------------------------------------------------------------------------------------------------------------
  # Nicht erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Stornieren - Stornieren eines Vorgangs mit der Rolle nicht erlaubt
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte für Stornieren eines Vorgangs" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert                                                       |
      | userlogin      | test.regression                                                |
      | referrednumber | {aktencooid}                                               |
      | shortname      | Testautomatisierung - Vorgang zum Stornieren nicht möglich |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut    | Wert                   |
      | userlogin   | <DMS-Nutzer>           |
      | objaddress  | {vorgangcooid}         |
      | joboe       | {organisationseinheit} |
      | jobposition | <Rolle>                |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "2" zurückgegeben
    Und enthält bei der Antwort der SOAP-Anfrage das Attribut "errormessage" den Inhalt "Ihre Rechte für Vorgang \"Testautomatisierung - Vorgang zum Stornieren nicht möglich"
    Und enthält bei der Antwort der SOAP-Anfrage das Attribut "errormessage" den Inhalt "(Zugriffsrecht \"Dokumentstatus ändern\") reichen nicht aus"

    Beispiele:
      | DMS-Nutzer        | Rolle            |
      | m.muensterkoetter | OfficialInCharge |
      | m.muensterkoetter | Head             |


  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Stornieren - Stornieren eines Vorgangs welches schon storniert ist
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte für Stornieren eines Vorgangs" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert                                                       |
      | userlogin      | test.regression                                                |
      | referrednumber | {aktencooid}                                               |
      | shortname      | Testautomatisierung - Vorgang zum Stornieren nicht möglich |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangcooid" abspeichert
    # 1. mal stornieren
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    # 2. mal stornieren
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CancelObjectGI" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "6" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"{vorgangcooid}\" ist storniert." zurückgegeben

    # Folgende Testfälle werden über Ausgänge stornieren abgetestet (da es der gleiche Call ist):
        # Stornieren mit ungültiger Coo-Adresse (Coo-Adresse existiert nicht)
        # Stornieren mit ungültiger Coo-Adresse (Coo-Adresse ist keine Coo-ID)
        # Stornieren mit ungültiger Userlogin
        # Stornieren eines Aktenplaneintrags mit fehlender Berechtigung