#language:de

# Copyright (c): it@M - Dienstleister für Informations- und Telekommunikationstechnik
# der Landeshauptstadt München, 2024

# Aufgerufener Call: /depostiObjects/{objaddress}

@SpeicherDaten(aktenplaneintrag,COO.2150.8801.2.1122030)
#@SpeicherDaten(organisationseinheit,COO.2150.9150.1.3359)

@za_setzen
Funktionalität: REST EAI - z.A. - Setzen
  Mithilfe dieses Calls können Objekte (Akten oder Vorgänge) auf z.A. gesetzt werden

  #---------------------------------------------------------------------------------------------------------------------
  # Erfolgreiche Calls
  #---------------------------------------------------------------------------------------------------------------------

  # zA bei Vorgang setzen
  # Akte ohne Vorgängen z.A. aufheben
  # Akte mit z.A. gesetztem Vorgang auf z.A. setzen
  # Akte mit z.A. gesetzten und nicht z.A. gesetzten Vorgängen auf z.A. setzen
  # Akte mit zwei z.A. gesetzten Vorgängen auf z.A. setzen

  #  DepositObjectGI
  #  RevokeDepositObjectGI
 # url.za.setzen=/depositObjects/<cooid>
  # url.za.aufheben=/revokeDepositObjects/<cooid>

  ##################################################################################################
  ###################### Regressionstests Akte z A setzen ##############################
  # Akte anlegen z A setzen
  ##################################################################################################
  Szenario:  eAkte - Positiv - Akte anlegen, z A setzen
    #Fragen: wie sehe ich das Akte/Vorgang za gesezt wurde

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                  |
      | shortname     | Testakte Test z.A. - {zufallsuuid}    |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte Test z.A. - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert
    Wenn der Nutzer den Wert des Attributes "objname" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "name" abspeichert

    Wenn der Nutzer über die REST-EAI den Endpunkt "url.za.setzen" mit der COO-Adresse "{akten_cooid}" setzt
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | objname         | {name}                           |

  ################################################################################
  ###################### Regressionstests Akte z A setzen ##############################
  # Akte anlegen z A setzen, z A nochmal setzen Fehlermeldung überprüfen
  ##################################################################################################
  Szenario:  eAkte - Negativ - Akte anlegen, z A setzen nochmal z A setzen Fehlermeldung

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                  |
      | shortname     | Testakte Test z.A. - {zufallsuuid}    |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte Test z.A. - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert
    Wenn der Nutzer den Wert des Attributes "objname" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "name" abspeichert

    # Hier per SOAP weil zweimal hinereinander REST geht nicht
    # zA setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {akten_cooid}                         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    # zA setzen
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.za.setzen" mit der COO-Adresse "{akten_cooid}" setzt
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 14 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"{akten_cooid}\" ist abgeschlossen."

  ################################################################################

  ###################### Regressionstests Akte z A setzen ##############################
  # - Akte anlegen, z A setzen   z A freigeben z A setzen
  #######################################################################################
  Szenario:  eAkte - Positiv - Akte anlegen, z A setzen, zA freigeben, zA setzen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                  |
      | shortname     | Testakte Test z.A. - {zufallsuuid}    |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte Test z.A. - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert
    Wenn der Nutzer den Wert des Attributes "objname" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "name" abspeichert

    # Hier per SOAP weil zweimal hinereinander REST geht nicht
    # zA setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {akten_cooid}                         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    # zA aufheben
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.za.aufheben" mit der COO-Adresse "{akten_cooid}" setzt
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | objname         | {name}                           |

    # zA setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {akten_cooid}                         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

  ################################################################################
  ###################### Regressionstests Akte z A setzen ##############################
  # - Akte anlegen, z A setzen z A freigenben z A freigeben Fehlermeldung
  #######################################################################################
  Szenario:  eAkte - Negativ - Akte anlegen, z A setzen, zA freigeben, zA freigeben

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                  |
      | shortname     | Testakte Test z.A. - {zufallsuuid}    |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte Test z.A. - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert
    Wenn der Nutzer den Wert des Attributes "objname" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "name" abspeichert

    # Hier per SOAP weil zweimal hinereinander REST geht nicht
    # zA setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {akten_cooid}                         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    # Hier per SOAP weil zweimal hinereinander REST geht nicht
    # zA setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "RevokeDepositObjectGI" abruft
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {akten_cooid}                         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    # zA aufheben
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.za.aufheben" mit der COO-Adresse "{akten_cooid}" setzt
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 15 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
  #  Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"{akten_cooid}\" ist abgeschlossen."
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Die übergebene Akte mit der COO-Adresse \"{akten_cooid}\" ist nicht z.A. geschrieben bzw. noch gültig."

    ###############################################################################################

  ###################### Regressionstests Akte z A setzen ##############################
  # Akte anlegen, Vorgang anlegen, zA Vorgang anlegen, zA Vorgang anlegen, Fehlermeldung
  #######################################################################################
  Szenario:  eAkte - Negativ - Akte anlegen, Vorgang anlegen, Vorgang z A setzen nochmal z A setzen Fehlermeldung

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                  |
      | shortname     | Testakte Test z.A. - {zufallsuuid}    |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte Test z.A. - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert
    Wenn der Nutzer den Wert des Attributes "objname" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "name" abspeichert

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #zA setzten Vorgang per SOAP
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {vorgang_cooid}                         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    # zA setzen Vorgang
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.za.setzen" mit der COO-Adresse "{vorgang_cooid}" setzt
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 14 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"{vorgang_cooid}\" ist abgeschlossen."

    #zA setzten Akte per SOAP
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {akten_cooid}                         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

  ################################################################################

  ###################### Regressionstests Akte z A setzen ##############################
  # Akte anlegen, Vorgang anlegen, za setzen,za setzten fehlermeldung
  #######################################################################################
  Szenario:  eAkte - Negativ - Akte anlegen, Vorgang anlegen, Vorgang z A setzen nochmal z A setzen Fehlermeldung

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                  |
      | shortname     | Testakte Test z.A. - {zufallsuuid}    |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte Test z.A. - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert
    Wenn der Nutzer den Wert des Attributes "objname" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "name" abspeichert

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #zA setzten Vorgang per SOAP
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {vorgang_cooid}                         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    # zA setzen Vorgang
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.za.setzen" mit der COO-Adresse "{vorgang_cooid}" setzt
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 14 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"{vorgang_cooid}\" ist abgeschlossen."

    #zA setzten Akte per SOAP
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {akten_cooid}                         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

  ################################################################################

  ###################### Regressionstests Akte z A setzen ##############################
 # Akte anlegen, z A setzen Vorgang anlegen fehlermeldung za freigeben vorgang anlegen za setzen
  #######################################################################################
  #geht nicht wie erwartet
  Szenario:  eAkte - Negativ - Akte anlegen, zA setzen, Vorgang anlegen,  Fehlermeldung

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                  |
      | shortname     | Testakte Test z.A. - {zufallsuuid}    |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte Test z.A. - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert
    Wenn der Nutzer den Wert des Attributes "objname" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "name" abspeichert

    # zA setzen Akte
     #zA setzten Vorgang per SOAP
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {akten_cooid}                         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert


    # zA setzen Vorgang
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.za.setzen" mit der COO-Adresse "{akten_cooid}" setzt
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 14 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"{akten_cooid}\" ist abgeschlossen."

   # #zA setzten Akte per SOAP
   # Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
   #   | Attribut      | Wert                                  |
   #   | userlogin     | test.regression                       |
   #   | objaddress    | {akten_cooid}                         |
   # Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

  ################################################################################

  ###################### Regressionstests Akte z A setzen ##############################
  # Akte anlegen, Vorgang anlegen, Akte za setzen, Vorgang za setzten fehlermeldung
  #######################################################################################
  Szenario:  eAkte - Negativ - Akte anlegen, Vorgang anlegen, Akte z A setzen, Vorgang z A setzen Fehlermeldung

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                  |
      | shortname     | Testakte Test z.A. - {zufallsuuid}    |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte Test z.A. - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert
    Wenn der Nutzer den Wert des Attributes "objname" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "name" abspeichert

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #zA setzten Akte per SOAP
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "DepositObjectGI" abruft
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {akten_cooid}                         |
    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben

    # zA setzen Vorgang
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.za.setzen" mit der COO-Adresse "{vorgang_cooid}" setzt
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 14 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"{vorgang_cooid}\" ist abgeschlossen."
######################################################################################################

  ###################### Regressionstests Akte z A setzen ##############################
  # Akte anlegen, Vorgang anlegen, Akte za setzen, Vorgang za setzten fehlermeldung
  #######################################################################################
  Szenario:  eAkte - Negativ - Akte anlegen, Vorgang anlegen, Akte z A setzen, Vorgang ändern Fehlermeldung

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                  |
      | shortname     | Testakte Test z.A. - {zufallsuuid}    |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte Test z.A. - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag}                    |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert
    Wenn der Nutzer den Wert des Attributes "objname" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "name" abspeichert

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    # zA setzen Vorgang
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.za.setzen" mit der COO-Adresse "{akten_cooid}" setzt
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben

    #Vorgang anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | objaddress      | {vorgang_cooid}                         |
      | shortname       | Neuer Testname   |
      | filesubj        | Auch Neu   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

  ######################################################################################################
