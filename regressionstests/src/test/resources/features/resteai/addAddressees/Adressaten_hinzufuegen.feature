#Positiv
#  Hinzufügen von Freitextadressaten bei Dokumenten oder Vorgängen
#  -> alles verdoppeln 1 Dokumente, 2 Vorgänge
#
#  SOAP Call Vorgang/Schriftstück erstellen OHNE ADRESSATEN -> cooid speichern
#
#  Tabelle für validen Adressaten benutzen um Body zu formen
#  {
#  "addrdate": "2026-05-20T09:35:39.506Z",
#  "addrtransmedia": "Papier",
#  "addrorgname": "Staatskanzlei Bayern",
#  "addrtitle": "Dr.",
#  "addrfirstname": "Thomas",
#  "addrname": "Mayer",
#  "addrstreet": "Maximilianstraße",
#  "addrstreetnumber": "3",
#  "addrzipcode": "80200",
#  "addrcity": "München",
#  "addrcountry": "Deutschland",
#  "addremail": "staatskanzlei@muenchen.de",
#  "addradditional5": "00498524885"
#  }
#
#  REST Call mit Body -> 204
#
#Negativ
#  SOAP Call Vorgang/Schriftstück erstellen OHNE ADRESSATEN -> cooid speichern
#  REST Call mit invaliden Parameter in Body: addrdate/addremail/addrtitle/addradditional5 -> 400
#
#  REST Call an invaliden Objekt Adressaten hinzuzufügen -> 400