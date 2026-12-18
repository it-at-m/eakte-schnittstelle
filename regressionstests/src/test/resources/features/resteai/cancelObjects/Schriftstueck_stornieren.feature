#Positiv
#  REST Call Schriftstück_erstellen mit Body und attachments -> COOID
#  REST Call Schriftstück_stornieren -> 204
#
#  -> Keine Doppelte validierung, so wie in SOAP call für Vorgang Stornieren, aber Call kann als 204 zurück kommen
#
#  REST Call an Schriftstück in Eingang -> 204
#  REST Call an Schriftstück in Ausgang -> 204
#  REST Call an Schriftstück ohne Inhalt -> 204
#
#Negativ
#  REST Call an non Schriftstück COOID -> 400
#  REST Call an bereits storniertes Schriftstück -> 400
#  REST Call mit invalider Rolle/Joboe/Name -> 401