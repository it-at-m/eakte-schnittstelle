#Positiv
#
#  REST Call anlegen, COOID name und objektart speichern:
#  - Vorgang
#  - Ausgang
#  - Eingang
#  - Schriftstück
#  REST Call Suche_Objektname mit Pflichtfeldern -> 204
#  Response COOID mit COOID aus "Anlegen" Call vergleichen
#  Match
#  Fertig
#
#
#
#  SOAP Call anlegen von Aktenplaneintrag -> COOID, Name, Objclass(aktenplaneintrag)
#  REST Call Fachdaten in Aktenplaneintrag anlegen -> 204
#  Aktenplaneintrag sollte nun Fachdaten beinhalten (reference, value)
#
#  REST Call Suche_Objektname mit allen optionalen Feldern -> 204
#  Response COOID vergleichen mit COOID aus SOAP Call
#  Match
#  Fertig
#
#Negativ
#  REST Call mit invaliden suchnamen/objclass -> 400
#  REST Call nur mit optionalen Parametern -> 400
#  REST Call mit korrektem Namen aber falscher objclass
#  REST Call mit korrekter objclass aber falschem Namen
#  REST Call mit invalider Rolle/Joboe/Name -> 401
#
#
#Mandatory:
#  - name(string)
#  - objclass
#Optional (fachdaten):
#  - reference
#  - value