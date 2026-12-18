#Positiv
#  REST Call Vorgang_anlegen_komplett mit Body und GIAttachments
#  {
#    "businessterm": "COO.1.2301.1.683",
#    "businessvalue": "78541235",
#    "shortnameprocedure": "2016 Anträge Firma XY",
#    "shortnamedocument": "2016 Anträge Firma XY"
#  }
#  -> 204
#  Aus Response
#  - objidprocedure Vorgangs COOID
#    -> REST Call Vorgang_lesen -> 204
#    -> Body vergleichen; match
#  - objiddocument Schriftstück COOID
#    -> REST Call Schriftstück lesen -> 204
#    -> Schriftstück eigenschaften vergleichen; match
#  Fertig
#
#  REST Call Vorgang_anlegen_komplett mit Body ohne GIAttachments -> 204
#  Aus Response
#  - objidprocedure Vorgangs COOID
#  -> REST Call Vorgang_lesen -> 204
#  -> Body vergleichen; match
#
#
#Negativ
#  REST Call ohne Fachdaten im Body -> 400
#  REST Call mit mehreren GIAttachments -> 400; WSDL spezifiziert kein Array
#  REST Call mit falscher Rolle/joboe -> 401