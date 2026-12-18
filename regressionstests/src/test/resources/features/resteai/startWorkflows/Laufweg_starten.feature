#Positiv
#  REST Call "Objekt" anlegen -> COOID
#  REST Call Laufweg_starten mit Body an COOID
#  {
#    "workflowpattern": "COO.1.1001.1.6485"
#  }
#  ->204
#  keine direkte Validierung möglich
#
#Negativ
#  REST Call an Objekt mit gestarteten Laufweg -> 400
#  REST Call mit invalider COOID -> 400
#  REST Call mit falscher Rolle/joboe -> 401
#
#Objekte: Aus-/Eingang/Internal