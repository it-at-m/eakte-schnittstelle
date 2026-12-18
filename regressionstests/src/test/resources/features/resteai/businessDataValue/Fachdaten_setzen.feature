#Positiv
#  Vorgefertigten Aktenplaneintrag via SOAP -> COOID
#  REST API CALL mit Body and COOID
#  {
#    "reference": "data_dognumber",
#    "value": "458965"
#  }
#  ->204
#
#Negativ
#  REST Call mit invalider COOID -> 400
#  REST Call mit invaliden/leeren body -> 400
#  REST Call mit falscher Rolle/joboe -> 401