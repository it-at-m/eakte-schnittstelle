#Positiv
#
#  REST Call Eingang_Postkorb_erfassen mit Body -> COOID
#  {
#    "inboxid": "COO.1.2301.4.191",
#    "referrednumber": "COO.1.2301.1.1042432",
#    "contentid": "COO.1.2301.1.1042446",
#    "shortname": "Eingangspost vom 21.10.2016",
#    "foreignnr": "A2016-10-2016-Landeshauptstadt-München",
#    "filesubj": "Schreiben der Firma Mustermann bezüglich Beantragung Baugenehmigung",
#    "documentremarks": "Antrag auf Baugenehmigung",
#    "incattachments": "Bebauungsplan",
#    "objterms": "Firma XY; Anträge; Anträge 2016"
#  }
#  ->204
#  REST Call Eingaenge_lesen an COOID -> 204
#  Response Body mit ersten Body vergleichen
#  Fertig
#
#Negativ
#  REST Call Body mit falschen angaben wie zahlen im textfeld und andersherum -> 400
#
#  REST Call mit falscher Rolle/joboe -> 401