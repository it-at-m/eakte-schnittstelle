#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Schnittstellenfunktion: AddAddressee
# Anforderung: EAKTE-235 (https://jira.muenchen.de/browse/EAKTE-235)

# Link zum agilen Fachkonzept: https://confluence.muenchen.de/x/24bIEw

# ToDo: Wenn Anforderungen EAKTE-1411 (https://jira.muenchen.de/browse/EAKTE-1411) umgesetzt wurde, müssen die Tests angepasst werden

@SpeicherDaten(aktenplaneintrag,COO.2150.9151.1.1077958)
@SpeicherDaten(organisationseinheit,COO.2150.9150.1.13330)

@eakte
Funktionalität: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen
  Hinzufügen eines Freitextadressaten bei Dokumenten oder Vorgängen. Eine Zeile wird bei der Aggregatsliste hinzugefügt.

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger bei einem Ausgangsdokument
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Hinzufügen eines Empfängers" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Hinzufügen eines Empfängers" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "Ausgang" mit dem Titel "Testautomatisierung - Ausgang für einen neuen Empfänger - {zufallsuuid}" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "ausgangscooid" abgespeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut         | Wert                |
      | userlogin        | test.regression         |
      | objaddress       | {ausgangscooid}     |
      | addrdate         | <Datum>             |
      | addrtransmedia   | <Media>             |
      | addrorgname      | <Organisationsname> |
      | addrtitle        | <Titel>             |
      | addrfirstname    | <Vorname>           |
      | addrname         | <Name>              |
      | addrstreet       | <Straße>            |
      | addrstreetnumber | <Hausnummer>        |
      | addrzipcode      | <Postleitzahl>      |
      | addrcity         | <Stadt>             |
      | addrcountry      | <Land>              |
      | addremail        | <E-Mailadresse>     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung der Ergebnisse
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "GetAddressee" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "addressees" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_addrdate | LHMBAI_15_1700_addrtransmedia | LHMBAI_15_1700_addrorgname | LHMBAI_15_1700_addrtitle | LHMBAI_15_1700_addrfirstname | LHMBAI_15_1700_addrname | LHMBAI_15_1700_addrstreet | LHMBAI_15_1700_addrstreetnumber | LHMBAI_15_1700_addrzipcode | LHMBAI_15_1700_addrcity | LHMBAI_15_1700_addrcountry | LHMBAI_15_1700_addremail |
      | <Datum>T00:00:00+01:00  | <Media>                       | <Organisationsname>        | <Titel>                  | <Vorname>                    | <Name>                  | <Straße>                  | <Hausnummer>                    | <Postleitzahl>             | <Stadt>                 | <Land>                     | <E-Mailadresse>          |

    Beispiele:
      | Datum      | Media  | Organisationsname | Titel | Vorname | Name    | Straße              | Hausnummer | Postleitzahl | Stadt   | Land        | E-Mailadresse            |
      | 2016-02-25 | E-Mail | RIT               | Frau  | Anne    | Sündram | Agnes-Pockels-Bogen | 21         | 80992        | München | Deutschland | test.regression@muenchen.com |

  Szenariogrundriss: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger bei einem Vorgang
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Hinzufügen eines Empfängers am Vorgang" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Hinzufügen eines Empfängers" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut         | Wert                |
      | userlogin        | test.regression         |
      | objaddress       | {vorgangcooid}      |
      | addrdate         | <Datum>             |
      | addrtransmedia   | <Media>             |
      | addrorgname      | <Organisationsname> |
      | addrtitle        | <Titel>             |
      | addrfirstname    | <Vorname>           |
      | addrname         | <Name>              |
      | addrstreet       | <Straße>            |
      | addrstreetnumber | <Hausnummer>        |
      | addrzipcode      | <Postleitzahl>      |
      | addrcity         | <Stadt>             |
      | addrcountry      | <Land>              |
      | addremail        | <E-Mailadresse>     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung der Ergebnisse
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "GetAddressee" abruft
      | Attribut   | Wert           |
      | userlogin  | test.regression    |
      | objaddress | {vorgangcooid} |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "addressees" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_addrdate | LHMBAI_15_1700_addrtransmedia | LHMBAI_15_1700_addrorgname | LHMBAI_15_1700_addrtitle | LHMBAI_15_1700_addrfirstname | LHMBAI_15_1700_addrname | LHMBAI_15_1700_addrstreet | LHMBAI_15_1700_addrstreetnumber | LHMBAI_15_1700_addrzipcode | LHMBAI_15_1700_addrcity | LHMBAI_15_1700_addrcountry | LHMBAI_15_1700_addremail |
      | <Datum>T00:00:00+01:00  | <Media>                       | <Organisationsname>        | <Titel>                  | <Vorname>                    | <Name>                  | <Straße>                  | <Hausnummer>                    | <Postleitzahl>             | <Stadt>                 | <Land>                     | <E-Mailadresse>          |

    Beispiele:
      | Datum      | Media  | Organisationsname | Titel | Vorname | Name    | Straße              | Hausnummer | Postleitzahl | Stadt   | Land        | E-Mailadresse            |
      | 2023-03-25 | E-Mail | RIT               | Frau  | Anne    | Sündram | Agnes-Pockels-Bogen | 33         | 80992        | München | Deutschland | test.regression@muenchen.com |


  Szenariogrundriss: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger nur mit einem optionalen Feld
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Hinzufügen eines Empfängers" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Hinzufügen eines Empfängers" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "Ausgang" mit dem Titel "Testautomatisierung - Ausgang für einen neuen Empfänger - {zufallsuuid}" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "ausgangscooid" abgespeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut    | Wert                |
      | userlogin   | test.regression         |
      | objaddress  | {ausgangscooid}     |
      | addrorgname | <Organisationsname> |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung der Ergebnisse
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "GetAddressee" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "addressees" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_addrtransmedia | LHMBAI_15_1700_addrorgname |
      | Papier                        | <Organisationsname>        |

    Beispiele:
      | Organisationsname |
      | RIT               |


  Szenario: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger ohne Parameter "addrtransmedia"
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Hinzufügen eines Empfängers" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Hinzufügen eines Empfängers" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "Ausgang" mit dem Titel "Testautomatisierung - Ausgang für einen neuen Empfänger - {zufallsuuid}" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "ausgangscooid" abgespeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    # Überprüfung der Ergebnisse
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "GetAddressee" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
    Und wird bei der Antwort der SOAP-Anfrage eine Liste im Attribut "addressees" zurückgegeben und ein Element enthält die Daten
      | LHMBAI_15_1700_addrtransmedia |
      | Papier                        |

  Szenario: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger ohne Parameter
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Hinzufügen eines Empfängers" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Hinzufügen eines Empfängers" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "Ausgang" mit dem Titel "Testautomatisierung - Ausgang für einen neuen Empfänger - {zufallsuuid}" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "ausgangscooid" abgespeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben


  Szenariogrundriss: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger mit mehreren Rollen
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Hinzufügen eines Empfängers" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Hinzufügen eines Empfängers" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    # Ausgangsdokument anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateOutgoingGI" abruft
      | Attribut       | Wert                                                    |
      | userlogin      | m.muensterkoetter                                       |
      | referrednumber | {vorgangcooid}                                          |
      | shortname      | Testautomatisierung - Ausgang für einen neuen Empfänger |
      | joboe          | {organisationseinheit}                                  |
      | jobposition    | <Rolle>                                                 |
    Wenn der Nutzer den Wert des Attributes "subjid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "ausgangscooid" abspeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut         | Wert                   |
      | userlogin        | m.muensterkoetter      |
      | objaddress       | {ausgangscooid}        |
      | addrtitle        | Dr.                    |
      | addrfirstname    | Martin                 |
      | addrname         | Münsterkötter          |
      | addrstreet       | Agnes-Pockels-Bogen    |
      | addrstreetnumber | 33                     |
      | addrzipcode      | 80992                  |
      | addrcity         | München                |
      | joboe            | {organisationseinheit} |
      | jobposition      | <Rolle>                |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    Beispiele:
      | Rolle            |
      | OfficialInCharge |
      | Official         |
      | Head             |
      | DocumentManager  |

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolglose Calls
  #---------------------------------------------------------------------------------------------------------------------

  # Als Bug gemeldet: https://jira.muenchen.de/browse/EAKTE-3210
  # ToDo Test muss ggf. angepasst werden, wenn Bug gelöst/geklärt wurde
  Szenario: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger und Parameter "addrdate" ist kein Datum
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Hinzufügen eines Empfängers" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Hinzufügen eines Empfängers" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "Ausgang" mit dem Titel "Testautomatisierung - Ausgangsdokument für einen neuen Empfänger" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "ausgangscooid" abgespeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut   | Wert            |
      | userlogin  | test.regression     |
      | objaddress | {ausgangscooid} |
      | addrdate   | TestTest        |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben

   # Als Bug gemeldet: https://jira.muenchen.de/browse/EAKTE-3211
  # ToDo Test muss ggf. angepasst werden, wenn Bug gelöst/geklärt wurde
  Szenario: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger und Parameter "addrtransmedia" mit ungültigem Wert
    # -------------------------
    # Vorbedingungen herstellen
    # -------------------------
    Angenommen ein Vorgang mit dem Titel "Testautomatisierung - Vorgang zum Hinzufügen eines Empfängers" unter der Sachakte mit dem Titel "Testautomatisierung - Akte zum Hinzufügen eines Empfängers" unter dem Aktenplaneintrag mit der Coo-Adresse "{aktenplaneintrag}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "vorgangcooid" abgespeichert
    Und ein Dokument vom Typ "Ausgang" mit dem Titel "Testautomatisierung - Ausgangsdokument für einen neuen Empfänger" unter dem Vorgang mit Coo-Adresse "{vorgangcooid}" auf dem System "k2" existiert und die Coo-Adresse wird unter der Bezeichnung "ausgangscooid" abgespeichert
    # -------------------------
    # Eigentlicher Test
    # -------------------------
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut       | Wert            |
      | userlogin      | test.regression     |
      | objaddress     | {ausgangscooid} |
      | addrtransmedia | TestTest        |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger mit ungültiger Coo-Adresse (Adresse eines Aktenplans)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut    | Wert               |
      | userlogin   | test.regression        |
      | objaddress  | {aktenplaneintrag} |
      | addrorgname | RIT                |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "5" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Das übergebene Objekt mit der COO-Adresse \"{aktenplaneintrag}\" ist ungültig, da das übergebene Objekt von der Objektklasse \"Aktenplaneintrag\" ist und dies nicht mit der/den erwarteten Objektklasse/n \"Vorgang/Eingang/Ausgang/Internes Dokument\" übereinstimmt." zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger mit ungültiger Coo-Adresse (Coo-Adresse existiert nicht)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut    | Wert                    |
      | userlogin   | test.regression             |
      | objaddress  | COO.1111.1111.1.0000000 |
      | addrorgname | RIT                     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"COO.1111.1111.1.0000000\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger mit ungültiger Coo-Adresse (Coo-Adresse ist keine Coo-ID)
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut    | Wert        |
      | userlogin   | test.regression |
      | objaddress  | TestTest    |
      | addrorgname | RIT         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Ungültige Objektadresse \"TestTest\"" zurückgegeben

  Szenario: eAkte - Schriftgutverwaltung - Ausgänge - Empfänger erstellen - Hinzufügen eines Empfänger mit ungültiger Nutzer
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "AddAddressee" abruft
      | Attribut    | Wert                    |
      | userlogin   | user.existiertNicht     |
      | objaddress  | COO.2150.9151.1.1206988 |
      | addrorgname | RIT                     |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "-1" zurückgegeben
    Und wird bei der Antwort der SOAP-Anfrage beim Attribut "errormessage" der Inhalt "Invalid login: There is no user with this login or login corresponds to the technical user" zurückgegeben