# DMS Attributes

In the following the attributes of the different resources in the DMS are described.
For each attribute the reference/key in the Fabasoft system, the german label in the UI, the property name in the V1 API
and the property name in the V2 API is given.

Format: "<C: Create, R: Read, U: Update> (Restrictions): `<property>`"

## V1

### Currently uncovered endpoints

- `PUT /accessDefinitions/{objaddress}` (missing `authinheritance`)
- `POST /proceduresFromTemplate`
- Inbox: `POST /incomingFromInbox`, `POST /objectAndImportToInbox`
- Object actions: `PUT /cancelObjects/{objaddress}`, `PUT /depositObjects/{objaddress}`, `PUT /disposalScheduleDates/{objaddress}`, `PUT /reAssignObject/{objaddress}`, `PUT /revokeDepositObjects/{objaddress}`, `PUT /setSignatureObjects/{objaddress}`
- Workflow: `PUT /startWorkflows/{objaddress}`
- Addressee: `GET /addressee/{objaddress}`, `PUT /addAddressees/{objaddress}`

### Obsolete endpoints

- Endpoints covered through multiple V2 endpoints: `POST /searchObjNames/search`, `GET/PUT /userFormsData/{objaddress}`
- Endpoints which need to be done via resource specific endpoints: `POST /files/complete`, `POST /procedures/complete`

## Aktenplaneintrag/Betreffseinheit (SubjectArea)

| Reference                                 | Label                             | V1                         | V2                  |
| ----------------------------------------- | --------------------------------- | -------------------------- | ------------------- |
| ELAKGGOV@1.1001:apentry                   | (übergeordneter Aktenplaneintrag) | C: `objaddress`            |                     |
| COOELAK@1.1001:basenr                     | Aktenplankennzeichen              | C: `basenr`                |                     |
| DEPRECONFIG@15.1001:subjareaspecreference | Ableitung                         | C: `subjareaspecreference` |                     |
| COOELAK@1.1001:shortterm                  | Kurzbezeichnung                   | C: `shortterm`             |                     |
| ELAKGOV@1.1001:subjarchiveschedule        | Transferfrist                     | C: `subjarchiveschedule`   |                     |
| ELAKGOV@1.1001:subjschedule               | Aufbewahrungsfrist                | C: `subjschedule`          |                     |
| ELAKGOV@1.1001:subjdispstate              | Aussonderungsart                  | C: `subjdispstate`         |                     |
| COOELAK@1.1001:fileaccessdefinition       | Zugriffsdefinition für Akten      | C: `fileaccessdefinition`  |                     |
|                                           | (untergeordnete Einträge/Akten)   | R: `giobjecttype`          | (separate Endpoint) |
| DEPRECONFIG@15.1001:subjareascope         | Aktenplanebene                    | U: `subjareascope`         |                     |

V1-Endpoints: `GET /apentries/{objaddress}`, `POST /apentries/search`, `PUT /subjectArea/{objaddress}`, `POST /subjectAreaUnits`, `GET /subjectAreas/{objaddress}`

## Akte (File)

| Reference                                                   | Label                           | V1                                | V2                             |
| ----------------------------------------------------------- | ------------------------------- | --------------------------------- | ------------------------------ |
| ELAKGGOV@1.1001:apentry                                     | Aktenplaneintrag                | CR: `apentry`                     | R: `aktenplaneintragId`        |
| COOELAK@1.1001:objmlname.langstring                         | Titel                           | CRU: `shortname`                  | R: `titel`                     |
| COOSYSTEM@1.1:objname                                       | Name (Übersicht)                | R: `objname`                      | R: `name`                      |
| COOELAK@1.1001:filesubj                                     | Betreff                         | CRU: `filesubj`                   | R: `betreff`                   |
| FSCTERM@1.1001:objterms.name                                | Schlagworte                     | CRU: `objterms`                   | -                              |
| FSCFOLIO@1.1001:objaccdef.name                              | Zugriffsdefinition              | CR: `accdef`                      | R: `zugriffsdefinition`        |
| DEPRECONFIG@15.1001:fileruntimefrom                         |                                 | CRU: `fileruntimefrom`            | -                              |
| DEPRECONFIG@15.1001:fileruntimetill                         |                                 | CRU: `fileruntimetill`            | -                              |
| COOELAK@1.1001:fileouobj                                    |                                 | CR: `fileouobj`                   |                                |
| CFGBAYERN@15.1400:procedureaccessdefinition                 | Zugriffsdefinition für Vorgänge | CRU: `procedureaccdef`            | R: `zugriffsdefinitionVorgang` |
| COOELAK@1.1001:filearchivetime.ELAKGOV@1.1001:offltdeadline | Transferfrist                   | U: `filearchivetimeOffltdeadline` |                                |
| COOELAK@1.1001:filelifetime.ELAKGOV@1.1001:offltdeadline    | Aufbewahrungsfrist              | U: `filelifetimeOffltdeadline`    |                                |
| COOELAK@1.1001:filelifetime.ELAKGOV@1.1001:offltdispstate   | Aussonderungsart                | U: `offltdispstate`               |                                |
| COOEALK@1.1001:attachments                                  | (untergeordnete Vorgänge)       | R: `giobjecttype`                 | (separate Endpoint)            |
| EGOVTEMPLATE@15.1001:createdfromdefinition                  | Definition für Verfahren        | C: `definition`                   | R: `dfvId`                     |
|                                                             | (DfV Daten)                     | C: `userformsdata`                | R: `weitereEigenschaften`      |

V1-Endpoints: `POST /files`, `GET/PUT /files/{objaddress}`, `POST /files/search`, `GET /subjectAreaFileObjects/{objaddress}`

## Vorgang (Procedure)

| Reference                                                   | Label                                            | V1                                | V2                         |
| ----------------------------------------------------------- | ------------------------------------------------ | --------------------------------- | -------------------------- |
| COOELAK@1.1001:referrednumber                               | Akte                                             | CR: `referrednumber`              | R: `akteId`                |
| COOELAK@1.1001:objmlname.langstring                         | Titel                                            | CRU: `shortname`                  | CR: `titel`                |
| COOSYSTEM@1.1:objname                                       | Name (Übersicht)                                 | R: `objname`                      | R: `name`                  |
| COOELAK@1.1001:filesubj                                     | Betreff                                          | CRU: `filesubj`                   | CR: `betreff`              |
| DEPRECONFIG@15.1001:procsubject                             | Hinweis                                          | -                                 | CR: `hinweis`              |
| FSCTERM@1.1001:objterms.name                                | Schlagworte                                      | CRU: `objterms`                   | -                          |
| DEPRECONFIG@15.1001:fileruntimefrom                         |                                                  | CRU: `fileruntimefrom`            | -                          |
| DEPRECONFIG@15.1001:fileruntimetill                         |                                                  | CRU: `fileruntimetill`            | -                          |
| COOELAK@1.1001:inchargeremark                               | Geschäftsgangvermerk für Prozessverantwortlichen | CRU: `procremark`                 | -                          |
| COOELAK@1.1001:filetype                                     | Original                                         | CRU: `filetype`                   | CR: `originalMedium`       |
| FSCFOLIO@1.1001:objdocstate                                 | Status                                           | R: `objdocstate`                  | R: `status`                |
| FSCFOLIO@1.1001:bostate.name                                | Bearbeitungsstatus                               | R: `bostate`                      | R: `bearbeitungsstatus`    |
| FSCFOLIO@1.1001:objaccdef.name                              | Zugriffsdefinition                               | CRU: `accdef`                     | CR: `zugriffsdefinition`   |
| COOSYSTEM@1.1:objowngroup.name                              | Organisationseinheit                             | R: `objowngroup`                  | R: `organisationseinheit`  |
| COOELAK@1.1001:filearchivetime.ELAKGOV@1.1001:offltdeadline | Transferfrist                                    | U: `filearchivetimeOffltdeadline` |                            |
| COOELAK@1.1001:filelifetime.ELAKGOV@1.1001:offltdeadline    | Aufbewahrungsfrist                               | U: `filelifetimeOffltdeadline`    |                            |
| COOELAK@1.1001:filelifetime.ELAKGOV@1.1001:offltdispstate   | Aussonderungsart                                 | U: `offltdispstate`               |                            |
| COOEALK@1.1001:attachments                                  | (untergeordnete Dokumente)                       | R: `giobjecttype`                 | (separate Endpoint)        |
| EGOVTEMPLATE@15.1001:createdfromdefinition                  | Definition für Verfahren                         | C: `definition`                   | C: `dfvId`                 |
|                                                             | (DfV Daten)                                      | C: `userformsdata`                | CR: `weitereEigenschaften` |

V1-Endpoints: `POST /procedures`, `GET/PUT /procedures/{objaddress}`, `POST /procedures/search`

## Dokument (Incoming / Outgoing / Internal)

| Reference                                          | Label                          | V1                                                                                      | V2                        |
| -------------------------------------------------- | ------------------------------ | --------------------------------------------------------------------------------------- | ------------------------- |
| COOSYSTEM@1.1:objclass.COOSYSTEM@1.1:fullreference | Objektklasse                   | -                                                                                       | R: `klasse`               |
| COOELAK@1.1001:referrednumber                      | Vorgang                        | CR (R: Incoming/Outgoing): `referrednumber`                                             | R: `vorgangId`            |
| COOELAK@1.1001:objmlname.langstring                | Titel                          | CRU (RU: Incoming/Outgoing): `shortname`                                                | R: `titel`                |
| COOSYSTEM@1.1:objname                              | Name (Übersicht)               | R (R: Incoming/Outgoing): `objname`                                                     | R: `name`                 |
| COOELAK@1.1001:filesubj                            | Betreff                        | CRU (RU: Incoming/Outgoing): `filesubj`                                                 | R: `betreff`              |
| DEPRECONFIG@15.1001:fileaddsubj                    | Hinweis                        | CRU (CRU: Incoming): `documentremarks`                                                  | R: `hinweis`              |
| COOELAK@1.1001:subfiletype.name                    | Dokumententyp                  | CR (C: Outgoing/Internal, R: Outgoing): `subfiletype`                                   | R: `dokumententyp`        |
| FSCTERM@1.1001:objterms.name                       | Schlagworte                    | CRU (RU: Incoming/Outgoing): `objterms`                                                 | -                         |
| COOELAK@1.1001:delivery                            | Datum                          | CRU (Incoming): `delivery`, C (Internal):`deliverydate`, CRU (Outgoing): `outgoingdate` | R: `datum`                |
| FSCFOLIO@1.1001:objaccdef.name                     | Zugriffsdefinition             | CR (R: Incoming/Outgoing): `accdef`                                                     | R: `zugriffsdefinition`   |
| COOEALK@1.1001:attachments                         | (untergeordnete Schriftstücke) | C, U (Incoming/Outgoing), R: `giattachmenttype`, `giobjecttype`, `gimetadatatype`       | -                         |
| EGOVTEMPLATE@15.1001:createdfromdefinition         | Definition für Verfahren       | C: `definition`                                                                         | R: `dfvId`                |
|                                                    | (DfV Daten)                    | C: `userformsdata`                                                                      | R: `weitereEigenschaften` |

V1-Endpoints: `GET /procedureObjects/{objaddress}`, `GET /readProcedureObjectsMetaData/{objaddress}`

### Eingangsdokument (Incoming)

| Reference                                 | Label                                | V1                    | V2                            |
| ----------------------------------------- | ------------------------------------ | --------------------- | ----------------------------- |
| COOELAK@1.1001:foreignnr                  | Fremdes Geschäftszeichen             | CRU: `foreignnr`      | R: `fremdesGeschaeftszeichen` |
| COOELAK@1.1001:incharge.COOWF@1.1:wfpuser |                                      | C: `useou`            |                               |
| COOELAK@1.1001:incattachments             | Alternative Beschreibung der Anlagen | CRU: `incattachments` | -                             |

V1-Endpoints: `POST /incomings`, `GET/PUT /incomings/{objaddress}`, `POST /outgoings`, `GET/PUT /outgoings/{objaddress}`, `POST /internal`

### Erledigung / Ausgang (Outgoing)

| Reference                          | Label                                | V1                      | V2                         |
| ---------------------------------- | ------------------------------------ | ----------------------- | -------------------------- |
| CFGBAYERN@15.1400:referredincoming | Bezug zu Eingangsdokument            | CRU: `referredincoming` | R: `bezugEingangsdokument` |
| COOELAK@1.1001:doctemplate         | Vorlage                              | C: `doctemplate`        | -                          |
| COOELAK@1.1001:incattachments      | Alternative Beschreibung der Anlagen | CRU: `incattachments`   | R: `anlagenBeschreibung`   |
|                                    |                                      | R: `searchalso`         | -                          |
|                                    |                                      | R: `businessapp`        | -                          |

V1-Endpoints: `POST /outgoings`, `GET/PUT /outgoings/{objaddress}`

### Internes Dokument (Internal)

| Reference                     | Label                                | V1                  | V2                       |
| ----------------------------- | ------------------------------------ | ------------------- | ------------------------ |
| COOELAK@1.1001:doctemplate    | Vorlage                              | C: `doctemplate`    | -                        |
| COOELAK@1.1001:incattachments | Alternative Beschreibung der Anlagen | C: `incattachments` | R: `anlagenBeschreibung` |

V1-Endpoints: `POST /internal`

## Schriftstück (ContentObject)

| Reference                           | Label                | V1                   | V2                     |
| ----------------------------------- | -------------------- | -------------------- | ---------------------- |
| COOELAK@1.1001:referrednumber       | Dokument             | CR: `referrednumber` | R: `dokumentId`        |
| COOSYSTEM@1.1:objname               | Name                 | CRU: `fileName`      | R: `name`              |
| COOSYSTEM@1.1:content.contextension | Datei -> Dateiendung | CRU: `fileExtention` | R: `dateiendung`       |
| COOSYSTEM@1.1:content.contcontent   | Datei -> Inhalt      | CRU: `fileContent`   | R: (separate Endpoint) |
| COOSYSTEM@1.1:content.contsize      | Datei -> Größe       | R: `fileContsize`    | R: `dateigroesse`      |
| COOELAK@1.1001:filesubj             | Betreff              | CRU: `filesubj`      | R: `betreff`           |

V1-Endpoints: `POST /contentObjects`, `GET/PUT /contentObjects/{objaddress}`, `GET /contentObjectMetaData/{objaddress}`, `GET /documentObjects/{objaddress}`, `GET /readDocumentObjectsMetaData/{objaddress}`
