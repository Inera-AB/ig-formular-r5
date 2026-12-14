Sidan beskriver hur Formulärtjänstens begrepp uttrycks i profilerna. Mappningen element för element mot tjänstekontraktet finns på [Mappning mot forminteraction 2.1](mapping-forminteraction.html).

### Profiler

| Profil | Resurs | Innehåll |
|---|---|---|
| [formular-questionnaire](StructureDefinition-formular-questionnaire.html) | Questionnaire | Formulärmall: frågor, svarsalternativ, villkor och mallens egenskaper |
| [formular-request](StructureDefinition-formular-request.html) | ServiceRequest | Formulärutskick: begäran att en patient besvarar en mall |
| [formular-response](StructureDefinition-formular-response.html) | QuestionnaireResponse | Formulärsvar |
| [formular-patient](StructureDefinition-formular-patient.html) | Patient | Patienten |
| [formular-practitioner](StructureDefinition-formular-practitioner.html) | Practitioner | Vårdpersonal |
| [formular-practitioner-role](StructureDefinition-formular-practitioner-role.html) | PractitionerRole | Vårdpersonalens medarbetaruppdrag på en vårdenhet |
| [formular-organization](StructureDefinition-formular-organization.html) | Organization | Vårdgivare och vårdenhet |

### Status

**Formulärmall** (`publishStatus` → `Questionnaire.status`)

| Tjänstekontraktet | FHIR |
|---|---|
| `Unpublished`, `Pending` | `draft` |
| `Published` | `active` |
| `Archived` | `retired` |

Bara mallar med status `active` kan användas i ett utskick.

**Formulärutskick** (`ServiceRequest.status`). Statusen sätts av Formulärtjänsten.

| Status | Betydelse |
|---|---|
| `active` | Utskicket är skapat och invånaren kan besvara formuläret |
| `completed` | Invånaren har skickat in sitt svar |
| `revoked` | Utskicket är makulerat |
| `entered-in-error` | Utskicket skapades av misstag |

**Formulärsvar** (`formStatus` → `QuestionnaireResponse.status`)

| Tjänstekontraktet | FHIR |
|---|---|
| `ONGOING` | `in-progress` |
| `PENDING_COMPLETION` | `in-progress` |
| `COMPLETED` | `completed` |
| Makulerat svar | `entered-in-error` |

`PENDING_COMPLETION` betyder att alla frågor är besvarade men att svaret inte är inskickat. FHIR har ingen egen statuskod för det, så det blir `in-progress` precis som `ONGOING`. Se D-11 på sidan [Mappning mot forminteraction 2.1](mapping-forminteraction.html#designbeslut).

### Vem som fyllde i formuläret

Typen av referens i `QuestionnaireResponse.author` anger vem som fyllde i formuläret (`actor` i tjänstekontraktet):

| Tjänstekontraktet | `author` refererar till |
|---|---|
| `CITIZEN` | `Patient` |
| `GUARDIAN` | `RelatedPerson` |
| `CAREGIVER` | `PractitionerRole` |

### Anonyma formulär

En mall kan vara anonym, vilket anges med extensionen [anonymous-form](StructureDefinition-anonymous-form.html). Ett svar på en anonym mall har ingen `subject`. Ett svar på en mall som inte är anonym ska ha `subject`. Regeln kontrolleras av Formulärtjänsten, eftersom den inte kan uttryckas i profilen.

Ett utskick riktas alltid till en identifierad patient. Tjänstekontraktet tillåter anonyma utskick, men de ingår inte i den här versionen. Se D-03 på sidan [Mappning mot forminteraction 2.1](mapping-forminteraction.html#designbeslut).

### Kodade frågor och svarsalternativ

I tjänstekontraktet kan en mall, en fråga och ett svarsalternativ ha en kod (`code` med `codeValue` och `codeSystem`).

| Tjänstekontraktet | FHIR |
|---|---|
| Kod på mallen | `Questionnaire.code` |
| Kod på frågan | `Questionnaire.item.code` |
| Svarsalternativ med kod | `answerOption.valueCoding` med `system`, `code` och alternativets text som `display`. Frågan har `type = coding` |
| Svarsalternativ utan kod | `answerOption.valueString` med alternativets text. Frågan har `type = string` |
| Valt svarsalternativ i svaret | `answer.valueCoding` eller `answer.valueString`, samma värde som svarsalternativet i mallen |

Ett `Coding` ska alltid ha `system`. Kodsystem som anges med OID i tjänstekontraktet skrivs som `urn:oid:<OID>`, om kodsystemet inte har en känd FHIR-adress (till exempel `http://snomed.info/sct`).

### Terminologi

| Kodverk | Används i | Status |
|---|---|---|
| [Formulärkategori](CodeSystem-formular-kategori.html) | `Questionnaire.useContext`, bindning med styrkan `example` | Exempel. Det finns inget fastställt kodverk för formulärkategori |
| [Delningsområde för formulärmallar](ValueSet-formular-delningsomrade.html) | `Questionnaire.useContext` med typen `jurisdiction`, bindning med styrkan `required` | Sverige enligt ISO 3166 och länen enligt ISO 3166-2 |
| [Typ av användningskontext för formulärmallar](CodeSystem-formular-kontexttyp.html) | `Questionnaire.useContext.code` | Koden `vardgivare`, för delning med vårdgivare. HL7:s kodverk `usage-context-type` har ingen sådan typ |

Övriga kodverk är internationella eller nationella och används med sina egna adresser: SNOMED CT, LOINC och UCUM för koder på frågor och svar, och HL7:s `questionnaire-item-control` för hur en fråga ska visas.

### HL7 Swedens basprofiler

HL7 Swedens basprofiler (`hl7se.fhir.base` 1.1.0) är publicerade för FHIR R4. En R5-profil kan inte bygga på en R4-profil. Profilerna för patient, vårdpersonal, medarbetaruppdrag och organisation har därför samma begränsningar som basprofilerna men en egen adress. När HL7 Sweden eller Inera publicerar motsvarande profiler för R5 byter profilerna förälder i en ny minor-version.

| Basprofil | Profil i IG:n | Avvikelser |
|---|---|---|
| SEBasePatient | formular-patient | Datatypsprofilen SEBaseHumanName ingår inte |
| SEBasePractitioner | formular-practitioner | SEBaseHumanName ingår inte. Bindningar med styrkan required är preferred. Extensionen för adresstyp har egen adress ([se-address-person-type](StructureDefinition-se-address-person-type.html)) |
| SEBasePractitionerRole | formular-practitioner-role | Bindningar med styrkan required är preferred |
| SEBaseOrganization | formular-organization | Inga |

Bindningarna har lägre styrka eftersom HL7 Swedens värdemängder är R4-resurser som R5-valideringen inte kan läsa in.

| Identifierare | System |
|---|---|
| Personnummer | `http://electronichealth.se/identifier/personnummer` |
| Samordningsnummer | `http://electronichealth.se/identifier/samordningsnummer` |
| Nationellt reservnummer | `http://electronichealth.se/identifier/nationelltReservnummer` |
| HSA-id | `urn:oid:1.2.752.29.4.19` |
| Organisationsnummer | `urn:oid:2.5.4.97` |
| Formulärinstansens id (`formId`) | `https://fhir.inera.se/ig/formular-r5/NamingSystem/form-id` |
