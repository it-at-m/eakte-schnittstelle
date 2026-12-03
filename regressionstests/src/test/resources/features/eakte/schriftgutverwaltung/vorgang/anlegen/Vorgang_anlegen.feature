#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024


# Schnittstellenfunktion: CreateProcedureGI

# Anforderung: EAKTE-1792

# Anmerkung: Beim Anlegen eines Vorgangs über die Schnittstelle wird KEIN Laufweg gestartet. Das ist ein anderes Verhalten als über die GUI.

@eakte
Funktionalität: eAkte - Schriftgutverwaltung - Vorgang - Vorgang anlegen

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Vorgang - Vorgang nach Vorlage anlegen - Vorgang mit unterschiedlichen Rollen anlegen die nicht erlaubt sind
    Angenommen eine Sachakte mit dem Titel "Testautomatisierung - Akte für Vorgangsvorlagen Test" unter dem Aktenplaneintrag mit der Coo-Adresse "COO.2150.9151.1.1055994" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "aktencooid" abgespeichert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut       | Wert         |
      | userlogin      | test.regression  |
      | referrednumber | {aktencooid} |
      | jobposition    | <Rolle>      |
      | joboe          | <Mandant>    |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "27" zurückgegeben
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Stelle \"Fachadministration\" darf nicht verwendet werden" zurückgegeben

    Beispiele:
      | Rolle   | Mandant              |
      | OpAdmin | COO.2150.9150.1.3429 |