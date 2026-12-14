# Formulärtjänsten som FHIR-server (krav) - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## CapabilityStatement: Formulärtjänsten som FHIR-server (krav) 

 [Rå OpenAPI-Swagger-definitionsfil](../formulartjansten-server.openapi.json) | [Ladda ner](../formulartjansten-server.openapi.json) 



## Resource Content

```json
{
  "resourceType" : "CapabilityStatement",
  "id" : "formulartjansten-server",
  "url" : "https://fhir.inera.se/ig/formular-r5/CapabilityStatement/formulartjansten-server",
  "version" : "1.0.0",
  "name" : "FormulartjanstenServer",
  "title" : "Formulärtjänsten som FHIR-server (krav)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-11-16",
  "publisher" : "Inera AB",
  "description" : "Krav på det FHIR R5-API som Formulärtjänsten ska erbjuda anslutande vårdsystem: formulärmallar (Questionnaire), formulärutskick (ServiceRequest) och formulärsvar (QuestionnaireResponse). Tjänstens faktiska förmåga anges av den CapabilityStatement som servern returnerar på /metadata.",
  "kind" : "requirements",
  "fhirVersion" : "5.0.0",
  "format" : ["json", "xml"],
  "rest" : [{
    "mode" : "server",
    "documentation" : "Se sidan REST-interaktioner och sökparametrar för hur interaktionerna används.",
    "security" : {
      "description" : "Se sidan Säkerhet och behörighet."
    },
    "resource" : [{
      "type" : "Questionnaire",
      "supportedProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-questionnaire"],
      "documentation" : "Formulärmallar. Vårdsystem med behörighet kan skapa och uppdatera mallar. En ändring av en publicerad mall ger en ny mallversion. En sökning ger bara mallar som den anropande vårdenheten får använda: egna mallar och mallar som delas med vårdenheten nationellt, inom länet eller via vårdgivaren.",
      "interaction" : [{
        "code" : "create"
      },
      {
        "code" : "update"
      },
      {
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
        "documentation" : "Mallversion. Används tillsammans med url."
      },
      {
        "name" : "status",
        "definition" : "http://hl7.org/fhir/SearchParameter/CanonicalResource-status",
        "type" : "token",
        "documentation" : "Publiceringsstatus."
      },
      {
        "name" : "context",
        "definition" : "http://hl7.org/fhir/SearchParameter/CanonicalResource-context",
        "type" : "token",
        "documentation" : "Formulärkategori eller delningsområde."
      },
      {
        "name" : "context-type-value",
        "definition" : "http://hl7.org/fhir/SearchParameter/CanonicalResource-context-type-value",
        "type" : "composite",
        "documentation" : "Kategori eller delningsområde tillsammans med typen topic eller jurisdiction."
      },
      {
        "name" : "title",
        "definition" : "http://hl7.org/fhir/SearchParameter/CanonicalResource-title",
        "type" : "string",
        "documentation" : "Mallens rubrik."
      }]
    },
    {
      "type" : "ServiceRequest",
      "supportedProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-request"],
      "documentation" : "Formulärutskick. Vårdsystemet skapar utskick och kan sedan läsa och söka dem. Status ändras bara av Formulärtjänsten.",
      "interaction" : [{
        "code" : "create"
      },
      {
        "code" : "read"
      },
      {
        "code" : "search-type"
      }],
      "searchParam" : [{
        "name" : "patient",
        "definition" : "http://hl7.org/fhir/SearchParameter/clinical-patient",
        "type" : "reference",
        "documentation" : "Utskick till en viss patient."
      },
      {
        "name" : "requester",
        "definition" : "http://hl7.org/fhir/SearchParameter/ServiceRequest-requester",
        "type" : "reference",
        "documentation" : "Utskick från en viss beställare."
      },
      {
        "name" : "status",
        "definition" : "http://hl7.org/fhir/SearchParameter/ServiceRequest-status",
        "type" : "token",
        "documentation" : "Utskickets status."
      },
      {
        "name" : "identifier",
        "definition" : "http://hl7.org/fhir/SearchParameter/clinical-identifier",
        "type" : "token",
        "documentation" : "Formulärinstansens id."
      }]
    },
    {
      "type" : "QuestionnaireResponse",
      "supportedProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-response"],
      "documentation" : "Formulärsvar. Skapas av Formulärtjänsten när invånaren besvarar formuläret. Vårdsystemet kan läsa, söka och gallra svar.",
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "search-type"
      },
      {
        "code" : "delete"
      }],
      "searchParam" : [{
        "name" : "based-on",
        "definition" : "http://hl7.org/fhir/SearchParameter/QuestionnaireResponse-based-on",
        "type" : "reference",
        "documentation" : "Svar på ett visst utskick."
      },
      {
        "name" : "patient",
        "definition" : "http://hl7.org/fhir/SearchParameter/clinical-patient",
        "type" : "reference",
        "documentation" : "Svar som gäller en viss patient."
      },
      {
        "name" : "status",
        "definition" : "http://hl7.org/fhir/SearchParameter/QuestionnaireResponse-status",
        "type" : "token",
        "documentation" : "Svarets status."
      },
      {
        "name" : "questionnaire",
        "definition" : "http://hl7.org/fhir/SearchParameter/QuestionnaireResponse-questionnaire",
        "type" : "reference",
        "documentation" : "Svar på en viss mall."
      }]
    }]
  }]
}

```
