#Positiv
#  SOAP Call Akte anlegen -> COOID
#  REST Call mit Body an COOID
#  {
#    "offltscheduled": "2026-05-20T11:46:32.967Z"
#  }
#  ->204
#  REST Call Akte_lesen an COOID
#  Eigenschaft mit Body vergleichen
#  match
#  fertig
#
#Negativ
# REST Call mit invalider/leerer body -> 400
# REST Call mit falscher Rolle/joboe -> 401