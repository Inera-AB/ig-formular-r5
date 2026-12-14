# Formulärsvar - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Resursprofil: Formulärsvar 

**Användningar:**

* Exempel för denna Profil: [QuestionnaireResponse/questionnaireresponse-exempel](QuestionnaireResponse-questionnaireresponse-exempel.md) and [QuestionnaireResponse/questionnaireresponse-pagaende-exempel](QuestionnaireResponse-questionnaireresponse-pagaende-exempel.md)
* CapabilityStatements som använder denna Profil: [Formulärtjänsten som FHIR-server (krav)](CapabilityStatement-formulartjansten-server.md) and [Vårdsystem som FHIR-klient (krav)](CapabilityStatement-vardsystem-klient.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-formular-response.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [QuestionnaireResponse](http://hl7.org/fhir/R5/questionnaireresponse.html) 

#### Begränsningar

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [QuestionnaireResponse](http://hl7.org/fhir/R5/questionnaireresponse.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [QuestionnaireResponse](http://hl7.org/fhir/R5/questionnaireresponse.html) 

#### Begränsningar

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [QuestionnaireResponse](http://hl7.org/fhir/R5/questionnaireresponse.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-formular-response.csv), [Excel](../StructureDefinition-formular-response.xlsx), [Schematron](../StructureDefinition-formular-response.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "formular-response",
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-response",
  "version" : "1.0.0",
  "name" : "IneraFormularResponse",
  "title" : "Formulärsvar",
  "status" : "draft",
  "date" : "2026-12-14T12:46:51+00:00",
  "publisher" : "Inera AB",
  "description" : "Formulärsvar i Formulärtjänsten. Motsvarar FormType med svarsstrukturen PageType → QuestionBlockType → QuestionType → AnswerType i tjänstekontraktet infrastructure:eservicesupply:forminteraction 2.1.\n\nSvaret skapas och uppdateras av Formulärtjänsten när invånaren besvarar formuläret i 1177. Vårdsystemet hämtar svaret och kan gallra det. Statusmodell och aktörsmodell beskrivs på sidan [Mappning till profiler](mappings.html).",
  "fhirVersion" : "5.0.0",
  "mapping" : [{
    "identity" : "forminteraction-formtype",
    "uri" : "http://rivta.se/domains/infrastructure_eservicesupply_forminteraction/formType|2.1",
    "name" : "forminteraction 2.1 — FormType"
  },
  {
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "QuestionnaireResponse",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/QuestionnaireResponse",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "QuestionnaireResponse",
      "path" : "QuestionnaireResponse"
    },
    {
      "id" : "QuestionnaireResponse.extension",
      "path" : "QuestionnaireResponse.extension",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "url"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "QuestionnaireResponse.extension:clinicalProcessInterestId",
      "path" : "QuestionnaireResponse.extension",
      "sliceName" : "clinicalProcessInterestId",
      "short" : "Hälsoärende från utskicket (clinicalProcessInterestId)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/clinical-process-interest-id"]
      }]
    },
    {
      "id" : "QuestionnaireResponse.identifier",
      "path" : "QuestionnaireResponse.identifier",
      "short" : "Formulärinstansens id (formId)",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtype",
        "map" : "formId"
      }]
    },
    {
      "id" : "QuestionnaireResponse.identifier.system",
      "path" : "QuestionnaireResponse.identifier.system",
      "patternUri" : "https://fhir.inera.se/ig/formular-r5/NamingSystem/form-id"
    },
    {
      "id" : "QuestionnaireResponse.basedOn",
      "path" : "QuestionnaireResponse.basedOn",
      "short" : "Utskicket som svaret besvarar",
      "definition" : "Utskicket som svaret besvarar. Saknas när invånaren själv har startat formuläret i 1177.",
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-request"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "QuestionnaireResponse.questionnaire",
      "path" : "QuestionnaireResponse.questionnaire",
      "short" : "Formulärmallen, versionerad kanonisk adress",
      "definition" : "Den formulärmall och mallversion som svaret gäller, som `url|version`. Versionen ska anges eftersom den styr hur svaret tolkas.",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtype",
        "map" : "templateId + templateVersion"
      }]
    },
    {
      "id" : "QuestionnaireResponse.status",
      "path" : "QuestionnaireResponse.status",
      "short" : "in-progress | completed | entered-in-error",
      "definition" : "Svarets status. ONGOING och PENDING_COMPLETION i tjänstekontraktet blir båda in-progress, COMPLETED blir completed och ett makulerat svar blir entered-in-error.",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtype",
        "map" : "formStatus"
      }]
    },
    {
      "id" : "QuestionnaireResponse.subject",
      "path" : "QuestionnaireResponse.subject",
      "short" : "Patienten som svaret gäller (subjectOfCare)",
      "definition" : "Patienten som svaret gäller. Utelämnas när mallen är anonym (anonymous-form = true), annars ska den anges.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-patient"]
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtype",
        "map" : "subjectOfCare"
      }]
    },
    {
      "id" : "QuestionnaireResponse.authored",
      "path" : "QuestionnaireResponse.authored",
      "short" : "När svaret senast sparades (lastSavedDate)",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtype",
        "map" : "lastSavedDate"
      }]
    },
    {
      "id" : "QuestionnaireResponse.author",
      "path" : "QuestionnaireResponse.author",
      "short" : "Den som fyllde i formuläret (actor)",
      "definition" : "Den som fyllde i formuläret. Referensens typ anger aktören: Patient för CITIZEN, RelatedPerson för GUARDIAN och PractitionerRole för CAREGIVER.",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-patient",
        "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-practitioner-role",
        "http://hl7.org/fhir/StructureDefinition/RelatedPerson"]
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtype",
        "map" : "actor (CreateForm, SaveForm)"
      }]
    },
    {
      "id" : "QuestionnaireResponse.item",
      "path" : "QuestionnaireResponse.item",
      "short" : "Svar per sida, frågeblock och fråga",
      "definition" : "Svaret har samma struktur som mallen, med samma linkId på varje nivå.",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtype",
        "map" : "answeredPages / questionBlocks / questions"
      }]
    },
    {
      "id" : "QuestionnaireResponse.item.linkId",
      "path" : "QuestionnaireResponse.item.linkId",
      "mustSupport" : true
    },
    {
      "id" : "QuestionnaireResponse.item.answer",
      "path" : "QuestionnaireResponse.item.answer",
      "short" : "Svar på frågan (answers)",
      "definition" : "Svaret på frågan. Ett val av kodat svarsalternativ anges som valueCoding med samma system och code som svarsalternativet i mallen. En fråga som inte har besvarats tas inte med i svaret.",
      "constraint" : [{
        "key" : "formular-qr-1",
        "severity" : "error",
        "human" : "Ett svar av typen Coding ska ha system.",
        "expression" : "value.ofType(Coding).exists() implies value.ofType(Coding).system.exists()",
        "source" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-response"
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtype",
        "map" : "QuestionType.answers (AnswerType)"
      }]
    },
    {
      "id" : "QuestionnaireResponse.item.answer.value[x]",
      "path" : "QuestionnaireResponse.item.answer.value[x]",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtype",
        "map" : "AnswerType.value, eller koden för valt answerAlternativeNumber"
      }]
    }]
  }
}

```
