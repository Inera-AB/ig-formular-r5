IG:n bygger på informationsmodellen i tjänstekontraktet för formulärhantering. Informationsmodellen och begreppen beskrivs där och upprepas inte här.

| | |
|---|---|
| **Tjänstekontrakt** | `infrastructure:eservicesupply:forminteraction` |
| **Version** | 2.1 |
| **Dokumentation** | Tjänstekontraktsbeskrivning (TKB) och arkitekturell beskrivning (AB) för domänen, som publiceras av Inera |

### Resurser och kopplingar

Formulärtjänstens information uttrycks med tre FHIR-resurser:

<img src="resurser.svg" alt="Formulärutskick och formulärsvar pekar på formulärmallen med url och version. Formulärsvaret pekar på formulärutskicket med basedOn." style="max-width:100%"/>

| Begrepp i tjänstekontraktet | FHIR-resurs | Profil |
|---|---|---|
| Formulärmall (`FormTemplateType`) | `Questionnaire` | [formular-questionnaire](StructureDefinition-formular-questionnaire.html) |
| Begäran om formulär (`FormRequestType`) | `ServiceRequest` | [formular-request](StructureDefinition-formular-request.html) |
| Formulär med svar (`FormType`) | `QuestionnaireResponse` | [formular-response](StructureDefinition-formular-response.html) |

| Koppling | Element |
|---|---|
| Utskick → mall | Extensionen [questionnaire-canonical](StructureDefinition-questionnaire-canonical.html), värde `<url>|<version>` |
| Svar → mall | `QuestionnaireResponse.questionnaire`, värde `<url>|<version>` |
| Svar → utskick | `QuestionnaireResponse.basedOn`. Saknas när invånaren själv har startat formuläret i 1177 |

Hur begreppen i övrigt uttrycks i profilerna beskrivs på [Mappning till profiler](mappings.html).
