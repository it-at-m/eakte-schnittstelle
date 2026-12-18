#Positiv
#  REST Call Intern anlegen mit Body
#  {
#    "referrednumber": "COO.1.2301.1.1042432",
#    "shortname": "Ausgangsschreiben zum Antrag auf Baugenehmigung Firma",
#    "accdef": "Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar)",
#    "deliverydate": "2026-05-20T14:53:05.837Z",
#    "filesubj": "Rückfrage zum Antrag auf Baugenehmigung bzgl. Bebauungsplan",
#    "subfiletype": "Vorlagen",
#    "doctemplate": "LHM Schreiben Extern",
#    "incattachments": "Ausfüllhilfe Antrag auf Baugenehmigung",
#    "objterms": "Firma XY; Anträge; Anträge 2016",
#    "definition": "string",
#    "userformsdata": [
#      {
#      "LHMBAI_15_1700_ufreference": "string",
#        "LHMBAI_15_1700_ufvalue":
#        [
#          "string"
#        ]
#      }
#    ]
#  }
#
#  variieren:
#  - Voll ausgefüllt
#  - nur mandatory
#  - ohne Attachment
#  - mehrere Attachments
#
#  -> 204
#  Response COOID auslesen
#  Call get Internal auf COOID -> 204
#  Response Body mit erstem Body vergleichen
#  match
#  Fertig
#
#Negativ
#  REST Call mit invaliden/leerem Body -> 400
#  REST Call mit invalidem Attachment -> 400
#  REST Call mit invalider Rolle/Joboe/Name -> 401