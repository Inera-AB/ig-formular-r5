# Informationsunderlag - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Informationsunderlag

IG:n bygger på informationsmodellen i tjänstekontraktet för formulärhantering. Informationsmodellen och begreppen beskrivs där och upprepas inte här.

| | |
| :--- | :--- |
| **Tjänstekontrakt** | `infrastructure:eservicesupply:forminteraction` |
| **Version** | 2.1 |
| **Dokumentation** | Tjänstekontraktsbeskrivning (TKB) och arkitekturell beskrivning (AB) för domänen, som publiceras av Inera |

### Resurser och kopplingar

Formulärtjänstens information uttrycks med tre FHIR-resurser:

![](resurser.svg)

| | | |
| :--- | :--- | :--- |
| Formulärmall (`FormTemplateType`) | `Questionnaire` | [formular-questionnaire](StructureDefinition-formular-questionnaire.md) |
| Begäran om formulär (`FormRequestType`) | `ServiceRequest` | [formular-request](StructureDefinition-formular-request.md) |
| Formulär med svar (`FormType`) | `QuestionnaireResponse` | [formular-response](StructureDefinition-formular-response.md) |

| | |
| :--- | :--- |
| Utskick → mall | Extensionen[questionnaire-canonical](StructureDefinition-questionnaire-canonical.md), värde`<url>|<version>` |
| Svar → mall | `QuestionnaireResponse.questionnaire`, värde`<url>|<version>` |
| Svar → utskick | `QuestionnaireResponse.basedOn`. Saknas när invånaren själv har startat formuläret i 1177 |

Hur begreppen i övrigt uttrycks i profilerna beskrivs på [Mappning till profiler](mappings.md).

