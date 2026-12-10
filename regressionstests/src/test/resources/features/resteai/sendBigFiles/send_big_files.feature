#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2026

@SpeicherDaten(aktenplaneintrag,COO.2150.8801.2.1122030)

@send_big_files
Funktionalität: REST EAI - send big files
  Hier wird getested ob es möglich ist files die größer als 500 MB sind hochzuladen.

  ##################################################################################################
  ###################### Regressionstests files größer 500 MB hochladen ############################
  #################################################################################################

  # Akte anlegen, Vorgang anlegen, Eingang anlegen mt großem File
  ##################################################################################################
  Szenario:  eAkte - Positiv - Akte anlegen, Vorgang anlegen, Eingang mit grossem File anlegen

#  Gegeben ist die Datei mit der Größe 500 MB wird erzeugt unter dem Namen "testfile.pdf"
#    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.eingaenge" und dem File "testfile.pdf" die Daten anlegt
#      | Attribut  | Wert          |
#      | shortname | Testautomatisierung - REST EAI |
#      | filesubj  | Testeingangsdokument            |

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang - {zufallsuuid}           |
      | filesubj        | Testvorgang - {zufallsuuid}           |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

  # Eingang anlegen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.eingaenge" und dem File "Test_520MB.dat" die Daten anlegt
      | Attribut        | Wert                          |
      | shortname       | <Testeingang - {zufallsuuid}> |
      | filesubj        |  <Testeingang - {zufallsuuid}>|
      | referrednumber  | {vorgang_cooid}               |

    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
#    ##################################################################################################

  # Akte anlegen, Vorgang anlegen, Eingang anlegen, Eingang großes File hinzufügen
  ##################################################################################################
  Szenario:  eAkte - Positiv - Akte anlegen, Vorgang anlegen, Eingang mit anlegen, Eingang grosses File hinzufügen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang - {zufallsuuid}           |
      | filesubj        | Testvorgang - {zufallsuuid}           |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

      #Eingangsdokument anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateIncomingGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {vorgang_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "incoming" abspeichert

    # Eingang ändern:
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.eingaenge.obj" mit der COO "{incoming}" und dem File "Test_520MB.dat" die Daten bearbeitet
      | Attribut        | Wert                          |
      | shortname       | <Testeingang - {zufallsuuid}> |
      | filesubj        |  <Testeingang - {zufallsuuid}>|

    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
#  ##################################################################################################
  ##################################################################################################
  # Akte anlegen, Vorgang anlegen, Eingang anlegen, Schriftstück mit grossem file anlegen
  ##################################################################################################
  Szenario:  eAkte - Positiv - Akte anlegen, Vorgang anlegen, Eingang anlegen, Schriftstück mit großem File anlegen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang - {zufallsuuid}           |
      | filesubj        | Testvorgang - {zufallsuuid}           |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

      #Eingangsdokument anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateIncomingGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {vorgang_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "incoming" abspeichert

    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.schriftstuecke.anlegen" und dem File "Test_520MB.dat" die Daten anlegt
      | Attribut        | Wert                          |
      | referrednumber  | {incoming}                    |

    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben

    #Eingangsdokument lesen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "ReadIncomingGI" abruft
      | Attribut        | Wert                                  |
      | objaddress  | {incoming}                         |
    #  | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
    #  | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
  #  Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "incoming" abspeichert

  ##################################################################################################
  # Akte anlegen, Vorgang anlegen, Ausgang mit grossem File anlegen
  ##################################################################################################
  Szenario:  eAkte - Positiv - Akte anlegen, Vorgang anlegen, Ausgang mit grossem File anlegen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang - {zufallsuuid}           |
      | filesubj        | Testvorgang - {zufallsuuid}           |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

  # Ausgang anlegen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.ausgaenge" und dem File "Test_520MB.dat" die Daten anlegt
      | Attribut        | Wert                          |
      | shortname       | <Testeingang - {zufallsuuid}> |
      | filesubj        |  <Testeingang - {zufallsuuid}>|
      | referrednumber  | {vorgang_cooid}               |

    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    ##################################################################################################

##################################################################################################
  # Akte anlegen, Vorgang anlegen, Ausgang anlegen, Schriftstück mit grossem file anlegen
  ##################################################################################################
  Szenario:  eAkte - Positiv - Akte anlegen, Vorgang anlegen, Ausgang anlegen, Schriftstück mit großem File anlegen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang - {zufallsuuid}           |
      | filesubj        | Testvorgang - {zufallsuuid}           |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

      #Eingangsdokument anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateOutgoingGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {vorgang_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "incoming" abspeichert

    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.schriftstuecke.anlegen" und dem File "Test_520MB.dat" die Daten anlegt
      | Attribut        | Wert                          |
      | referrednumber  | {incoming}                    |

    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben


  ##################################################################################################
  ##################################################################################################
  # Akte anlegen, Vorgang anlegen, Internal mit grossem File anlegen
  ##################################################################################################
  Szenario:  eAkte - Positiv - Akte anlegen, Vorgang anlegen, Internal mit grossem File anlegen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang - {zufallsuuid}           |
      | filesubj        | Testvorgang - {zufallsuuid}           |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

  # Ausgang anlegen
    Wenn der Nutzer über die REST-EAI über den Endpunkt "url.intern" und dem File "Test_520MB.dat" die Daten anlegt
      | Attribut        | Wert                          |
      | shortname       | <Testeingang - {zufallsuuid}> |
      | filesubj        |  <Testeingang - {zufallsuuid}>|
      | referrednumber  | {vorgang_cooid}               |

    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    ##################################################################################################