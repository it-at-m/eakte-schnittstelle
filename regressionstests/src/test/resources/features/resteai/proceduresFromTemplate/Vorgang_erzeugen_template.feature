#Positiv
#  REST Call Vorgang_erzeugen_template mit Body -> COOID,objname
#  {
#    "referrednumber": "COO.1.2300.1.847",
#    "template": "COO.1.2300.1.73641"
#  }
#  -> 204
#  REST Call Vorgang_lesen an COOID -> 204
#  Vergleich enthält Response vorgefertigten Templatenamen +-Überordnernamen
#  Fertig
#
#  REST Call wiederholen mit anderer Template COOID
#  REST Call wiederholen mit anderer Überordner COOID
#
#Negativ
#  REST Call in überordner ohne zugriffsrechte -> 400
#  REST Call mit invalider Template COOID -> 400
#  REST Call mit falscher Rolle/joboe -> 401