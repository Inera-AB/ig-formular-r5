# Mappning mot forminteraction 2.1 - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Mappning mot forminteraction 2.1

| | |
| :--- | :--- |
| **Tjänstekontrakt** | `infrastructure:eservicesupply:forminteraction` |
| **Version** | 2.1 |
| **Profiler** | [formular-questionnaire](StructureDefinition-formular-questionnaire.md),[formular-request](StructureDefinition-formular-request.md),[formular-response](StructureDefinition-formular-response.md) |
| **Logisk modell** | Ingen. Mappningen görs direkt mot typerna i tjänstekontraktets schema |

Profilerna har också mappningen som `Mapping` (fliken Mappningar på profilsidorna). Den här sidan är den sammanhållna beskrivningen.

### Resurser

```
Questionnaire (formulärmall)          ← FormTemplateType
 └─ item, type = group (sida)         ← TemplatePageType
     └─ item, type = group (block)    ← TemplateQuestionBlockType
         └─ item (fråga)              ← TemplateQuestionType
             └─ answerOption          ← AnswerAlternativeType

ServiceRequest (formulärutskick)      ← FormRequestType
 ├─ extension questionnaire-canonical → Questionnaire
 ├─ subject                           → Patient
 └─ requester                         → PractitionerRole | Organization

QuestionnaireResponse (formulärsvar)  ← FormType
 ├─ questionnaire                     → Questionnaire
 ├─ basedOn                           → ServiceRequest
 └─ item (sida → block → fråga)       ← PageType → QuestionBlockType → QuestionType
     └─ answer                        ← AnswerType

```

### Interaktioner

| | | | |
| :--- | :--- | :--- | :--- |
| SaveFormTemplate | 2.1 | `POST`/`PUT Questionnaire` | En ändring av en publicerad mall ger en ny mallversion |
| GetFormTemplates | 2.0 | `GET Questionnaire?…` | `_summary`eller`_elements`ger en kort mallbeskrivning. Svaret innehåller bara mallar som vårdenheten får använda. Se D-12 |
| GetFormTemplate | 2.1 | `GET Questionnaire/{id}`eller`?url=…&version=…` |   |
| CreateFormRequest | 2.0 | `POST ServiceRequest` | Flera begäran i ett anrop blir flera ServiceRequest |
| GetForms | 2.0 | `GET ServiceRequest?…`,`GET QuestionnaireResponse?…` |   |
| GetForm | 2.1 | `GET QuestionnaireResponse?based-on=…` |   |
| – | – | `DELETE QuestionnaireResponse/{id}` | Gallring. Ingen motsvarighet i tjänstekontraktet |
| CancelForm | 2.0 | Ingår inte | Makulering görs i Formulärtjänsten. Vårdsystemet ser statusen`revoked` |
| CreateForm, SaveForm, GetFormQuestionPage, SaveFormPage | 2.0–2.1 | Ingår inte | Invånarens ifyllnad i 1177 |
| DeleteFormTemplate | 1.0 | Ingår inte | Mallförvaltning. En arkiverad mall har status`retired` |

### Formulärmall

**FormTemplateType** → `Questionnaire`

| | | | |
| :--- | :--- | :--- | :--- |
| templateId | 1..1 | `url` |   |
| templateVersion | 1..1 | `version` | Heltal, till exempel`1`. Se konverteringsreglerna |
| formName | 1..1 | `name` |   |
| formTitle | 0..1 | `title` | 1..1 i profilen, eftersom rubriken visas för invånaren |
| description | 0..1 | `description` |   |
| descriptionInternal | 0..1 | `purpose` |   |
| language | 1..1 | `language` | ISO 639-1 är också giltig BCP-47 |
| publishStatus | 1..1 | `status` | Se[statusmodellen](mappings.md#status) |
| code | 0..1 | `code` | Se[kodade frågor](mappings.md#kodade-frågor-och-svarsalternativ) |
| category | 1..1 | `useContext[formularKategori]` | 0..1 i profilen. Se D-05 |
| anonymousForm | 1..1 | `extension[anonymous-form]` | Se D-04 |
| mandatory | 1..1 | `extension[form-mandatory]` | Se D-04 |
| healthCareFacilityUnit | 1..1 | `extension[healthcare-facility]` | Se D-04 |
| pages | 1..* | `item`(type = group) |   |
| term | 1..1 | Ingår inte | Se TK-002 |
| formCompleteText | 0..1 | Ingår inte | Se D-08 |
| media | 0..1 | Ingår inte | Se D-08 |
| minNumberOfPages, maxNumberOfPages, minNumberOfQuestions, maxNumberOfQuestions | 1..1 | Ingår inte | Följer av mallens struktur. Se D-08 |
| templatePropagate | 0..1 | `useContext[delningOmrade]` | Se D-12 och konverteringsreglerna |
| (Formulärmotorns API) careProviders | – | `useContext[delningVardgivare]` | Finns inte i tjänstekontraktet. Se D-12 |
| calculationFormulas | 0..* | Ingår inte | Se D-08 |

**TemplatePageType, TemplateQuestionBlockType** → `Questionnaire.item` med `type = group`

| | | | |
| :--- | :--- | :--- | :--- |
| pagenumber, blockNumber | 1..1 | `item.linkId` | Till exempel`1`för sida 1 och`1-2`för block 2 på sida 1 |
| subject | 0..1 | `item.text` |   |
| questionBlocks, questions | 0..* / 1..* | `item.item` |   |
| description, informationURL, media, gridConfig | 0..1 | Ingår inte | Se D-08 |
| routing (TemplateRoutedPageType) | 0..1 | Ingår inte | Se D-08 |

**TemplateQuestionType** → `Questionnaire.item`

| | | | |
| :--- | :--- | :--- | :--- |
| questionNumber | 1..1 | `item.linkId` | Till exempel`1-2-3` |
| subject | 1..1 | `item.text` |   |
| code | 0..1 | `item.code` |   |
| input | 1..1 | `item.type` | Se D-07 |
| mandatory | 1..1 | `item.required` |   |
| answerMaxLength | 0..1 | `item.maxLength` |   |
| answerAlternatives | 0..* | `item.answerOption` | Se D-06 |
| questionSuperior | 0..1 | `item.enableWhen` | `superiorQuestionNumber`→`question`, valt alternativ →`answerCoding`eller`answerString` |
| answerMin, answerMax | 0..1 | Ingår inte | Se TK-003 |
| answerPattern | 0..1 | Ingår inte | Se TK-003 |
| answerStep | 0..1 | Ingår inte | Se TK-003 |
| inputUnit | 0..1 | Ingår inte | Se TK-003 |
| minNumberOfChoices, maxNumberOfChoices | 0..1 | Ingår inte | Se TK-003 |
| description, informationURL, media | 0..1 | Ingår inte | Se TK-003 |
| validationEvents | 0..* | Ingår inte | Se D-08 |
| questionAlign, gridValue | 0..1 | Ingår inte | Se D-08 |

**AnswerAlternativeType** → `Questionnaire.item.answerOption`

| | | | |
| :--- | :--- | :--- | :--- |
| code | 0..1 | `answerOption.valueCoding.system`,`.code` | `codeSystem`→`system`,`codeValue`→`code`. Se D-06 |
| alternativeValue | 1..1 | `answerOption.valueCoding.display`eller`answerOption.valueString` |   |
| answerAlternativeNumber | 1..1 | Ingår inte | Se D-06 |
| answerHelp, media | 0..1 | Ingår inte | Se D-08 |

### Formulärutskick

**FormRequestType** → `ServiceRequest`

| | | | |
| :--- | :--- | :--- | :--- |
| templateId, templateVersion | 1..1, 0..1 | `extension[questionnaire-canonical]` | Version krävs. Se D-01 och D-02 |
| subjectOfCare | 0..1 | `subject` | 1..1 i profilen, så anonyma utskick ingår inte. Se D-03 |
| healthcare_facility_CareUnit | 1..1 | `requester` | Organization, eller PractitionerRole vars`organization`är vårdenheten |
| expireDate | 1..1 | `occurrence[x]` | `occurrenceDateTime`, eller`occurrencePeriod.end` |
| keepUntil | 1..1 | `extension[keep-until]` | 0..1 i profilen. Ett tomt värde betyder tills vidare och motsvaras av att extensionen saknas. Se D-09 |
| formText | 0..1 | `patientInstruction.instructionMarkdown` |   |
| clinicalProcessInterestId | 0..1 | `extension[clinical-process-interest-id]` |   |
| healthcare_CareGiver, healthcare_MedUnit, healthcare_systemID | 0..1 | Ingår inte | Se TK-004 |
| (svar) formId | 1..1 | `identifier[formId]` | Tilldelas av Formulärtjänsten. Vårdsystemet kan ange egna identifierare med ett annat system |

### Formulärsvar

**FormType** → `QuestionnaireResponse`

| | | | |
| :--- | :--- | :--- | :--- |
| formId | 1..1 | `identifier` |   |
| formTemplate | 1..1 | `questionnaire` | `<url>|<version>` |
| formStatus | 1..1 | `status` | `ONGOING`och`PENDING_COMPLETION`blir båda`in-progress`. Se D-11 och[statusmodellen](mappings.md#status) |
| subjectOfCare | 0..1 | `subject` | Saknas för anonyma formulär |
| actor (CreateForm, SaveForm) | 0..1 | `author` | Se[aktörsmodellen](mappings.md#vem-som-fyllde-i-formuläret) |
| lastSavedDate | 0..1 | `authored` |   |
| clinicalProcessInterestId | 0..1 | `extension[clinical-process-interest-id]` |   |
| answeredPages | 0..* | `item` |   |
| createdDateTime, expireDate, formText, keepUntil |   | Utskickets`ServiceRequest` | Nås via`basedOn` |
| healthcare_facility_CareUnit, healthcare_facility_CareUnitName | 1..1 | Utskickets`requester` | Se TK-005 |
| healthcare_CareGiver, healthcare_MedUnit, healthcare_systemID | 0..1 | Ingår inte | Se TK-004 |
| currentPage | 0..1 | Ingår inte | Gäller ifyllnaden i 1177 |
| calculationOutcomes | 0..* | Ingår inte | Se D-08 |

**PageType, QuestionBlockType, QuestionType, AnswerType** → `QuestionnaireResponse.item`

| | | | |
| :--- | :--- | :--- | :--- |
| pageNumber, blockNumber, questionNumber | 1..1 | `item.linkId` | Samma linkId som i mallen |
| subject | 0..1 / 1..1 | `item.text` |   |
| answers | 0..* | `item.answer` | En fråga utan svar tas inte med |
| AnswerType.answerAlternativeNumber | 0..1 | `answer.valueCoding`eller`answer.valueString` | Värdet från det valda svarsalternativet i mallen |
| AnswerType.value | 0..1 | `answer.value[x]` | Typ enligt frågans`type` |
| AnswerType.answerStatus | 0..1 | Ingår inte | Se D-10 |
| QuestionType.code | 0..1 | Mallens`item.code` | Nås via`linkId` |

### Konverteringsregler

* **Datum och tid.** Tjänstekontraktet anger `YYYYMMDD` och `YYYYMMDDThhmmss` i svensk lokal tid. FHIR anger alltid tidszon, `+01:00` eller `+02:00`.
* **Mallversion.** `templateVersion` är ett heltal. I FHIR är `version` en sträng som ska innehålla heltalet, till exempel `1`. Profilen kontrollerar det med regeln `formular-q-2`. Exempelmallen anger också `versionAlgorithmString` = `integer`, så att versionerna jämförs som tal.
* **Malldelning.** Saknas `templatePropagate`, eller är `propagate` false, anges ingen delning. Är `propagate` true utan `countycodes` blir det en `useContext[delningOmrade]` med `urn:iso:std:iso:3166#SE`. Med `countycodes` blir varje länskod en `useContext[delningOmrade]` med koden i `urn:iso:std:iso:3166:-2`. Åt andra hållet ger `SE` eller ett län `propagate` = true, och länen blir `countycodes`.
* **Text.** Beskrivningar i tjänstekontraktet kan innehålla DocBook. I FHIR anges de som markdown.
* **Kodsystem.** `codeSystem` som är en OID anges som `urn:oid:<OID>`, om kodsystemet inte har en känd FHIR-adress.

### Designbeslut

**D-01 Extension för mall i utskicket.** `ServiceRequest` i R5 har inget element för en referens till `Questionnaire`. `instantiatesCanonical` tillåter bara ActivityDefinition och PlanDefinition. Ingen registrerad HL7-extension har samma betydelse. Därför används extensionen [questionnaire-canonical](StructureDefinition-questionnaire-canonical.md).

**D-02 Mallversion krävs i utskicket.** `templateVersion` är frivilligt i CreateFormRequest, och tjänstekontraktet anger inte vilken mallversion som används när det saknas. För CreateForm anges att den senaste versionen används. I FHIR krävs versionen i utskicket, så att det alltid går att veta vilken mallversion ett svar gäller.

**D-03 Utskick riktas till identifierad patient.** I tjänstekontraktet kan `subjectOfCare` utelämnas i CreateFormRequest, och formuläret hanteras då som anonymt. `ServiceRequest.subject` är 1..1 i R5 och kan inte göras frivilligt i en profil. Anonyma utskick ingår därför inte i den här versionen.

**D-04 Mallens egenskaper som extensions.** `anonymousForm`, `mandatory` och `healthCareFacilityUnit` har ingen motsvarighet i `Questionnaire` eller i registrerade HL7-extensions. `healthcare-facility` tillåter en logisk referens med HSA-id, eftersom det inte finns något nationellt FHIR-register över vårdenheter.

**D-05 Kategori i useContext.** Kategorin delar in mallarna så att de kan filtreras och sökas. Det är vad `useContext` med typen `topic` är avsett för. Typen `focus` passar inte, eftersom den anger det kliniska begrepp som mallen handlar om, till exempel en sjukdom. Kardinaliteten är 0..1 och bindningen har styrkan `example`, eftersom det inte finns något fastställt kodverk.

**D-06 Svarsalternativ med och utan kod.** Ett svarsalternativ med kod blir `valueCoding`, så att koden följer med till svaret. Ett svarsalternativ utan kod blir `valueString`, eftersom ett `Coding` utan `system` inte kan tolkas och en egen kod för alternativets nummer inte tillför något utanför mallen. Har ett av svarsalternativen på en fråga kod ska alla ha det. `answerAlternativeNumber` mappas inte, eftersom alternativet identifieras av sin kod eller sin text.

**D-07 Frågetyp.** `input` styr både datatyp och hur frågan visas. Datatypen blir `item.type`. Hur frågan visas, till exempel radioknappar eller rullista, anges vid behov med HL7-extensionen `questionnaire-itemControl`.

**D-08 Element som inte ingår i den här versionen.** Sidval (`routing`), matriser (`gridConfig`, `gridValue`), valideringshändelser, placering, media, hjälptexter och avslutningstext beskriver hur formuläret visas och fylls i i 1177. Ett vårdsystem behöver dem inte för att skicka formulär och tolka svar. Antal sidor och frågor följer av mallens struktur.

Beräkningar ingår inte heller, varken formlerna (`calculationFormulas`), till exempel Drools-regler, eller resultaten (`calculationOutcomes`). Formlerna är skrivna för Formulärtjänstens beräkningsmotor, och FHIR har inget element för sådana formler.

**D-09 Extension för hur länge formuläret sparas.** `keepUntil` anger hur länge formuläret ska sparas i Formulärtjänsten. Elementet ska finnas i `FormRequestType` men får vara tomt, och tomt betyder tills vidare. Det är den personuppgiftsansvarige som ansvarar för att formulär gallras. Varken `ServiceRequest` eller `QuestionnaireResponse` har ett element för hur länge information sparas, och ingen registrerad HL7-extension har den betydelsen. Därför används extensionen [keep-until](StructureDefinition-keep-until.md). Den är frivillig, eftersom ett tomt värde inte kan anges i FHIR. Saknas extensionen sparas formuläret tills vidare.

**D-10 answerStatus mappas inte.** `answerStatus` i tjänstekontraktet är ett resultat av Formulärtjänstens kontroll av ett svar (OK, INFO eller ERROR med en text). Det används när invånaren fyller i formuläret, vilket inte ingår i FHIR-gränssnittet.

**D-11 PENDING_COMPLETION blir in-progress.** `QuestionnaireResponse.status` har ingen kod för ett svar som är ifyllt men inte inskickat. `PENDING_COMPLETION` blir därför `in-progress`, precis som `ONGOING`. Skillnaden visas inte i FHIR-gränssnittet, och ingen extension används för den. Den finns kvar i Formulärtjänsten.

**D-12 Malldelning i useContext.** Delningen anger var mallen får användas. I R5 ska `useContext` med typen `jurisdiction` användas för det, i stället för det utfasade elementet `Questionnaire.jurisdiction`. Nationell delning anges med Sverige (`SE` enligt ISO 3166) och delning inom ett län med länets kod enligt ISO 3166-2, samma koder som i `countycodes`. Formulärmotorns API kan också dela en mall med vissa vårdgivare (`careProviders`), vilket tjänstekontraktet inte kan. HL7:s kodverk `usage-context-type` har ingen typ för det, så IG:n har en egen kod, [vardgivare](CodeSystem-formular-kontexttyp.md), och vårdgivaren anges med HSA-id. Delning med vårdgivare förutsätter att FHIR-gränssnittet använder motorns API. Det är Formulärtjänsten som avgör vilka mallar en vårdenhet erbjuds: en sökning ger vårdenhetens egna mallar och de mallar som delas med den. Se TK-007 och TK-008.

### PDL och Spärr

Formulärtjänsten är en verksamhetstjänst som lagrar formulärsvar för den vårdgivare som har skickat formuläret. IG:n innehåller inga element för Spärr eller samtycke och använder inte `Provenance`. Vilken vårdenhet ett svar hör till framgår av utskickets `requester`. Om åtkomst till svar behöver begränsas utifrån PDL är en öppen fråga, se TK-006.

### Öppna frågor

| | |
| :--- | :--- |
| TK-001 | Finns det en version av tjänstekontraktet efter 2.1 med ändringar som ska in i FHIR-gränssnittet? |
| TK-002 | `term`(villkorstext som invånaren godkänner) är obligatoriskt i tjänstekontraktet. Behöver vårdsystemet kunna ange eller läsa den? |
| TK-003 | Ska`answerMin`,`answerMax`,`answerPattern`,`answerStep`,`inputUnit`, antal val samt hjälptext och länk på frågan ingå? Det finns HL7-extensions för de flesta:`minValue`,`maxValue`,`regex`,`questionnaire-sliderStepValue`,`questionnaire-unit`,`questionnaire-minOccurs`och`questionnaire-maxOccurs` |
| TK-004 | Behövs`healthcare_CareGiver`,`healthcare_MedUnit`och`healthcare_systemID`? Vårdgivaren kan i så fall anges med`Organization.partOf`på vårdenheten |
| TK-005 | Ett svar på ett formulär som invånaren själv har startat har inget utskick. Vilken vårdenhet hör svaret då till, mallens`healthcare-facility`? |
| TK-006 | Behöver åtkomsten till formulärsvar begränsas utifrån PDL, och i så fall hur? |
| TK-007 | Hur samverkar län och vårdgivare när Formulärmotorn delar en mall: erbjuds mallen den som omfattas av något av dem, eller bara den som omfattas av båda? Kan en mall också delas med enskilda vårdenheter? |
| TK-008 | Hur anger ett vårdsystem som är anslutet för flera vårdenheter vilken vårdenhet som söker mallar? I tjänstekontraktet anges den med`healthcare_facility_CareUnit`i GetFormTemplates |

