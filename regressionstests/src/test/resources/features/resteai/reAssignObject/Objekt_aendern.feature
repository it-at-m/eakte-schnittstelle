#Positiv
#  SOAP Call "Objekt" mit variiernder Joboe erstellen -> COOID1
#  Zufällige COOID2 erstellen
#  REST Call an COOID2 -> 400 COOID2 noch nicht vergeben
#  REST Call mit Body an COOID1
#  {
#    "newtarget": "COOID2",
#    "newoe": "COO.1.23.10.8854"
#  }
#  ->204
#  REST Call Objekt auslesen an COOID2
#  ->204
#
#  Joboe variieren
#  - RIT
#  - ITM
#
#  Objekt variieren
#  - Ausgang
#  - Eingang
#  - Vorgang
#  - Aktenplaneintrag
#
#  Negativ
#    REST Call an leere/invalide COOID -> 400
#    REST Call von COOID an leere COOID schicken -> 400
#    REST Call an leere/invalide Joboe -> 400
#    REST Call mit invalider Rolle/Name verschicken -> 401