# Vårdsystem som FHIR-klient (krav) - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## CapabilityStatement: Vårdsystem som FHIR-klient (krav) 

 [Rå OpenAPI-Swagger-definitionsfil](../vardsystem-klient.openapi.json) | [Ladda ner](../vardsystem-klient.openapi.json) 



## Resource Content

```json
{
  "resourceType" : "CapabilityStatement",
  "id" : "vardsystem-klient",
  "url" : "https://fhir.inera.se/ig/formular-r5/CapabilityStatement/vardsystem-klient",
  "version" : "1.0.0",
  "name" : "VardsystemKlient",
  "title" : "Vårdsystem som FHIR-klient (krav)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-11-16",
  "publisher" : "Inera AB",
  "description" : "Det ett anslutande vårdsystem minst ska klara: söka och hämta formulärmallar, skapa formulärutskick och hämta formulärsvar på sina utskick. Att skapa mallar och gallra svar är frivilligt.",
  "kind" : "requirements",
  "fhirVersion" : "5.0.0",
  "format" : ["json"],
  "rest" : [{
    "mode" : "client",
    "resource" : [{
      "type" : "Questionnaire",
      "supportedProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-questionnaire"],
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "search-type"
      }],
      "searchParam" : [{
        "name" : "url",
        "definition" : "http://hl7.org/fhir/SearchParameter/CanonicalResource-url",
        "type" : "uri",
        "documentation" : "Mallens kanoniska adress."
      },
      {
        "name" : "version",
        "definition" : "http://hl7.org/fhir/SearchParameter/CanonicalResource-version",
        "type" : "token",
        "documentation" : "Mallversion."
      },
      {
        "name" : "status",
        "definition" : "http://hl7.org/fhir/SearchParameter/CanonicalResource-status",
        "type" : "token",
        "documentation" : "Publiceringsstatus."
      }]
    },
    {
      "type" : "ServiceRequest",
      "supportedProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-request"],
      "interaction" : [{
        "code" : "create"
      },
      {
        "code" : "read"
      }]
    },
    {
      "type" : "QuestionnaireResponse",
      "supportedProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-response"],
      "interaction" : [{
        "code" : "search-type"
      }],
      "searchParam" : [{
        "name" : "based-on",
        "definition" : "http://hl7.org/fhir/SearchParameter/QuestionnaireResponse-based-on",
        "type" : "reference",
        "documentation" : "Svar på ett visst utskick."
      }]
    }]
  }]
}

```
