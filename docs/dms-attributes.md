# DMS Attributes

In the following the attributes of the different resources in the DMS are described.
For each attribute the reference/key in the Fabasoft system, the german label in the UI, the property name in the V1 API
and the property name in the V2 API is given.

## Aktenplaneintrag/Betreffseinheit (SubjectArea)

| Reference                                 | Label                             | V1  | V1                    | V2  |
| ----------------------------------------- | --------------------------------- | --- | --------------------- | --- |
| ELAKGGOV@1.1001:apentry                   | (übergeordneter Aktenplaneintrag) | C   | objaddress            |     |
| COOELAK@1.1001:basenr                     | Aktenplankennzeichen              | C   | basenr                |     |
| DEPRECONFIG@15.1001:subjareaspecreference | Ableitung                         | C   | subjareaspecreference |     |
| COOELAK@1.1001:shortterm                  | Kurzbezeichnung                   | C   | shortterm             |     |
| ELAKGOV@1.1001:subjarchiveschedule        | Transferfrist                     | C   | subjarchiveschedule   |     |
| ELAKGOV@1.1001:subjschedule               | Aufbewahrungsfrist                | C   | subjschedule          |     |
| ELAKGOV@1.1001:subjdispstate              | Aussonderungsart                  | C   | subjdispstate         |     |
| COOELAK@1.1001:fileaccessdefinition       | Zugriffsdefinition für Akten      | C   | fileaccessdefinition  |     |
|                                           | (untergeordnete Einträge/Akten)   | R   | giobjecttype          |     |
|                                           | Aktenplaneintragstyp              | U   | subjareascope         |     |

## Akte (File)

| Reference                                   | Label                           | V1  | V1                           | V2                        |
| ------------------------------------------- | ------------------------------- | --- | ---------------------------- | ------------------------- |
| ELAKGGOV@1.1001:apentry                     | Aktenplaneintrag                | CR  | apentry                      | aktenplaneintragId        |
| COOELAK@1.1001:objmlname.langstring         | Titel                           | CRU | shortname                    | titel                     |
| COOSYSTEM@1.1:objname                       | Name (Übersicht)                | R   | objname                      | name                      |
| COOELAK@1.1001:filesubj                     | Betreff                         | CRU | filesubj                     | betreff                   |
| FSCTERM@1.1001:objterms.name                | Schlagworte                     | CRU | objterms                     | -                         |
| FSCFOLIO@1.1001:objaccdef.name              | Zugriffsdefinition              | CR  | accdef                       | zugriffsdefinition        |
| DEPRECONFIG@15.1001:fileruntimefrom         |                                 | CRU | fileruntimefrom              | -                         |
| DEPRECONFIG@15.1001:fileruntimetill         |                                 | CRU | fileruntimetill              | -                         |
| COOELAK@1.1001:fileouobj                    |                                 | CR  | fileouobj                    |                           |
| CFGBAYERN@15.1400:procedureaccessdefinition | Zugriffsdefinition für Vorgänge | CRU | procedureaccdef              | zugriffsdefinitionVorgang |
|                                             | Transferfrist                   | U   | filearchivetimeOffltdeadline | -                         |
|                                             | Aufbewahrungsfrist              | U   | filelifetimeOffltdeadline    | -                         |
|                                             | Aussonderungsart                | U   | offltdispstate               | -                         |
| COOEALK@1.1001:attachments                  | (untergeordnete Vorgänge)       | R   | giobjecttype                 | -                         |
| EGOVTEMPLATE@15.1001:createdfromdefinition  | Definition für Verfahren        | C   | definition                   | dfvId                     |
|                                             | (DfV Daten)                     | C   | userformsdata                | weitereEigenschaften      |

## Vorgang (Procedure)

| Reference                                  | Label                                            | V1  | V1                           | V2                   |
| ------------------------------------------ | ------------------------------------------------ | --- | ---------------------------- | -------------------- |
| COOELAK@1.1001:referrednumber              | Akte                                             | CR  | referrednumber               | akteId               |
| COOELAK@1.1001:objmlname.langstring        | Titel                                            | CRU | shortname                    | titel                |
| COOSYSTEM@1.1:objname                      | Name (Übersicht)                                 | R   | objname                      | name                 |
| COOELAK@1.1001:filesubj                    | Betreff                                          | CRU | filesubj                     | betreff              |
| DEPRECONFIG@15.1001:procsubject            | Hinweis                                          | -   | -                            | hinweis              |
| FSCTERM@1.1001:objterms.name               | Schlagworte                                      | CRU | objterms                     | -                    |
| DEPRECONFIG@15.1001:fileruntimefrom        |                                                  | CRU | fileruntimefrom              | -                    |
| DEPRECONFIG@15.1001:fileruntimetill        |                                                  | CRU | fileruntimetill              | -                    |
| COOELAK@1.1001:inchargeremark              | Geschäftsgangvermerk für Prozessverantwortlichen | CRU | procremark                   | -                    |
| COOELAK@1.1001:filetype                    | Original                                         | CRU | filetype                     | originalMedium       |
| FSCFOLIO@1.1001:objdocstate                | Status                                           | R   | objdocstate                  | status               |
| FSCFOLIO@1.1001:bostate.name               | Bearbeitungsstatus                               | R   | bostate                      | bearbeitungsstatus   |
| FSCFOLIO@1.1001:objaccdef.name             | Zugriffsdefinition                               | CRU | accdef                       | zugriffsdefinition   |
| COOSYSTEM@1.1:objowngroup.name             | Organisationseinheit                             | R   | objowngroup                  | organisationseinheit |
|                                            | Transferfrist                                    | U   | filearchivetimeOffltdeadline | -                    |
|                                            | Aufbewahrungsfrist                               | U   | filelifetimeOffltdeadline    | -                    |
|                                            | Aussonderungsart                                 | U   | offltdispstate               | -                    |
| COOEALK@1.1001:attachments                 | (untergeordnete Dokumente)                       | R   | giobjecttype                 | -                    |
| EGOVTEMPLATE@15.1001:createdfromdefinition | Definition für Verfahren                         | C   | definition                   | dfvId                |
|                                            | (DfV Daten)                                      | C   | userformsdata                | weitereEigenschaften |

## Dokument (Incoming / Outgoing / Internal)

| Reference                                          | Label                          | V1  | V1 (Operations restrictions in parentheses)                                            | V2                   |
| -------------------------------------------------- | ------------------------------ | --- | -------------------------------------------------------------------------------------- | -------------------- |
| COOSYSTEM@1.1:objclass.COOSYSTEM@1.1:fullreference | Objektklasse                   | -   | -                                                                                      | klasse               |
| COOELAK@1.1001:referrednumber                      | Vorgang                        | CR  | referrednumber (R: Incoming/Outgoing)                                                  | vorgangId            |
| COOELAK@1.1001:objmlname.langstring                | Titel                          | CRU | shortname (RU: Incoming/Outgoing)                                                      | titel                |
| COOSYSTEM@1.1:objname                              | Name (Übersicht)               | R   | objname (R: Incoming/Outgoing)                                                         | name                 |
| COOELAK@1.1001:filesubj                            | Betreff                        | CRU | filesubj (RU: Incoming/Outgoing)                                                       | betreff              |
| DEPRECONFIG@15.1001:fileaddsubj                    | Hinweis                        | CRU | documentremarks (CRU: Incoming)                                                        | hinweis              |
| COOELAK@1.1001:subfiletype.name                    | Dokumententyp                  | CR  | subfiletype (C: Outgoing/Internal, R: Outgoing)                                        | dokumententyp        |
| FSCTERM@1.1001:objterms.name                       | Schlagworte                    | CRU | objterms (RU: Incoming/Outgoing)                                                       | -                    |
| COOELAK@1.1001:delivery                            | Datum                          | CRU | delivery (CRU: Incoming), deliverydate (C: Internal), outgoingdate (CRU: Outgoing)     | datum                |
| FSCFOLIO@1.1001:objaccdef.name                     | Zugriffsdefinition             | CR  | accdef (R: Incoming/Outgoing)                                                          | zugriffsdefinition   |
| COOEALK@1.1001:attachments                         | (untergeordnete Schriftstücke) | CRU | giattachmenttype (C: all; U: Incoming/Outgoing), gimetadatatype (R: Incoming/Outgoing) | -                    |
| EGOVTEMPLATE@15.1001:createdfromdefinition         | Definition für Verfahren       | C   | definition                                                                             | dfvId                |
|                                                    | (DfV Daten)                    | C   | userformsdata                                                                          | weitereEigenschaften |

### Eingangsdokument (Incoming)

| Reference                                 | Label                                | V1  | V1               | V2                       |
| ----------------------------------------- | ------------------------------------ | --- | ---------------- | ------------------------ |
| COOELAK@1.1001:foreignnr                  | Fremdes Geschäftszeichen             | CRU | foreignnr        | fremdesGeschaeftszeichen |
| COOELAK@1.1001:incharge.COOWF@1.1:wfpuser |                                      | C   | useou            |                          |
|                                           | Betreffs der mitgesendeten Dokumente | C   | documentFilesubj | -                        |
| COOELAK@1.1001:incattachments             | Alternative Beschreibung der Anlagen | CRU | incattachments   | -                        |

### Erledigung / Ausgang (Outgoing)

| Reference                          | Label                                | V1  | V1               | V2                    |
| ---------------------------------- | ------------------------------------ | --- | ---------------- | --------------------- |
| CFGBAYERN@15.1400:referredincoming | Bezug zu Eingangsdokument            | CRU | referredincoming | bezugEingangsdokument |
| COOELAK@1.1001:doctemplate         | Vorlage                              | C   | doctemplate      | -                     |
| COOELAK@1.1001:incattachments      | Alternative Beschreibung der Anlagen | CRU | incattachments   | anlagenBeschreibung   |
|                                    |                                      | R   | searchalso       | -                     |
|                                    |                                      | R   | businessapp      | -                     |

### Internes Dokument (Internal)

| Reference                     | Label                                | V1  | V1             | V2                  |
| ----------------------------- | ------------------------------------ | --- | -------------- | ------------------- |
| COOELAK@1.1001:doctemplate    | Vorlage                              | C   | doctemplate    | -                   |
| COOELAK@1.1001:incattachments | Alternative Beschreibung der Anlagen | C   | incattachments | anlagenBeschreibung |

## Schriftstück (ContentObject)

| Reference                           | Label                | V1  | V1             | V2                  |
| ----------------------------------- | -------------------- | --- | -------------- | ------------------- |
| COOELAK@1.1001:referrednumber       | Dokument             | CR  | referrednumber | dokumentId          |
| COOSYSTEM@1.1:objname               | Name                 | CRU | fileName       | name                |
| COOSYSTEM@1.1:content.contextension | Datei -> Dateiendung | CRU | fileExtention  | dateiendung         |
| COOSYSTEM@1.1:content.contcontent   | Datei -> Inhalt      | CRU | fileContent    | (separate Endpoint) |
| COOSYSTEM@1.1:content.contsize      | Datei -> Größe       | R   | fileContsize   | dateigroesse        |
| COOELAK@1.1001:filesubj             | Betreff              | CRU | filesubj       | betreff             |
