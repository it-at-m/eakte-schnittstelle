#language: de
@SpeicherDaten(definition,COO.2150.8801.2.1063269)
@SpeicherDaten(definition_verfahren,COO.2150.8801.2.1200657)
@SpeicherDaten(definition_doc_eingang,COO.2150.8801.2.1200675)
@SpeicherDaten(definition_doc_ausgang,COO.2150.8801.2.1254344)
@SpeicherDaten(definition_doc_intern,COO.2150.8801.2.1254345)
@SpeicherDaten(aktenplankennzeichen,COO.2150.8801.2.114)
@SpeicherDaten(aktenplaneintrag_test,COO.2150.8801.2.1122030)
@SpeicherDaten(objadrtest,COO.2150.8801.2.1108655)
@aktuebersichlesen


  #https://confluence.muenchen.de/spaces/PGLeakte/pages/2171208263/Formular+DfV+f%C3%BCr+Regressionstests

Funktionalität: REST-EAI - Aktenübersicht Userformsdata lesen

  #/incomings post (eingang anlegen ) und get (eingang lesen)
  #//outgoings post (ausgang anlegen) und get (ausgang lesen)
  #/internal post (anlegen internes dokument)

  ##################################################################################################
  #                Erweiterte Regressionstests für Verfahrensdaten
  ##################################################################################################


  ##################################################################################################
  ###################### Regressionstests Verfahrensdaten IN der Akte ##############################
  # Akte anlegen mit Verfahrensdaten, Verfahrensdaten auslesen
  ##################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen mit Verfahrensdatan für CheckBox DropDown Verfahrensdaten wieder auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |
      | definition    | <definition>                          |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{akten_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                     |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | int             | [<intval>]                            |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | string          | [<data>]                       |

    Beispiele:
      | Formular               | data                       |  textvalue    |  intval |     cooadress               | definition    |
      | TF_Checkbox_Parteien   | PARTEI_GRUENE              |  Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_CSU                 |  CSU          |   2     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_SPD                 |  SPD          |   3     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_DIELINKE            |  Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_VOLT                |  Volt         |   5     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_FREIEWAEHLER        |  Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_CSU, PARTEI_SPD     |  CSU\nSPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_GRUENE, PARTEI_VOLT |  Grüne\nVolt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_RBS   |  Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_SOZ   |  Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_KVR   |  Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_BAU   |  Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_KOM   |  Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_MOR   |  Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_POR   |  Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_SKA   |  Stadtkämmerei                 |   18     |   {aktenplaneintrag_test}    |  {definition} |


  ################################################################################

  Szenariogrundriss:  eAkte - Positiv - Akten anlegen mit Verfahrensdate, für einem Text oder Listen, Verfahrensdaten wieder auslesen
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |
      | definition    | <definition>                          |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{akten_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                     |

    Beispiele:
      | Formular               |  data                        | textvalue                    |    cooadress               | definition    |
      | TF_Formulartitel       | neuer Formulartitel über SST | neuer Formulartitel über SST |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Elementliste1       | 01.07.2026 00:00:00       |  01.07.2026 00:00:00       |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Elementliste1 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Mehrzeilige_Eingabe        | Mehrzeilig\\r\\nist der\\r\\nText|  Mehrzeilig\\r\\nist der\\r\\nText|   {aktenplaneintrag_test}    |  {definition} |
      | TF_Elementliste2       | Ein Test mit 42          |  Ein Test mit 42         |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Elementliste2 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Optionsfeld_Dringlich | DRINGLICH_NIEDRIG | niedrig |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Optionsfeld_Dringlich | DRINGLICH_MITTEL | mittel |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Optionsfeld_Dringlich | DRINGLICH_HOCH | hoch |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Eingabedatum       | 26.09.2026         |  26.09.2026 |   {aktenplaneintrag_test}   |  {definition} |

  ##########################################################################################################
  # Regressionstests Verfahrensdaten bei Akten
  # Akte anlegen (ohne Verfahrensdaten)
  # userformdata ändern
  # userformsdata auslesen
  ##########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen ohne Verfahrensdatan später Verfahrensdaten für CheckBox anlegen Verfahrensdaten auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |
      | definition    | <definition>                          |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateUserFormsDataGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {akten_cooid}                        |

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{akten_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                     |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | int             | [<intval>]                            |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | string          | [<data>]                       |

    Beispiele:
      | Formular               | data                       |  textvalue    |  intval |     cooadress               | definition    |
      | TF_Checkbox_Parteien   | PARTEI_GRUENE              |  Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_CSU                 |  CSU          |   2     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_SPD                 |  SPD          |   3     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_DIELINKE            |  Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_VOLT                |  Volt         |   5     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_FREIEWAEHLER        |  Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_CSU, PARTEI_SPD     |  CSU\nSPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_GRUENE, PARTEI_VOLT |  Grüne\nVolt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_RBS   |  Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_SOZ   |  Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_KVR   |  Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_BAU   |  Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_KOM   |  Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_MOR   |  Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_POR   |  Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_SKA   |  Stadtkämmerei |   18     |   {aktenplaneintrag_test}    |  {definition} |

  ################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen ohne Verfahrensdatan später Verfahrensdaten für Text oder Listen für userformsdata einfügen Verfahrensdaten  auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |
      | definition    | <definition>                          |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateUserFormsDataGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {akten_cooid}                        |

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{akten_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                     |

    Beispiele:
      | Formular               |  data                        | textvalue                    |    cooadress               | definition    |
      | TF_Formulartitel       | neuer Formulartitel über SST | neuer Formulartitel über SST |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Elementliste1       | 01.07.2026 00:00:00          |  01.07.2026 00:00:00         |   {aktenplaneintrag_test}   |  {definition} |
  #    | TF_Elementliste1 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Mehrzeilige_Eingabe        | Mehrzeilig\\r\\nist der\\r\\nText|  Mehrzeilig\\r\\nist der\\r\\nText|   {aktenplaneintrag_test}    |  {definition} |
      | TF_Elementliste2       | Ein Test mit 42          |  Ein Test mit 42         |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Elementliste2 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Optionsfeld_Dringlich | DRINGLICH_NIEDRIG | niedrig |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Optionsfeld_Dringlich | DRINGLICH_MITTEL | mittel |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Optionsfeld_Dringlich | DRINGLICH_HOCH | hoch |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Eingabedatum       | 26.09.2026         |  26.09.2026 |   {aktenplaneintrag_test}   |  {definition} |


  ########################################################################################################
  ############### Regressionstests Verfahrensdaten im Vorgang, nicht in der Akte #########################
  ########################################################################################################
  # Akte anlegen ohne Verfahrensdaten, Vorgang anlegen mit Verfahrensdaten, Verfahresndaten auslesen
  #########################################################################################################
 Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen mit Verfahrensdatan für CheckBox DropDown Verfahrensdaten auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft und userformsdata benutzt
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

   Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
   Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

   #userformsdata lesen
   Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{vorgang_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
   Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
   Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
     | Attribut        | Wert                             |
     | value           | <textvalue>                      |

   Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
     | Attribut        | Wert                           |
     | int             | [<intval>]                     |

   Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
     | Attribut        | Wert                           |
     | string          | [<data>]                       |

   Beispiele:
     | Formular                       | data                         |  textvalue      |  intval |   cooadress               | definition                 | data2                         |  textvalue2      | intval2 |
     | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_GRUENE              |  V Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_PARTEI_CSU                  |  V CSU           |   2     |
     | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_CSU                 |  V CSU          |   2     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_PARTEI_GRUENE               |  V Grüne         |   1     |
     | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_SPD                 |  V SPD          |   3     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_PARTEI_DIELINKE             |  V Die Linke     |   4     |
     | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_DIELINKE            |  V Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_PARTEI_SPD                  |  V SPD           |   3     |
     | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_VOLT                |  V Volt         |   5     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_PARTEI_FREIEWAEHLER         |  V Freie Wähler  |   6     |
     | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_FREIEWAEHLER        |  V Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_PARTEI_VOLT                 |  V Volt          |   5     |
     | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_CSU, V_PARTEI_SPD     |  V CSU\nV SPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_PARTEI_GRUENE, V_PARTEI_VOLT |  V Grüne\nV Volt  |   1, 5  |
     | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_GRUENE, V_PARTEI_VOLT |  V Grüne\nV Volt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_PARTEI_CSU, V_PARTEI_SPD     |  V CSU\nV SPD     |   2, 3  |
     | TF_Dropdown_Referat_Vorgang    | V_REFERAT_RBS   |  V Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_REFERAT_SOZ            |  V Sozialreferat                 |   12     |
     | TF_Dropdown_Referat_Vorgang    | V_REFERAT_SOZ   |  V Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_REFERAT_KVR            |  V Kreisverwaltungsreferat       |   13     |
     | TF_Dropdown_Referat_Vorgang    | V_REFERAT_KVR   |  V Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_REFERAT_BAU   |  V Baureferat             |   14     |
     | TF_Dropdown_Referat_Vorgang    | V_REFERAT_BAU   |  V Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_REFERAT_KOM   |  V Kommunalreferat               |   15     |
     | TF_Dropdown_Referat_Vorgang    | V_REFERAT_KOM   |  V Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_REFERAT_MOR   |  V Mobilitätsreferat             |   16     |
     | TF_Dropdown_Referat_Vorgang    | V_REFERAT_MOR   |  V Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_REFERAT_POR   |  V Personal- und Organisationsreferat |   17     |
     | TF_Dropdown_Referat_Vorgang    | V_REFERAT_POR   |  V Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_REFERAT_RBS   |  V Referat für Bildung und Sport |   11     |
     | TF_Dropdown_Referat_Vorgang    | V_REFERAT_SKA   |  V Stadtkämmerei |   18     |   {aktenplaneintrag_test}    |  {definition_verfahren} | V_REFERAT_RBS   |  V Referat für Bildung und Sport |   11     |

  ########################################################################################################

  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen mit Verfahrensdatan für Texte oder Listen, Verfahrensdaten wieder auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft und userformsdata benutzt
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

   #userformsdata lesen
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{vorgang_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Beispiele:
      | Formular               |  data                        | textvalue                    |    cooadress               | definition    |
      | TF_Formulartitel_Vorgang         | neuer Formulartitel über SST     | neuer Formulartitel über SST      |{aktenplaneintrag_test} |  {definition_verfahren} |
      | TF_Elementliste_Vorgang          | 01.07.2026 00:00:00              |  01.07.2026 00:00:00              |{aktenplaneintrag_test} |  {definition_verfahren} |
    # | TF_Elementliste1 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Mehrzeilige_Eingabe_Vorgang   | Mehrzeilig\\r\\nist der\\r\\nText|  Mehrzeilig\\r\\nist der\\r\\nText|{aktenplaneintrag_test} |  {definition_verfahren} |
      | TF_Optionsfeld_Dringlich_Vorgang | V_DRINGLICH_NIEDRIG              | V niedrig                         |{aktenplaneintrag_test} |  {definition_verfahren} |
      | TF_Optionsfeld_Dringlich_Vorgang | V_DRINGLICH_MITTEL               | V mittel                          |{aktenplaneintrag_test} |  {definition_verfahren} |
      | TF_Optionsfeld_Dringlich_Vorgang | V_DRINGLICH_HOCH                 | V hoch                            |{aktenplaneintrag_test} |  {definition_verfahren} |

  #########################################################################################################
  # Akte anlegen ohne Verfahrensdaten, Vorgang anlegen ohne Verfahrensdaten, mit userformsdaten
  # Verfahrensdaten in Vorgang schreiben, Verfahrensdaten wieder auslesen
  #########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen ohne Verfahrensdatan, mit userformsdata Verfahrensdaten anlegen für CheckBox DropDown Verfahrensdaten wieder auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #userformsdata setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateUserFormsDataGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {vorgang_cooid}                       |

   #userformsdata lesen
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{vorgang_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | int             | [<intval>]                     |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | string          | [<data>]                       |

    Beispiele:
      | Formular                       | data                         |  textvalue      |  intval |   cooadress               | definition                 |
      | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_GRUENE              |  V Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_CSU                 |  V CSU          |   2     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_SPD                 |  V SPD          |   3     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_DIELINKE            |  V Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_VOLT                |  V Volt         |   5     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_FREIEWAEHLER        |  V Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_CSU, V_PARTEI_SPD     |  V CSU\nV SPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_GRUENE, V_PARTEI_VOLT |  V Grüne\nV Volt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Dropdown_Referat_Vorgang    | V_REFERAT_RBS   |  V Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Dropdown_Referat_Vorgang    | V_REFERAT_SOZ   |  V Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Dropdown_Referat_Vorgang    | V_REFERAT_KVR   |  V Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Dropdown_Referat_Vorgang    | V_REFERAT_BAU   |  V Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Dropdown_Referat_Vorgang    | V_REFERAT_KOM   |  V Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Dropdown_Referat_Vorgang    | V_REFERAT_MOR   |  V Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Dropdown_Referat_Vorgang    | V_REFERAT_POR   |  V Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Dropdown_Referat_Vorgang    | V_REFERAT_SKA   |  V Stadtkämmerei |   18     |   {aktenplaneintrag_test}    |  {definition_verfahren} |

  ########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen ohne Verfahrensdatan, mit userformsdata Verfahrensdaten für Texte oder Listen anlegen, mit userdaten für Verfahrensdaten auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateUserFormsDataGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {vorgang_cooid}                        |

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{vorgang_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Beispiele:
      | Formular               |  data                        | textvalue                    |    cooadress               | definition    |
      | TF_Formulartitel_Vorgang         | neuer Formulartitel über SST     | neuer Formulartitel über SST      |{aktenplaneintrag_test} |  {definition_verfahren} |
      | TF_Elementliste_Vorgang          | 01.07.2026 00:00                 |  01.07.2026 00:00                 |{aktenplaneintrag_test} |  {definition_verfahren} |
    # | TF_Elementliste1 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Mehrzeilige_Eingabe_Vorgang   | Mehrzeilig\\r\\nist der\\r\\nText|  Mehrzeilig\\r\\nist der\\r\\nText|{aktenplaneintrag_test} |  {definition_verfahren} |
      | TF_Optionsfeld_Dringlich_Vorgang | V_DRINGLICH_NIEDRIG              | V niedrig                         |{aktenplaneintrag_test} |  {definition_verfahren} |
      | TF_Optionsfeld_Dringlich_Vorgang | V_DRINGLICH_MITTEL               | V mittel                          |{aktenplaneintrag_test} |  {definition_verfahren} |
      | TF_Optionsfeld_Dringlich_Vorgang | V_DRINGLICH_HOCH                 | V hoch                            |{aktenplaneintrag_test} |  {definition_verfahren} |

  #######################################################################################################
  # hier negativtests zum vorgang
  Szenariogrundriss:  eAkte - Negativ - Akte anlegen, Vorgang anlegen mit Verfahrensdatan für CheckBox DropDown

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft und userformsdata benutzt
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "26" zurückgegeben

    Beispiele:
      | Formular                       | data        |    cooadress                  | definition              |
      | TF_Checkbox_Parteien_Vorgang   | V_PARTEI_CU |    {aktenplaneintrag_test}    |  {definition_verfahren} |
      | TF_Dropdown_Referat_Vorgang    | V_REFERAT   |    {aktenplaneintrag_test}    |  {definition_verfahren} |





  ########################################################################################################
  ############### Regressionstests Verfahrensdaten im Dokument, nicht in der Akte #########################
  ########################################################################################################
  # Akte anlegen ohne Verfahrensdaten, Vorgang anlegen ohne Verfahrensdaten, Dokumenta anlegem mit Verfahrensdaten
  #########################################################################################################
  #########################################################################################################
  # Dokument: Eingangsdokument
  #########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen Inputdokument mit Verfahrensdatan, mit userformsdata Verfahrensdaten abrufen für CheckBox DropDown Verfahrensdaten wieder auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

      #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateIncomingGI" abruft und userformsdata benutzt
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    #userformsdata lesen
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | int             | [<intval>]                     |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | string          | [<data>]                       |

    Beispiele:
      | Formular               | data                       |  textvalue    |  intval |     cooadress               | definition    |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE              |  Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU                 |  CSU          |   2     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_SPD                 |  SPD          |   3     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_DIELINKE            |  Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_VOLT                |  Volt         |   5     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_FREIEWAEHLER        |  Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU, PARTEI_SPD     |  CSU\nSPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE, PARTEI_VOLT |  Grüne\nVolt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_RBS   |  Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SOZ   |  Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KVR   |  Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_BAU   |  Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KOM   |  Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_MOR   |  Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_POR   |  Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SKA   |  Stadtkämmerei                 |   18     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |

  ########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen Inputdokument mit Verfahrensdatan, mit userformsdata Verfahrensdaten abrufen mit Texten

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

      #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

      #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateIncomingGI" abruft und userformsdata benutzt
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Beispiele:
      | Formular               |  data                        | textvalue                    |    cooadress               | definition    |
      | TF_Formulartitel_Dokument         | neuer Formulartitel über SST     | neuer Formulartitel über SST      |{aktenplaneintrag_test} |  {definition_doc_eingang} |
      | TF_Elementliste_Dokument          | 01.07.2026 00:00                 |  01.07.2026 00:00                 |{aktenplaneintrag_test} |  {definition_doc_eingang} |
    # | TF_Elementliste1 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Mehrzeilige_Eingabe_Dokument   | Mehrzeilig\\r\\nist der\\r\\nText|  Mehrzeilig\\r\\nist der\\r\\nText|{aktenplaneintrag_test} |  {definition_doc_eingang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_NIEDRIG              | niedrig                         |{aktenplaneintrag_test} |  {definition_doc_eingang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_MITTEL               | mittel                          |{aktenplaneintrag_test} |  {definition_doc_eingang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_HOCH                 | hoch                            |{aktenplaneintrag_test} |  {definition_doc_eingang} |

  ####################################################################################################################
  # Verfahrensdaten mit update userformsdata anlegen
  ####################################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen, Inputdokument ohne Verfahrensdatan, mit userformsdata Verfahrensdaten anlegen und abrufen für CheckBox DropDown Verfahrensdaten wieder auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

      #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateIncomingGI" abruft
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    #userformsdata setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateUserFormsDataGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {doc_cooid}                       |

    #userformsdata lesen
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | int             | [<intval>]                     |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | string          | [<data>]                       |

    Beispiele:
      | Formular               | data                       |  textvalue    |  intval |     cooadress               | definition    |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE              |  Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU                 |  CSU          |   2     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_SPD                 |  SPD          |   3     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_DIELINKE            |  Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_VOLT                |  Volt         |   5     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_FREIEWAEHLER        |  Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU, PARTEI_SPD     |  CSU\nSPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE, PARTEI_VOLT |  Grüne\nVolt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_RBS   |  Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SOZ   |  Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KVR   |  Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_BAU   |  Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KOM   |  Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_MOR   |  Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_POR   |  Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SKA   |  Stadtkämmerei                 |   18     |   {aktenplaneintrag_test}    |  {definition_doc_eingang} |

  ########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen Inputdokument ohne Verfahrensdatan, mit userformsdata Verfahrensdaten anlegen und abrufen mit Texten

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

      #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

      #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateIncomingGI" abruft
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    #userformsdata setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateUserFormsDataGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {doc_cooid}                       |

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Beispiele:
      | Formular               |  data                        | textvalue                    |    cooadress               | definition    |
      | TF_Formulartitel_Dokument         | neuer Formulartitel über SST     | neuer Formulartitel über SST      |{aktenplaneintrag_test} |  {definition_doc_eingang} |
      | TF_Elementliste_Dokument          | 01.07.2026 00:00                 |  01.07.2026 00:00                 |{aktenplaneintrag_test} |  {definition_doc_eingang} |
    # | TF_Elementliste1 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Mehrzeilige_Eingabe_Dokument   | Mehrzeilig\\r\\nist der\\r\\nText|  Mehrzeilig\\r\\nist der\\r\\nText|{aktenplaneintrag_test} |  {definition_doc_eingang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_NIEDRIG              | niedrig                         |{aktenplaneintrag_test} |  {definition_doc_eingang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_MITTEL               | mittel                          |{aktenplaneintrag_test} |  {definition_doc_eingang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_HOCH                 | hoch                            |{aktenplaneintrag_test} |  {definition_doc_eingang} |

  #########################################################################################################
  # Dokument: Ausgangsdokument
  #########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen, Outputdokument mit Verfahrensdatan, mit userformsdata Verfahrensdaten abrufen für CheckBox DropDown Verfahrensdaten wieder auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateOutgoingGI" abruft und userformsdata benutzt
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    #userformsdata lesen
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | int             | [<intval>]                     |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | string          | [<data>]                       |

    Beispiele:
      | Formular               | data                       |  textvalue    |  intval |     cooadress               | definition    |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE              |  Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU                 |  CSU          |   2     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_SPD                 |  SPD          |   3     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_DIELINKE            |  Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_VOLT                |  Volt         |   5     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_FREIEWAEHLER        |  Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU, PARTEI_SPD     |  CSU\nSPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE, PARTEI_VOLT |  Grüne\nVolt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_RBS   |  Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SOZ   |  Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KVR   |  Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_BAU   |  Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KOM   |  Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_MOR   |  Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_POR   |  Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SKA   |  Stadtkämmerei                 |   18     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |

  ########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen Outputdokument mit Verfahrensdatan, mit userformsdata Verfahrensdaten abrufen mit Texten

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

      #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

      #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateOutgoingGI" abruft und userformsdata benutzt
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Beispiele:
      | Formular               |  data                        | textvalue                    |    cooadress               | definition    |
      | TF_Formulartitel_Dokument         | neuer Formulartitel über SST     | neuer Formulartitel über SST      |{aktenplaneintrag_test} |  {definition_doc_ausgang} |
      | TF_Elementliste_Dokument          | 01.07.2026 00:00                 |  01.07.2026 00:00                 |{aktenplaneintrag_test} |  {definition_doc_ausgang} |
    # | TF_Elementliste1 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Mehrzeilige_Eingabe_Dokument   | Mehrzeilig\\r\\nist der\\r\\nText|  Mehrzeilig\\r\\nist der\\r\\nText|{aktenplaneintrag_test} |  {definition_doc_ausgang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_NIEDRIG              | niedrig                         |{aktenplaneintrag_test} |  {definition_doc_ausgang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_MITTEL               | mittel                          |{aktenplaneintrag_test} |  {definition_doc_ausgang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_HOCH                 | hoch                            |{aktenplaneintrag_test} |  {definition_doc_ausgang} |

  ####################################################################################################################
  # Verfahrensdaten mit update userformsdata anlegen
  ####################################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen, Outputdokument ohne Verfahrensdatan, mit userformsdata Verfahrensdaten anlegen und abrufen für CheckBox DropDown Verfahrensdaten wieder auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

      #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateOutgoingGI" abruft
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    #userformsdata setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateUserFormsDataGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {doc_cooid}                       |

    #userformsdata lesen
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | int             | [<intval>]                     |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | string          | [<data>]                       |

    Beispiele:
      | Formular               | data                       |  textvalue    |  intval |     cooadress               | definition    |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE              |  Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU                 |  CSU          |   2     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_SPD                 |  SPD          |   3     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_DIELINKE            |  Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_VOLT                |  Volt         |   5     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_FREIEWAEHLER        |  Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU, PARTEI_SPD     |  CSU\nSPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE, PARTEI_VOLT |  Grüne\nVolt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_RBS   |  Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SOZ   |  Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KVR   |  Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_BAU   |  Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KOM   |  Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_MOR   |  Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_POR   |  Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SKA   |  Stadtkämmerei                 |   18     |   {aktenplaneintrag_test}    |  {definition_doc_ausgang} |

  ########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen Outputdokument ohne Verfahrensdatan, mit userformsdata Verfahrensdaten anlegen und abrufen mit Texten

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

      #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

      #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateOutgoingGI" abruft
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                       |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    #userformsdata setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateUserFormsDataGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {doc_cooid}                           |

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Beispiele:
      | Formular               |  data                        | textvalue                    |    cooadress               | definition    |
      | TF_Formulartitel_Dokument         | neuer Formulartitel über SST     | neuer Formulartitel über SST      |{aktenplaneintrag_test} |  {definition_doc_ausgang} |
      | TF_Elementliste_Dokument          | 01.07.2026 00:00                 |  01.07.2026 00:00                 |{aktenplaneintrag_test} |  {definition_doc_ausgang} |
    # | TF_Elementliste1 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Mehrzeilige_Eingabe_Dokument   | Mehrzeilig\\r\\nist der\\r\\nText|  Mehrzeilig\\r\\nist der\\r\\nText|{aktenplaneintrag_test} |  {definition_doc_ausgang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_NIEDRIG              | niedrig                         |{aktenplaneintrag_test} |  {definition_doc_ausgang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_MITTEL               | mittel                          |{aktenplaneintrag_test} |  {definition_doc_ausgang} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_HOCH                 | hoch                            |{aktenplaneintrag_test} |  {definition_doc_ausgang} |


  #########################################################################################################
  # Dokument: Internal Documents
  #########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen, Internal Dokument mit Verfahrensdatan, mit userformsdata Verfahrensdaten abrufen für CheckBox DropDown Verfahrensdaten wieder auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateInternalGI" abruft und userformsdata benutzt
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                       |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    #userformsdata lesen
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | int             | [<intval>]                     |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | string          | [<data>]                       |

    Beispiele:
      | Formular               | data                       |  textvalue    |  intval |     cooadress               | definition    |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE              |  Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU                 |  CSU          |   2     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_SPD                 |  SPD          |   3     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_DIELINKE            |  Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_VOLT                |  Volt         |   5     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_FREIEWAEHLER        |  Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU, PARTEI_SPD     |  CSU\nSPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE, PARTEI_VOLT |  Grüne\nVolt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_RBS   |  Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SOZ   |  Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KVR   |  Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_BAU   |  Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KOM   |  Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_MOR   |  Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_POR   |  Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SKA   |  Stadtkämmerei                 |   18     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |

  ########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen Internal Dokument mit Verfahrensdatan, mit userformsdata Verfahrensdaten abrufen mit Texten

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

      #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

      #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateInternalGI" abruft und userformsdata benutzt
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                       |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Beispiele:
      | Formular               |  data                        | textvalue                    |    cooadress               | definition    |
      | TF_Formulartitel_Dokument         | neuer Formulartitel über SST     | neuer Formulartitel über SST      |{aktenplaneintrag_test} |  {definition_doc_intern} |
      | TF_Elementliste_Dokument          | 01.07.2026 00:00                 |  01.07.2026 00:00                 |{aktenplaneintrag_test} |  {definition_doc_intern} |
    # | TF_Elementliste1 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Mehrzeilige_Eingabe_Dokument   | Mehrzeilig\\r\\nist der\\r\\nText|  Mehrzeilig\\r\\nist der\\r\\nText|{aktenplaneintrag_test} |  {definition_doc_intern} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_NIEDRIG              | niedrig                         |{aktenplaneintrag_test} |  {definition_doc_intern} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_MITTEL               | mittel                          |{aktenplaneintrag_test} |  {definition_doc_intern} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_HOCH                 | hoch                            |{aktenplaneintrag_test} |  {definition_doc_intern} |

#  ####################################################################################################################
#  # Verfahrensdaten mit update userformsdata anlegen
#  ####################################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen, Internal Dokument ohne Verfahrensdatan, mit userformsdata Verfahrensdaten anlegen und abrufen für CheckBox DropDown Verfahrensdaten wieder auslesen

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

      #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateInternalGI" abruft
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    #userformsdata setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateUserFormsDataGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {doc_cooid}                       |

    #userformsdata lesen
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | int             | [<intval>]                     |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | string          | [<data>]                       |

    Beispiele:
      | Formular               | data                       |  textvalue    |  intval |     cooadress               | definition    |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE              |  Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU                 |  CSU          |   2     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_SPD                 |  SPD          |   3     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_DIELINKE            |  Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_VOLT                |  Volt         |   5     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_FREIEWAEHLER        |  Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_CSU, PARTEI_SPD     |  CSU\nSPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Checkbox_Parteien_Dokument   | PARTEI_GRUENE, PARTEI_VOLT |  Grüne\nVolt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_RBS   |  Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SOZ   |  Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KVR   |  Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_BAU   |  Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_KOM   |  Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_MOR   |  Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_POR   |  Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |
      | TF_Dropdown_Referat_Dokument    | REFERAT_SKA   |  Stadtkämmerei                 |   18     |   {aktenplaneintrag_test}    |  {definition_doc_intern} |

  ########################################################################################################
  Szenariogrundriss:  eAkte - Positiv - Akte anlegen, Vorgang anlegen Outputdokument ohne Verfahrensdatan, mit userformsdata Verfahrensdaten anlegen und abrufen mit Texten

    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert
    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    #Akte anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    #Vorgang mit Verfahrensdaten anlegen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateProcedureGI" abruft
      | Attribut        | Wert                                  |
      | referrednumber  | {akten_cooid}                         |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "vorgang_cooid" abspeichert

    #Eingangsdokument mit Verfahrensdaten setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateInternalGI" abruft
      | Attribut        | Wert                                  |
      | definition      | <definition>                          |
      | referrednumber  | {vorgang_cooid}                       |
      | shortname       | Testvorgang mit DfV - {zufallsuuid}   |
      | filesubj        | Testvorgang mit DfV - {zufallsuuid}   |
      | userlogin       | test.regression                       |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "doc_cooid" abspeichert

    #userformsdata setzen
    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "UpdateUserFormsDataGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                  |
      | userlogin     | test.regression                       |
      | objaddress    | {doc_cooid}                           |

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{doc_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                      |

    Beispiele:
      | Formular               |  data                        | textvalue                    |    cooadress               | definition    |
      | TF_Formulartitel_Dokument         | neuer Formulartitel über SST     | neuer Formulartitel über SST      |{aktenplaneintrag_test} |  {definition_doc_intern} |
      | TF_Elementliste_Dokument          | 01.07.2026 00:00                 |  01.07.2026 00:00                 |{aktenplaneintrag_test} |  {definition_doc_intern} |
    # | TF_Elementliste1 | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Mehrzeilige_Eingabe_Dokument   | Mehrzeilig\\r\\nist der\\r\\nText|  Mehrzeilig\\r\\nist der\\r\\nText|{aktenplaneintrag_test} |  {definition_doc_intern} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_NIEDRIG              | niedrig                         |{aktenplaneintrag_test} |  {definition_doc_intern} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_MITTEL               | mittel                          |{aktenplaneintrag_test} |  {definition_doc_intern} |
      | TF_Optionsfeld_Dringlich_Dokument | DRINGLICH_HOCH                 | hoch                            |{aktenplaneintrag_test} |  {definition_doc_intern} |

  ##################################################################################################
  #Regressionstests Allgemein

  Szenariogrundriss:  eAkte - Positiv - Akte mit verschiedenen Werten für CheckBox aus userformsdata anlegen
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |
      | definition    | <definition>                          |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{akten_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                     |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | int             | [<intval>]                            |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | string          | [<data>]                       |

    Beispiele:
      | Formular               | data                       |  textvalue    |  intval |     cooadress                | definition    |
      | TF_Checkbox_Parteien   | PARTEI_GRUENE              |  Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_CSU                 |  CSU          |   2     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_SPD                 |  SPD          |   3     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_DIELINKE            |  Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_VOLT                |  Volt         |   5     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_FREIEWAEHLER        |  Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_CSU, PARTEI_SPD     |  CSU\nSPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_GRUENE, PARTEI_VOLT |  Grüne\nVolt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_RBS   |  Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_SOZ   |  Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_KVR   |  Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_BAU   |  Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_KOM   |  Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_MOR   |  Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_POR   |  Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_SKA   |  Stadtkämmerei |   18     |   {aktenplaneintrag_test}    |  {definition} |

  Szenariogrundriss:  eAkte - Positiv - Akte mit verschiedenen Werten für CheckBox,Combobox aus userformsdata anlegen
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |
      | definition    | <definition>                          |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{akten_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                     |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enuminteger" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | int             | [<intval>]                            |

    Und bei der Antwort der REST-Anfrage enthält das Attribut "enumreference" einen Body mit den Elementen
      | Attribut        | Wert                           |
      | string          | [<data>]                       |

    Beispiele:
      | Formular             | data          |  textvalue        |  intval |     cooadress               | definition    |
      | TF_Checkbox_Parteien   | PARTEI_GRUENE              |  Grüne        |   1     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_CSU                 |  CSU          |   2     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_SPD                 |  SPD          |   3     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_DIELINKE            |  Die Linke    |   4     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_VOLT                |  Volt         |   5     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_FREIEWAEHLER        |  Freie Wähler |   6     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_CSU, PARTEI_SPD     |  CSU\nSPD     |   2, 3  |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Checkbox_Parteien   | PARTEI_GRUENE, PARTEI_VOLT |  Grüne\nVolt  |   1, 5  |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_RBS   |  Referat für Bildung und Sport |   11     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_SOZ   |  Sozialreferat                 |   12     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_KVR   |  Kreisverwaltungsreferat       |   13     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_BAU   |  Baureferat                    |   14     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_KOM   |  Kommunalreferat               |   15     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_MOR   |  Mobilitätsreferat             |   16     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_POR   |  Personal- und Organisationsreferat |   17     |   {aktenplaneintrag_test}    |  {definition} |
      | TF_Dropdown_Referat    | REFERAT_SKA   |  Stadtkämmerei |   18     |   {aktenplaneintrag_test}    |  {definition} |

  ###########################################################################

  Szenariogrundriss:  eAkte - Positiv - Akten mit Texten oder Listen für userformsdata Formulartitel anlegen
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    Und die userformsdata ist:
      | Attribut                   | Wert          |
      | LHMBAI_15_1700_ufreference | <Formular>    |
      | LHMBAI_15_1700_ufvalue     | <data>        |

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}      |
      | userlogin     | test.regression                       |
      | filesubj      | Testakte mit DfV - {zufallsuuid}      |
      | apentry       | <cooadress>                           |
      | definition    | <definition>                          |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{akten_cooid}" und die Referenz "<Formular>" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value           | <textvalue>                     |

    Beispiele:
      | Formular               |  data                        | textvalue                    |    cooadress               | definition    |
      | TF_Formulartitel       | neuer Formulartitel über SST | neuer Formulartitel über SST |   {aktenplaneintrag_test}   |  {definition} |
  #    | TF_Liste_von_Elementen | 01.07.2026 00:00:00          |  01.07.2026 00:00:00         |   {aktenplaneintrag_test}   |  {definition} |
  #    | TF_Liste_von_Elementen | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |  01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |   {aktenplaneintrag_test}   |  {definition} |
      | TF_Mehrzeilige_Eingabe        | Mehrzeilig\\r\\nist der\\r\\nText|  Mehrzeilig\\r\\nist der\\r\\nText|   {aktenplaneintrag_test}    |  {definition} |

# ACHTUNG: mehrere Einträge für TF_Liste_von_Elementen werden derzeit weder mit akte anlegen noch mit
  #put userforsmdata übernommen, nur der erste wert!!!!



 ########################################################################################
 # Negativtests
 ########################################################################################
  Szenario:  eAkte - Negativ - Akte ohne userformsdata anlegen
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft
      | Attribut      | Wert                                |
      | shortname     | Testakte mit DfV - {zufallsuuid}    |
      | userlogin     | test.regression                     |
      | filesubj      | Testakte mit DfV - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag_test}              |
      | definition    | {definition}                        |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert

    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{akten_cooid}" und die Referenz "TF_Checkbox_Parteien" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Und werden bei der Antwort der REST-Anfrage die folgenden Attribute und Werte zurück gegeben
      | Attribut        | Wert                           |
      | value           | null                           |

  Szenario:  eAkte - Negativ - Akte  anlegen mit falscher Referenz abfragen
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    Und die userformsdata ist:
      | Attribut                   | Wert                              |
      | LHMBAI_15_1700_ufreference | TF_Checkbox_Parteien              |
      | LHMBAI_15_1700_ufvalue     | PARTEI_SPD                        |

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}    |
      | userlogin     | test.regression                     |
      | filesubj      | Testakte mit DfV - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag_test}              |
      | definition    | {definition}                        |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert
    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{akten_cooid}" und die Referenz "Wegbeschreibung" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 32 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "In der Definition für Verfahren \"Regressionstest_DfV_Akte\" konnte keine Eigenschaft mit Referenz \"Wegbeschreibung\" ermittelt werden"

  Szenario:  eAkte - Negativ - Akte  anlegen mit falscher cooid abfragen
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{aktenplaneintrag_test}" und die Referenz "TF_Wegbeschreibung" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 5 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "Das übergebene Objekt mit der COO-Adresse \"COO.2150.8801.2.1122030\" ist ungültig, da das übergebene Objekt von der Objektklasse \"Aktenplaneintrag\" ist und dies nicht mit der/den erwarteten Objektklasse/n \"Akte/Vorgang/Eingangsdokument/Erledigung/Internes Dokument"

  Szenario:  eAkte - Negativ - Akte  anlegen mit falschem user abfragen
    Angenommen der Nutzer speichert unter der Bezeichnung "zufallsuuid" eine zufällig generierten Wert

    Und die userformsdata ist:
      | Attribut                   | Wert                              |
      | LHMBAI_15_1700_ufreference | TF_Checkbox_Parteien              |
      | LHMBAI_15_1700_ufvalue     | PARTEI_CSU                        |

    Wenn der Nutzer im DMS auf dem System "k2" die Daten für die Aktion "CreateFileGI" abruft und userformsdata benutzt
      | Attribut      | Wert                                                                                                  |
      | shortname     | Testakte mit DfV - {zufallsuuid}    |
      | userlogin     | test.regression                     |
      | filesubj      | Testakte mit DfV - {zufallsuuid}    |
      | apentry       | {aktenplaneintrag_test}              |
      | definition    | {definition}                        |

    Dann wird bei der Antwort der SOAP-Anfrage beim Attribut "status" der Inhalt "0" zurückgegeben
    Wenn der Nutzer den Wert des Attributes "objid" von der Antwort der SOAP-Schnittstelle unter der Bezeichnung "akten_cooid" abspeichert
    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{akten_cooid}" und die Referenz "Wegbeschreibung" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 400 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "status" der Inhalt 32 zurückgegeben
    Und wird bei der Antwort der REST-Anfrage im Attribut "fehlerQuelle" der Inhalt "DMS" zurückgegeben
    Und enthält bei der Antwort der REST-Anfrage das Attribut "text" den Inhalt "In der Definition für Verfahren \"Regressionstest_DfV_Akte\" konnte keine Eigenschaft mit Referenz \"Wegbeschreibung\" ermittelt werden"


  ##############################################################################################
  # Externer user um daten abzurufen
  ##############################################################################################
  Szenario:  eAkte - Positiv bereits existierende Akte abrufen (hier mit anderem user) Liste mit mehreren Elementen lesen
   #dieser Test wurde gemacht da hier mit akte anlegen derzeit nur ein eintrag in die liste funktioniert nicht mehrere
    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Angenommen der Nutzer "externer.dl.jaep" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{objadrtest}" und die Referenz "TF_Elementliste1" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
    #  | value | 01.07.2026 00:00:00\\r\\n02.07.2026 00:00:00 |
      | value | 01.07.2026 00:00\\n02.07.2026 00:00 |

  Szenario:  eAkte - Positiv bereits existierende Akte abrufen (hier mit anderem user) mehrzeiligen Text der per GUI angelegt wurde lesen
    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Angenommen der Nutzer "externer.dl.jaep" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{objadrtest}" und die Referenz "TF_Mehrzeilige_Eingabe" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value | Das hier ist eine\r\nmehrzeilige Beschreibung mit Soft-Return\r\nund mit Hard-Return |


  Szenario:  eAkte - Positiv  bereits existierende Akte abrufen (hier mit anderem user) Liste mit mehrfachauswahl lesen
  # Hier kann ich über gui eingegebene mehrfachauswahl lesen, kann aber weder mit akte anlegen noch mit
    # ----------------------------
    # Eigentlicher Test
    #----------------------------
    Angenommen der Nutzer "externer.dl.jaep" im DMS führt die Aktionen aus
    Wenn der Nutzer über die REST-EAI den Endpunkt "url.userformsdata" mit der COO-Adresse "{objadrtest}" und die Referenz "TF_Checkbox_Parteien" mit userformsdata abruft
    Dann wird bei der Antwort der REST-Anfrage der Status Code 200 zurückgegeben
    Dann werden bei der Antwort der REST-Anfrage die folgenden Attribute und mehrzeiligen Texte zurück gegeben
      | Attribut        | Wert                             |
      | value | Grüne\nDie Linke |

