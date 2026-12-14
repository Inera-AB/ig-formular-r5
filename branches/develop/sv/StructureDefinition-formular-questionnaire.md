# Formulärmall - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Resursprofil: Formulärmall 

**Användningar:**

* Exempel för denna Profil: [Halsodeklaration](Questionnaire-halsodeklaration.md)
* CapabilityStatements som använder denna Profil: [Formulärtjänsten som FHIR-server (krav)](CapabilityStatement-formulartjansten-server.md) and [Vårdsystem som FHIR-klient (krav)](CapabilityStatement-vardsystem-klient.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-formular-questionnaire.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Questionnaire](http://hl7.org/fhir/R5/questionnaire.html) 

#### Terminologibindningar (differential)

#### Begränsningar

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Questionnaire](http://hl7.org/fhir/R5/questionnaire.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [Questionnaire](http://hl7.org/fhir/R5/questionnaire.html) 

#### Terminologibindningar (differential)

#### Begränsningar

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Questionnaire](http://hl7.org/fhir/R5/questionnaire.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-formular-questionnaire.csv), [Excel](../StructureDefinition-formular-questionnaire.xlsx), [Schematron](../StructureDefinition-formular-questionnaire.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "formular-questionnaire",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-implements",
    "valueUri" : "http://hl7.org/fhir/StructureDefinition/MetadataResource"
  }],
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-questionnaire",
  "version" : "1.0.0",
  "name" : "IneraFormularQuestionnaire",
  "title" : "Formulärmall",
  "status" : "draft",
  "date" : "2026-12-14T12:46:51+00:00",
  "publisher" : "Inera AB",
  "description" : "Formulärmall i Formulärtjänsten. Motsvarar FormTemplateType och FormTemplateInfoType i tjänstekontraktet infrastructure:eservicesupply:forminteraction 2.1.\n\nMallen identifieras med sin **versionerade kanoniska adress** `url|version`. Formulärutskick och formulärsvar pekar ut mallen med den adressen.\n\nMappningen mot tjänstekontraktet, inklusive vilka element som inte ingår i den här versionen och varför, finns på sidan [Mappning mot forminteraction 2.1](mapping-forminteraction.html).",
  "fhirVersion" : "5.0.0",
  "mapping" : [{
    "identity" : "forminteraction-formtemplatetype",
    "uri" : "http://rivta.se/domains/infrastructure_eservicesupply_forminteraction/formTemplateType|2.1",
    "name" : "forminteraction 2.1 — FormTemplateType"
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
  },
  {
    "identity" : "objimpl",
    "uri" : "http://hl7.org/fhir/object-implementation",
    "name" : "Object Implementation Information"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 V2 Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Questionnaire",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Questionnaire",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Questionnaire",
      "path" : "Questionnaire",
      "constraint" : [{
        "key" : "formular-q-3",
        "severity" : "error",
        "human" : "En mall som delas nationellt (SE) ska inte också avgränsas till län.",
        "expression" : "useContext.where(code.code = 'jurisdiction' and value.ofType(CodeableConcept).coding.where(system = 'urn:iso:std:iso:3166' and code = 'SE').exists()).exists() implies useContext.where(code.code = 'jurisdiction' and value.ofType(CodeableConcept).coding.where(system = 'urn:iso:std:iso:3166:-2').exists()).empty()",
        "source" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-questionnaire"
      }]
    },
    {
      "id" : "Questionnaire.language",
      "path" : "Questionnaire.language",
      "short" : "Mallens språk (language), BCP-47",
      "definition" : "Språket mallen är skriven på, enligt BCP-47, till exempel sv. Motsvarar language.",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "language"
      }]
    },
    {
      "id" : "Questionnaire.extension",
      "path" : "Questionnaire.extension",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "url"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "min" : 1
    },
    {
      "id" : "Questionnaire.extension:anonymousForm",
      "path" : "Questionnaire.extension",
      "sliceName" : "anonymousForm",
      "short" : "Anonymt formulär (anonymousForm)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/anonymous-form"]
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "anonymousForm"
      }]
    },
    {
      "id" : "Questionnaire.extension:formMandatory",
      "path" : "Questionnaire.extension",
      "sliceName" : "formMandatory",
      "short" : "Obligatoriskt formulär (mandatory)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/form-mandatory"]
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "mandatory"
      }]
    },
    {
      "id" : "Questionnaire.extension:healthcareFacility",
      "path" : "Questionnaire.extension",
      "sliceName" : "healthcareFacility",
      "short" : "Vårdenhet som äger mallen (healthCareFacilityUnit)",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/healthcare-facility"]
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "healthCareFacilityUnit"
      }]
    },
    {
      "id" : "Questionnaire.url",
      "path" : "Questionnaire.url",
      "short" : "Mallens kanoniska adress (templateId)",
      "definition" : "Kanonisk adress som tillsammans med version identifierar mallen. Motsvarar templateId.",
      "min" : 1,
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "templateId"
      }]
    },
    {
      "id" : "Questionnaire.identifier",
      "path" : "Questionnaire.identifier",
      "short" : "Kompletterande identifierare för mallen",
      "definition" : "Kompletterande identifierare, till exempel källsystemets id för mallen. Mallens identitet är alltid url och version.",
      "mustSupport" : true
    },
    {
      "id" : "Questionnaire.version",
      "path" : "Questionnaire.version",
      "short" : "Mallversion (templateVersion)",
      "definition" : "Mallens version som ett heltal, till exempel 1. Motsvarar templateVersion, som är ett heltal i tjänstekontraktet. Ingår i den versionerade kanoniska adressen `url|version`.",
      "min" : 1,
      "constraint" : [{
        "key" : "formular-q-2",
        "severity" : "error",
        "human" : "Mallversionen ska vara ett heltal, eftersom templateVersion är ett heltal i tjänstekontraktet.",
        "expression" : "matches('^[0-9]+$')",
        "source" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-questionnaire"
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "templateVersion"
      }]
    },
    {
      "id" : "Questionnaire.name",
      "path" : "Questionnaire.name",
      "short" : "Maskinläsbart namn (formName)",
      "definition" : "Maskinläsbart namn på mallen. Motsvarar formName.",
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "formName"
      }]
    },
    {
      "id" : "Questionnaire.title",
      "path" : "Questionnaire.title",
      "short" : "Rubrik som visas för invånaren (formTitle)",
      "definition" : "Mallens rubrik, som visas för invånaren. Motsvarar formTitle.",
      "min" : 1,
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "formTitle"
      }]
    },
    {
      "id" : "Questionnaire.status",
      "path" : "Questionnaire.status",
      "short" : "Publiceringsstatus: draft | active | retired",
      "definition" : "Mallens publiceringsstatus. Unpublished och Pending blir draft, Published blir active och Archived blir retired. Koden unknown används inte.",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "publishStatus"
      }]
    },
    {
      "id" : "Questionnaire.description",
      "path" : "Questionnaire.description",
      "short" : "Beskrivning och instruktion till invånaren (description)",
      "definition" : "Beskrivning och instruktion som visas för invånaren, till exempel \"Besvara formuläret före ditt besök.\" Motsvarar description.",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "description"
      }]
    },
    {
      "id" : "Questionnaire.useContext",
      "path" : "Questionnaire.useContext",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "code"
        }],
        "rules" : "open"
      }
    },
    {
      "id" : "Questionnaire.useContext:formularKategori",
      "path" : "Questionnaire.useContext",
      "sliceName" : "formularKategori",
      "short" : "Formulärkategori (category)",
      "definition" : "Formulärets kategori. Motsvarar category. Se sidan Mappning till profiler om kodverkets status.",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "category"
      }]
    },
    {
      "id" : "Questionnaire.useContext:formularKategori.code",
      "path" : "Questionnaire.useContext.code",
      "patternCoding" : {
        "system" : "http://terminology.hl7.org/CodeSystem/usage-context-type",
        "code" : "topic"
      }
    },
    {
      "id" : "Questionnaire.useContext:formularKategori.value[x]",
      "path" : "Questionnaire.useContext.value[x]",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "binding" : {
        "strength" : "example",
        "valueSet" : "https://fhir.inera.se/ig/formular-r5/ValueSet/formular-kategori"
      }
    },
    {
      "id" : "Questionnaire.useContext:delningOmrade",
      "path" : "Questionnaire.useContext",
      "sliceName" : "delningOmrade",
      "short" : "Område som mallen delas inom (templatePropagate)",
      "definition" : "Mallen delas inom området. SE betyder att mallen delas nationellt. Ett län anges med sin kod enligt ISO 3166-2, till exempel SE-AB. Motsvarar templatePropagate med propagate = true: utan countycodes blir det SE, och varje länskod i countycodes blir ett län. En mall som delas nationellt avgränsas inte till län (regeln formular-q-3).",
      "min" : 0,
      "max" : "*",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "templatePropagate (propagate, countycodes)"
      }]
    },
    {
      "id" : "Questionnaire.useContext:delningOmrade.code",
      "path" : "Questionnaire.useContext.code",
      "patternCoding" : {
        "system" : "http://terminology.hl7.org/CodeSystem/usage-context-type",
        "code" : "jurisdiction"
      }
    },
    {
      "id" : "Questionnaire.useContext:delningOmrade.value[x]",
      "path" : "Questionnaire.useContext.value[x]",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://fhir.inera.se/ig/formular-r5/ValueSet/formular-delningsomrade"
      }
    },
    {
      "id" : "Questionnaire.useContext:delningVardgivare",
      "path" : "Questionnaire.useContext",
      "sliceName" : "delningVardgivare",
      "short" : "Vårdgivare som mallen delas med (careProviders i Formulärmotorns API)",
      "definition" : "Vårdgivare som mallen delas med, angiven med HSA-id. Referensen får vara logisk, som i extensionen healthcare-facility. Delning med vårdgivare finns i Formulärmotorns API (careProviders) men inte i tjänstekontraktet.",
      "min" : 0,
      "max" : "*",
      "mustSupport" : true
    },
    {
      "id" : "Questionnaire.useContext:delningVardgivare.code",
      "path" : "Questionnaire.useContext.code",
      "patternCoding" : {
        "system" : "https://fhir.inera.se/ig/formular-r5/CodeSystem/formular-kontexttyp",
        "code" : "vardgivare"
      }
    },
    {
      "id" : "Questionnaire.useContext:delningVardgivare.value[x]",
      "path" : "Questionnaire.useContext.value[x]",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-organization"]
      }],
      "constraint" : [{
        "key" : "formular-1",
        "severity" : "error",
        "human" : "Referensen ska innehålla reference eller identifier (logisk referens med HSA-id tillåten).",
        "expression" : "reference.exists() or identifier.exists()",
        "source" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-questionnaire"
      }]
    },
    {
      "id" : "Questionnaire.purpose",
      "path" : "Questionnaire.purpose",
      "short" : "Beskrivning för vårdpersonal (descriptionInternal)",
      "definition" : "Beskrivning för vårdpersonal. Visas inte för invånaren. Motsvarar descriptionInternal.",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "descriptionInternal"
      }]
    },
    {
      "id" : "Questionnaire.code",
      "path" : "Questionnaire.code",
      "short" : "Kod för hela formuläret (code)",
      "definition" : "Kod som klassificerar formuläret som helhet, till exempel en LOINC-kod för ett standardiserat instrument. Motsvarar code (codeValue och codeSystem) på mallnivå.",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "code"
      }]
    },
    {
      "id" : "Questionnaire.item",
      "path" : "Questionnaire.item",
      "short" : "Sida → frågeblock → fråga",
      "definition" : "Mallens frågestruktur. Första nivån är sidor (TemplatePageType), andra nivån frågeblock (TemplateQuestionBlockType) och tredje nivån frågor (TemplateQuestionType). Sidor och frågeblock har type = group.",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "pages / questionBlocks / questions"
      }]
    },
    {
      "id" : "Questionnaire.item.linkId",
      "path" : "Questionnaire.item.linkId",
      "short" : "Stabil identifierare för sidan, blocket eller frågan",
      "mustSupport" : true
    },
    {
      "id" : "Questionnaire.item.code",
      "path" : "Questionnaire.item.code",
      "short" : "Kod för frågan (code)",
      "definition" : "Kod som anger frågans betydelse, till exempel en SNOMED CT- eller LOINC-kod. Motsvarar code (codeValue och codeSystem) på frågan. codeSystem anges som OID i tjänstekontraktet och skrivs som `urn:oid:` följt av OID:n i system, om det inte finns en känd FHIR-adress för kodsystemet.",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "TemplateQuestionType.code"
      }]
    },
    {
      "id" : "Questionnaire.item.text",
      "path" : "Questionnaire.item.text",
      "short" : "Frågetext (subject)",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "TemplateQuestionType.subject"
      }]
    },
    {
      "id" : "Questionnaire.item.type",
      "path" : "Questionnaire.item.type",
      "short" : "Frågetyp",
      "definition" : "Frågans typ. En fråga med kodade svarsalternativ har type = coding. En fråga med svarsalternativ utan kod har type = string. Se sidan Mappning mot forminteraction 2.1.",
      "mustSupport" : true
    },
    {
      "id" : "Questionnaire.item.enableWhen",
      "path" : "Questionnaire.item.enableWhen",
      "short" : "Villkor för att frågan visas (questionSuperior)",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "TemplateQuestionType.questionSuperior"
      }]
    },
    {
      "id" : "Questionnaire.item.required",
      "path" : "Questionnaire.item.required",
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "TemplateQuestionType.mandatory"
      }]
    },
    {
      "id" : "Questionnaire.item.maxLength",
      "path" : "Questionnaire.item.maxLength",
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "TemplateQuestionType.answerMaxLength"
      }]
    },
    {
      "id" : "Questionnaire.item.answerConstraint",
      "path" : "Questionnaire.item.answerConstraint",
      "short" : "Hur svarsalternativen begränsar svaret",
      "definition" : "Ska anges när answerOption finns. optionsOnly för en stängd lista och optionsOrString när invånaren även kan skriva ett eget svar.",
      "mustSupport" : true
    },
    {
      "id" : "Questionnaire.item.answerOption",
      "path" : "Questionnaire.item.answerOption",
      "short" : "Svarsalternativ (answerAlternatives)",
      "definition" : "Fördefinierade svarsalternativ. Har svarsalternativen en kod i tjänstekontraktet (AnswerAlternativeType.code) anges de som valueCoding med system, code och alternativets text som display. Saknar de kod anges de som valueString med alternativets text.",
      "constraint" : [{
        "key" : "formular-q-1",
        "severity" : "error",
        "human" : "Ett svarsalternativ av typen Coding ska ha system.",
        "expression" : "value.ofType(Coding).exists() implies value.ofType(Coding).system.exists()",
        "source" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-questionnaire"
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "TemplateQuestionType.answerAlternatives"
      }]
    },
    {
      "id" : "Questionnaire.item.answerOption.value[x]",
      "path" : "Questionnaire.item.answerOption.value[x]",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formtemplatetype",
        "map" : "AnswerAlternativeType.code + alternativeValue"
      }]
    }]
  }
}

```
