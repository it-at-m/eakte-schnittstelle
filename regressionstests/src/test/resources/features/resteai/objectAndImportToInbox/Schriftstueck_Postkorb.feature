#Positiv
#  REST Call mit body und giAttachments
#  {
#    "objaddress": "COO.1.2302.1.8",
#    "filesubj": [
#      [
#       "string"
#      ]
#    ]
#  }
#
#  1. Test an Postkorb von test.regression 2. Test an Postkorb von Dummy-User
#
#  giAttachments -> Testdokument pdf, txt und docx
#  ->204
#  response
#  -> fileextension mit verwendeten dokument vergleichen
#  -> COOID greifen
#  "Schriftstueck_lesen" an COOID
#  ->204
#  Fertig
#
#Negativ
#  REST Call mit body, ohne Attachment -> 400
#  REST Call mit invalidem Postkorb, mit und ohne Attachment -> 400
#  REST Call mit falscher Rolle/joboe -> 401