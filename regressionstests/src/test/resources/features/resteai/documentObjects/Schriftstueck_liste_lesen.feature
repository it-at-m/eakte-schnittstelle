#Positiv
#  via SOAP Vorgang erstellen -> COOID
#  via SOAP Schriftstück an Vorgang erstellen x3
#
#  REST Call an COOID
#  -> 204 -> COOID von Schriftstück x3
#  mit "Schriftstuecke_lesen" validieren x3
#  ->204 x3
#  fertig
#
#  PropDocState, PropBoState variieren
#  Mit verschiedenen Rollen auslesen
#
#Negativ
#  REST Call Auslesen von Vorgang ohne Schriftstück -> 400
#  REST Call Auslesen von invalidem Objekt -> 400
#  REST Call Auslesen von invalider COOID -> 400
#  REST Call Auslesen mit falscher Rolle/joboe/user -> 401
