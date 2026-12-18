#Positiv
#  Vorgefertigte Sachakte verwenden -> COOID
#
#  REST Call Betreffseinheite_anlegen mit Body
#  {
#    "objaddress": "COO.1.2302.1.8",
#    "basenr": "0001 B10 000",
#    "subjareaspecreference": "1",
#    "shortterm": "Betreffseinheit B",
#    "subjarchiveschedule": "10 Jahre",
#    "subjschedule": "10 Jahre",
#    "subjdispstate": "A – Archivwürdig",
#    "fileaccessdefinition": "allgemein bearbeitbar"
#  }
#  ->204
#  Betreffseinheiten_auslesen an COOID/objaddress
#  1. auslesen
#  body match
#  fertig
#
#
#Negativ
#  REST Call mit Invalide Parameter im Request Body: objaddress,
#  REST Call mit invalider COOID
#
#  REST Call mit falscher Rolle/joboe -> 401