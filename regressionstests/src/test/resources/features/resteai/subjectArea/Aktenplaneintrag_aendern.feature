#PUT Apentry
#
#Positiv
#  via SOAP komplette Akte anlegen -> COOID
#
#  via REST Call starten an COOID
#  body
#  {
#    "subjareascope": "\"subjareascope\": \"Betreffseinheit\""
#  }
#  ->204
#  REST Call Aktenplaneintrag_lesen an COOID -> 204
#  match
#  fertig
#
#
#Negativ
#  REST Call ohne/invalider request body -> 400
#  REST Call non exitentent cooid -> 400
#
# REST Call mit falscher Rolle/joboe -> 401