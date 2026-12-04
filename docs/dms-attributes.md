# DMS Attributes

In the following the attributes of the different resources in the DMS are described.
For each attribute the reference/key in the Fabasoft system, the german label in the UI, the property name in the V1 API
and the property name in the V2 API is given.

Format: "<C: Create, R: Read, U: Update> (Restrictions): `<property>`"

## V1

### Currently uncovered endpoints

- `POST /proceduresFromTemplate`
- Postkorb (Inbox): `POST /incomingFromInbox`, `POST /objectAndImportToInbox`
- Arbeitsvorrat
- Unterschrift (Signature): `PUT /cancelObjects/{objaddress}`, `PUT /depositObjects/{objaddress}`, `PUT /disposalScheduleDates/{objaddress}`, `PUT /reAssignObject/{objaddress}`, `PUT /revokeDepositObjects/{objaddress}`, `PUT /setSignatureObjects/{objaddress}`
- Laufweg (Workflow): `PUT /startWorkflows/{objaddress}`
- Adressen (Addressee): `GET /addressee/{objaddress}`, `PUT /addAddressees/{objaddress}`

### Obsolete endpoints

Endpoints covered through multiple V2 endpoints: `POST /searchObjNames/search`, `GET/PUT /userFormsData/{objaddress}`, `POST /files/complete`, `POST /procedures/complete`

Will not be implemented: `PUT /accessDefinitions/{objaddress}` (property `authinheritance`)

## Aktenplaneintrag/Betreffseinheit (SubjectArea)

C: Only for Betreffseinheit

| Reference                                 | Label                             | V1                         | V2                     |
|-------------------------------------------|-----------------------------------|----------------------------|------------------------|
| ELAKGGOV@1.1001:apentry                   | (übergeordneter Aktenplaneintrag) | C: `objaddress`            | R                      |
| COOELAK@1.1001:basenr                     | Aktenplankennzeichen              | C: `basenr`                | CRU                    |
| DEPRECONFIG@15.1001:subjareaspecreference | Ableitung                         | C: `subjareaspecreference` | CRU                    |
| COOELAK@1.1001:shortterm                  | Kurzbezeichnung                   | C: `shortterm`             | CRU                    |
| ELAKGOV@1.1001:subjarchiveschedule        | Transferfrist                     | C: `subjarchiveschedule`   | CRU                    |
| ELAKGOV@1.1001:subjschedule               | Aufbewahrungsfrist                | C: `subjschedule`          | CRU                    |
| ELAKGOV@1.1001:subjdispstate              | Aussonderungsart                  | C: `subjdispstate`         | CRU                    |
| COOELAK@1.1001:fileaccessdefinition       | Zugriffsdefinition für Akten      | C: `fileaccessdefinition`  | CRU                    |
|                                           | (untergeordnete Einträge/Akten)   | R: `giobjecttype`          | (subresource Endpoint) |
| DEPRECONFIG@15.1001:subjareascope         | Aktenplanebene                    | U: `subjareascope`         | CR                     |

V1-Endpoints: `GET /apentries/{objaddress}`, `POST /apentries/search`, `PUT /subjectArea/{objaddress}`, `POST /subjectAreaUnits`, `GET /subjectAreas/{objaddress}`

## Akte (File)

| Reference                                                   | Label                              | V1                                | V2                               |
|-------------------------------------------------------------|------------------------------------|-----------------------------------|----------------------------------|
| ELAKGGOV@1.1001:apentry                                     | Aktenplaneintrag                   | CR: `apentry`                     | R: `aktenplaneintragId`          |
| COOELAK@1.1001:objmlname.langstring                         | Titel                              | CRU: `shortname`                  | CRU: `titel`                     |
| COOSYSTEM@1.1:objname                                       | Name (Übersicht)                   | R: `objname`                      | R: `name`                        |
| COOELAK@1.1001:filesubj                                     | Betreff                            | CRU: `filesubj`                   | CRU: `betreff`                   |
| FSCTERM@1.1001:objterms.name                                | Schlagworte                        | CRU: `objterms`                   | -                                |
| FSCFOLIO@1.1001:objaccdef.name                              | Zugriffsdefinition                 | CR: `accdef`                      | CRU: `zugriffsdefinition`        |
| DEPRECONFIG@15.1001:fileruntimefrom                         | Laufzeitbeginn                     | CRU: `fileruntimefrom`            | -                                |
| DEPRECONFIG@15.1001:fileruntimetill                         | Laufzeitende                       | CRU: `fileruntimetill`            | -                                |
| COOELAK@1.1001:fileouobj                                    | Aktenführende Organisationseinheit | CR: `fileouobj`                   | -                                |
| CFGBAYERN@15.1400:procedureaccessdefinition                 | Zugriffsdefinition für Vorgänge    | CRU: `procedureaccdef`            | CRU: `zugriffsdefinitionVorgang` |
| COOELAK@1.1001:filearchivetime.ELAKGOV@1.1001:offltdeadline | Transferfrist                      | U: `filearchivetimeOffltdeadline` | -                                |
| COOELAK@1.1001:filelifetime.ELAKGOV@1.1001:offltdeadline    | Aufbewahrungsfrist                 | U: `filelifetimeOffltdeadline`    |                                  |
| COOELAK@1.1001:filelifetime.ELAKGOV@1.1001:offltdispstate   | Aussonderungsart                   | U: `offltdispstate`               |                                  |
| COOEALK@1.1001:attachments                                  | (untergeordnete Vorgänge)          | R: `giobjecttype`                 | (subresource Endpoint)           |
| EGOVTEMPLATE@15.1001:createdfromdefinition                  | Definition für Verfahren           | C: `definition`                   | C: `dfvId`                       |
|                                                             | (DfV Daten)                        | C: `userformsdata`                | CRU: `weitereEigenschaften`      |

V1-Endpoints: `POST /files`, `GET/PUT /files/{objaddress}`, `POST /files/search`, `GET /subjectAreaFileObjects/{objaddress}`

## Vorgang (Procedure)

| Reference                                                   | Label                                            | V1                                | V2                          |
|-------------------------------------------------------------|--------------------------------------------------|-----------------------------------|-----------------------------|
| COOELAK@1.1001:referrednumber                               | Akte                                             | CR: `referrednumber`              | R: `akteId`                 |
| COOELAK@1.1001:objmlname.langstring                         | Titel                                            | CRU: `shortname`                  | CRU: `titel`                |
| COOSYSTEM@1.1:objname                                       | Name (Übersicht)                                 | R: `objname`                      | R: `name`                   |
| COOELAK@1.1001:filesubj                                     | Betreff                                          | CRU: `filesubj`                   | CRU: `betreff`              |
| DEPRECONFIG@15.1001:procsubject                             | Hinweis                                          | -                                 | CRU: `hinweis`              |
| FSCTERM@1.1001:objterms.name                                | Schlagworte                                      | CRU: `objterms`                   | -                           |
| DEPRECONFIG@15.1001:fileruntimefrom                         | Laufzeitbeginn                                   | CRU: `fileruntimefrom`            | -                           |
| DEPRECONFIG@15.1001:fileruntimetill                         | Laufzeitende                                     | CRU: `fileruntimetill`            | -                           |
| COOELAK@1.1001:inchargeremark                               | Geschäftsgangvermerk für Prozessverantwortlichen | CRU: `procremark`                 | (Laufweg Endpoint?)         |
| COOELAK@1.1001:filetype                                     | Original                                         | CRU: `filetype`                   | CRU: `originalMedium`       |
| FSCFOLIO@1.1001:objdocstate                                 | Status                                           | R: `objdocstate`                  | R: `status`                 |
| FSCFOLIO@1.1001:bostate.name                                | Bearbeitungsstatus                               | R: `bostate`                      | R: `bearbeitungsstatus`     |
| FSCFOLIO@1.1001:objaccdef.name                              | Zugriffsdefinition                               | CRU: `accdef`                     | CRU: `zugriffsdefinition`   |
| COOSYSTEM@1.1:objowngroup.name                              | Organisationseinheit                             | R: `objowngroup`                  | -                           |
| COOELAK@1.1001:filearchivetime.ELAKGOV@1.1001:offltdeadline | Transferfrist                                    | U: `filearchivetimeOffltdeadline` | -                           |
| COOELAK@1.1001:filelifetime.ELAKGOV@1.1001:offltdeadline    | Aufbewahrungsfrist                               | U: `filelifetimeOffltdeadline`    | CRU: `aufbewahrungsfrist`   |
| COOELAK@1.1001:filelifetime.ELAKGOV@1.1001:offltdispstate   | Aussonderungsart                                 | U: `offltdispstate`               | CRU: `aussonderungsart`     |
| COOEALK@1.1001:attachments                                  | (untergeordnete Dokumente)                       | R: `giobjecttype`                 | (subresource Endpoint)      |
| EGOVTEMPLATE@15.1001:createdfromdefinition                  | Definition für Verfahren                         | C: `definition`                   | C: `dfvId`                  |
|                                                             | (DfV Daten)                                      | C: `userformsdata`                | CRU: `weitereEigenschaften` |

V1-Endpoints: `POST /procedures`, `GET/PUT /procedures/{objaddress}`, `POST /procedures/search`

## Dokument (Incoming / Outgoing / Internal)

| Reference                                          | Label                          | V1                                                                                      | V2                          |
|----------------------------------------------------|--------------------------------|-----------------------------------------------------------------------------------------|-----------------------------|
| COOSYSTEM@1.1:objclass.COOSYSTEM@1.1:fullreference | Objektklasse                   | -                                                                                       | R: `klasse`                 |
| COOELAK@1.1001:referrednumber                      | Vorgang                        | CR (R: Incoming/Outgoing): `referrednumber`                                             | R: `vorgangId`              |
| COOELAK@1.1001:objmlname.langstring                | Titel                          | CRU (RU: Incoming/Outgoing): `shortname`                                                | CRU: `titel`                |
| COOSYSTEM@1.1:objname                              | Name (Übersicht)               | R (R: Incoming/Outgoing): `objname`                                                     | R: `name`                   |
| COOELAK@1.1001:filesubj                            | Betreff                        | CRU (RU: Incoming/Outgoing): `filesubj`                                                 | CRU: `betreff`              |
| DEPRECONFIG@15.1001:fileaddsubj                    | Hinweis                        | CRU (CRU: Incoming): `documentremarks`                                                  | CRU: `hinweis`              |
| COOELAK@1.1001:subfiletype.name                    | Dokumententyp                  | CR (C: Outgoing/Internal, R: Outgoing): `subfiletype`                                   | CR: `dokumententyp`         |
| FSCTERM@1.1001:objterms.name                       | Schlagworte                    | CRU (RU: Incoming/Outgoing): `objterms`                                                 | -                           |
| COOELAK@1.1001:delivery                            | Datum                          | CRU (Incoming): `delivery`, C (Internal):`deliverydate`, CRU (Outgoing): `outgoingdate` | CRU: `datum`                |
| FSCFOLIO@1.1001:objaccdef.name                     | Zugriffsdefinition             | CR (R: Incoming/Outgoing): `accdef`                                                     | CRU: `zugriffsdefinition`   |
| COOEALK@1.1001:attachments                         | (untergeordnete Schriftstücke) | C, U (Incoming/Outgoing), R: `giattachmenttype`, `giobjecttype`, `gimetadatatype`       | (subresource Endpoint)      |
| EGOVTEMPLATE@15.1001:createdfromdefinition         | Definition für Verfahren       | C: `definition`                                                                         | C: `dfvId`                  |
|                                                    | (DfV Daten)                    | C: `userformsdata`                                                                      | CRU: `weitereEigenschaften` |

V1-Endpoints: `GET /procedureObjects/{objaddress}`, `GET /readProcedureObjectsMetaData/{objaddress}`

### Eingangsdokument (Incoming)

| Reference                                 | Label                                | V1                    | V2                              |
|-------------------------------------------|--------------------------------------|-----------------------|---------------------------------|
| COOELAK@1.1001:foreignnr                  | Fremdes Geschäftszeichen             | CRU: `foreignnr`      | CRU: `fremdesGeschaeftszeichen` |
| COOELAK@1.1001:incharge.COOWF@1.1:wfpuser |                                      | C: `useou`            | (Laufweg Endpoint?)             |
| COOELAK@1.1001:incattachments             | Alternative Beschreibung der Anlagen | CRU: `incattachments` | - (not available anymore)       |

V1-Endpoints: `POST /incomings`, `GET/PUT /incomings/{objaddress}`, `POST /outgoings`, `GET/PUT /outgoings/{objaddress}`, `POST /internal`

### Erledigung / Ausgang (Outgoing)

| Reference                          | Label                                | V1                      | V2                           |
| ---------------------------------- | ------------------------------------ | ----------------------- | ---------------------------- |
| CFGBAYERN@15.1400:referredincoming | Bezug zu Eingangsdokument            | CRU: `referredincoming` | CRU: `bezugEingangsdokument` |
| COOELAK@1.1001:doctemplate         | Vorlage                              | C: `doctemplate`        | -                            |
| COOELAK@1.1001:incattachments      | Alternative Beschreibung der Anlagen | CRU: `incattachments`   | CRU: `anlagenBeschreibung`   |
|                                    |                                      | R: `searchalso`         | -                            |
|                                    |                                      | R: `businessapp`        | -                            |

V1-Endpoints: `POST /outgoings`, `GET/PUT /outgoings/{objaddress}`

### Internes Dokument (Internal)

| Reference                     | Label                                | V1                  | V2                         |
| ----------------------------- | ------------------------------------ | ------------------- | -------------------------- |
| COOELAK@1.1001:doctemplate    | Vorlage                              | C: `doctemplate`    | -                          |
| COOELAK@1.1001:incattachments | Alternative Beschreibung der Anlagen | C: `incattachments` | CRU: `anlagenBeschreibung` |

V1-Endpoints: `POST /internal`

## Schriftstück (ContentObject)

| Reference                           | Label                | V1                   | V2                     |
|-------------------------------------|----------------------|----------------------|------------------------|
| COOELAK@1.1001:referrednumber       | Dokument             | CR: `referrednumber` | R: `dokumentId`        |
| COOSYSTEM@1.1:objname               | Name                 | CRU: `fileName`      | CRU: `name`            |
| COOSYSTEM@1.1:content.contextension | Datei -> Dateiendung | CRU: `fileExtention` | R: `dateiendung`       |
| COOSYSTEM@1.1:content.contcontent   | Datei -> Inhalt      | CRU: `fileContent`   | (subresource Endpoint) |
| COOSYSTEM@1.1:content.contsize      | Datei -> Größe       | R: `fileContsize`    | R: `dateigroesse`      |
| COOELAK@1.1001:filesubj             | Betreff              | CRU: `filesubj`      | CRU: `betreff`         |

V1-Endpoints: `POST /contentObjects`, `GET/PUT /contentObjects/{objaddress}`, `GET /contentObjectMetaData/{objaddress}`, `GET /documentObjects/{objaddress}`, `GET /readDocumentObjectsMetaData/{objaddress}`
