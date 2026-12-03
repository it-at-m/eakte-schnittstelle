#Positiv
#Hinzufügen von Freitextadressaten bei Dokumenten oder Vorgängen
#  -> alles verdoppeln 1 Dokumente, 2 Vorgänge
#
#  SOAP Call Vorgang/Schriftstück erstellen mit Adressaten im Body -> COOID
#  {
#    "addrdate": "2026-05-20T09:35:39.506Z",
#    "addrtransmedia": "Papier",
#    "addrorgname": "Staatskanzlei Bayern",
#    "addrtitle": "Dr.",
#    "addrfirstname": "Thomas",
#    "addrname": "Mayer",
#    "addrstreet": "Maximilianstraße",
#    "addrstreetnumber": "3",
#    "addrzipcode": "80200",
#    "addrcity": "München",
#    "addrcountry": "Deutschland",
#    "addremail": "staatskanzlei@muenchen.de",
#    "addradditional5": "00498524885"
#  }
#
#  REST Call an COOID -> 204
#  Response body vergleichen
#  match
#  Fertig
#
#  SOAP Call Vorgang/Schriftstück erstellen OHNE ADRESSAT -> COOID speichern
#  REST Call Adressaten_lesen -> 204
#
#  SOAP Call Vorgang/Schriftstück erstellen MEHRERE ADRESSATEN -> COOID speichern
#  REST Call Adressaten_lesen -> 204
#
#Negativ
#  REST Call an Objekt wo Adressat nicht möglich ist -> 400
#  REST Call mit falscher Rolle/joboe -> 401