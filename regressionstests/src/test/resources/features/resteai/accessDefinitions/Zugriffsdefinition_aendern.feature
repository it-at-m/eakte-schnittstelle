#Positiv
#  via SOAP Objekt erstellen -> COOID
#
#  REST Call mit Body
#  Body beinhaltet an Stelle "objaccdef"
#    Zugriffsdefinition für Schriftgutobjekte (allgemein lesbar)
#    Zugriffsdefinition für Schriftgutobjekte (allgemein bearbeitbar)
#    Zugriffsdefinition für Schriftgutobjekte der Organisation (nicht veränderbar)
#    Zugriffsdefinition für Schriftgutobjekte der Organisationseinheit
#    Zugriffsdefinition für Schriftgutobjekte der Organisationseinheit und Zentralregristratur
#    Zugriffsdefinition für Schriftgutobjekte des Eigentümers
#    Zugriffsdefinition für Verschlusssachen
#    ->204
#    REST Call GET File -> 204
#    Response -> objaccdef vergleichen mit Body
#    match
#    Fertig
#
#Negativ
#  REST Call mit invaliden Zugriffsdefinitionen/"authinheritance" -> 400
#  REST Call mit invalider Rolle/Name verschicken -> 401