#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024


# Schnittstellenfunktion: CreateProcedureFromTemplateGI
# Anforderung: EAKTE-1345

@eakte
Funktionalität: eAkte - Schriftgutverwaltung - Vorgang - Vorgang nach Vorlage anlegen

  # Voraussetzung: Aktenplan existiert

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiches Anlegen es Vorgangs nach einer Vorlage
  #---------------------------------------------------------------------------------------------------------------------

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Vorgang nach Vorlage anlegen - Vorgang mit Vorlage anlegen
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte für Vorgangsvorlagen Test" unter dem Aktenplaneintrag mit der Coo-Adresse "COO.2150.9151.1.1055994" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureFromTemplateGI" abruft
      | Attribut       | Wert                    |
      | userlogin      | test.regression             |
      | referrednumber | {aktencooid}            |
      | template       | COO.2150.9154.1.2159735 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangscooid" abspeichert
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {vorgangscooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert                                                                       |
      | status    | 0                                                                          |
      | shortname | Vorlage für BAD fachlicher Vorgang - SKA                                   |
      | filesubj  | Anlegen einer Akte um das Anlegen von eines Vorgangs mit Vorlage zu testen |
      | filetype  | Elektronisch                                                               |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Vorgang nach Vorlage anlegen - Vorgang mit Vorlage und unterschiedlichen Rollen anlegen
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte für Vorgangsvorlagen Test" unter dem Aktenplaneintrag mit der Coo-Adresse "COO.2150.9151.1.1055994" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureFromTemplateGI" abruft
      | Attribut       | Wert                    |
      | userlogin      | test.regression             |
      | referrednumber | {aktencooid}            |
      | template       | COO.2150.9154.1.2159735 |
      | jobposition    | <Rolle>                 |
      | joboe          | COO.2150.9150.1.3359    |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgangscooid" abspeichert
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadProcedureGI" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {vorgangscooid} |
    Dann werden bei der Antwort der SOAP-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut  | Wert                                                                       |
      | status    | 0                                                                          |
      | shortname | Vorlage für BAD fachlicher Vorgang - SKA                                   |
      | filesubj  | Anlegen einer Akte um das Anlegen von eines Vorgangs mit Vorlage zu testen |
      | filetype  | Elektronisch                                                               |

    Beispiele:
      | Rolle            |
      | DocumentManager  |
      | OfficialInCharge |

  #---------------------------------------------------------------------------------------------------------------------
  # Fehlerhaftes Anlegen es Vorgangs nach einer Vorlage
  #---------------------------------------------------------------------------------------------------------------------

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Vorgang nach Vorlage anlegen - Vorgang mit Vorlage und fehlerhaften Template-Coo-Id anlegen
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte für Vorgangsvorlagen Test" unter dem Aktenplaneintrag mit der Coo-Adresse "COO.2150.9151.1.1055994" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureFromTemplateGI" abruft
      | Attribut       | Wert                    |
      | userlogin      | test.regression             |
      | referrednumber | {aktencooid}            |
      | template       | COO.2150.9151.1.1055994 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "5" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.9151.1.1055994\" ist ungültig, da das übergebene Objekt von der Objektklasse \"Aktenplaneintrag\" ist und dies nicht mit der/den erwarteten Objektklasse/n \"Vorgang\" übereinstimmt." zurückgegeben


    # Aktuell entsteht hier noch ein Fehler
  # Bug-Ticket: ??
  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Vorgang nach Vorlage anlegen - Vorgang mit Vorlage in einer geschlossenen/z.A. gesetzter Akte
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    # Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut  | Wert                                                                                                |
      | userlogin | test.regression                                                                                         |
      | apentry   | COO.2150.9151.1.1055994                                                                             |
      | shortname | Testautomatisierung - Geschlossene Akte für den Test Vorgangsvorlagen                               |
      | filesubj  | Anlegen einer Akte um das Anlegen von eines Vorgangs mit Vorlage zu testen (mit geschlossener Akte) |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "aktencooid" abspeichert
    # Akte z.A. setzen
    Und der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut   | Wert         |
      | userlogin  | test.regression  |
      | objaddress | {aktencooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureFromTemplateGI" abruft
      | Attribut       | Wert                    |
      | userlogin      | test.regression             |
      | referrednumber | {aktencooid}            |
      | template       | COO.2150.9154.1.2159735 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "16" zurückgegeben
   # Kann angelegt werden -> wie schließt man eine Akte?

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Vorgang nach Vorlage anlegen - Vorgang mit Vorlage mit einer ungültigen Akte-Coo-Id anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureFromTemplateGI" abruft
      | Attribut       | Wert                    |
      | userlogin      | test.regression             |
      | referrednumber | COO.2151.1111.1.1110000 |
      | template       | COO.2150.9154.1.2159735 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "3" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültiger Input Parameter: Objektadresse \"COO.2151.1111.1.1110000\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Vorgang nach Vorlage anlegen - Vorgang mit Vorlage mit einer ungültigen Template-Coo-Id anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureFromTemplateGI" abruft
      | Attribut       | Wert                    |
      | userlogin      | test.regression             |
      | referrednumber | COO.2150.9151.1.1225594 |
      | template       | COO.2151.1111.1.1110000 |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "3" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültiger Input Parameter: Objektadresse \"COO.2151.1111.1.1110000\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Vorgang - Vorgang nach Vorlage anlegen - Vorgang mit Vorlage mit einer ungültigen Template-Id anlegen (keine Coo-Id beim Template)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureFromTemplateGI" abruft
      | Attribut       | Wert                    |
      | userlogin      | test.regression             |
      | referrednumber | COO.2150.9151.1.1225594 |
      | template       | TestTest                |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"TestTest\"" zurückgegeben