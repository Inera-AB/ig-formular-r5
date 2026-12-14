# Formulärutskick - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Resursprofil: Formulärutskick 

**Användningar:**

* Referera till denna Profil: [Formulärsvar](StructureDefinition-formular-response.md)
* Exempel för denna Profil: [ServiceRequest/servicerequest-exempel](ServiceRequest-servicerequest-exempel.md)
* CapabilityStatements som använder denna Profil: [Formulärtjänsten som FHIR-server (krav)](CapabilityStatement-formulartjansten-server.md) and [Vårdsystem som FHIR-klient (krav)](CapabilityStatement-vardsystem-klient.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-formular-request.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [ServiceRequest](http://hl7.org/fhir/R5/servicerequest.html) 

#### Terminologibindningar (differential)

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [ServiceRequest](http://hl7.org/fhir/R5/servicerequest.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [ServiceRequest](http://hl7.org/fhir/R5/servicerequest.html) 

#### Terminologibindningar (differential)

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [ServiceRequest](http://hl7.org/fhir/R5/servicerequest.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-formular-request.csv), [Excel](../StructureDefinition-formular-request.xlsx), [Schematron](../StructureDefinition-formular-request.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "formular-request",
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-request",
  "version" : "1.0.0",
  "name" : "IneraFormularRequest",
  "title" : "Formulärutskick",
  "status" : "draft",
  "date" : "2026-12-14T12:44:20+00:00",
  "publisher" : "Inera AB",
  "description" : "Begäran om att en patient ska besvara en formulärmall (formulärutskick). Ett utskick motsvarar en FormRequestType i CreateFormRequest i tjänstekontraktet infrastructure:eservicesupply:forminteraction 2.1. Flera begäran i samma anrop blir flera ServiceRequest.\n\nUtskickets status sätts av Formulärtjänsten. Vårdsystemet skapar utskicket och kan sedan bara läsa det. Statusmodellen beskrivs på sidan [Mappning till profiler](mappings.html).",
  "fhirVersion" : "5.0.0",
  "mapping" : [{
    "identity" : "forminteraction-formrequesttype",
    "uri" : "http://rivta.se/domains/infrastructure_eservicesupply_forminteraction/formRequestType|2.1",
    "name" : "forminteraction 2.1 — FormRequestType"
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
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 V2 Mapping"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "quick",
    "uri" : "http://siframework.org/cqf",
    "name" : "Quality Improvement and Clinical Knowledge (QUICK)"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "ServiceRequest",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/ServiceRequest",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "ServiceRequest",
      "path" : "ServiceRequest",
      "mapping" : [{
        "identity" : "forminteraction-formrequesttype",
        "map" : "CreateFormRequest.formRequests"
      }]
    },
    {
      "id" : "ServiceRequest.extension",
      "path" : "ServiceRequest.extension",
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
      "id" : "ServiceRequest.extension:questionnaireCanonical",
      "path" : "ServiceRequest.extension",
      "sliceName" : "questionnaireCanonical",
      "short" : "Formulärmallen som ska besvaras (templateId, templateVersion)",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/questionnaire-canonical"]
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formrequesttype",
        "map" : "templateId + templateVersion"
      }]
    },
    {
      "id" : "ServiceRequest.extension:clinicalProcessInterestId",
      "path" : "ServiceRequest.extension",
      "sliceName" : "clinicalProcessInterestId",
      "short" : "Hälsoärende (clinicalProcessInterestId)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/clinical-process-interest-id"]
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formrequesttype",
        "map" : "clinicalProcessInterestId"
      }]
    },
    {
      "id" : "ServiceRequest.extension:keepUntil",
      "path" : "ServiceRequest.extension",
      "sliceName" : "keepUntil",
      "short" : "Hur länge formuläret sparas (keepUntil)",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/keep-until"]
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formrequesttype",
        "map" : "keepUntil"
      }]
    },
    {
      "id" : "ServiceRequest.identifier",
      "path" : "ServiceRequest.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "formId skiljs från andra identifierare genom sitt system.",
        "rules" : "open"
      },
      "short" : "Utskickets identifierare",
      "definition" : "Identifierare för utskicket. Formulärtjänsten lägger till formulärinstansens formId. Vårdsystemet kan också ange egna identifierare, med ett eget system.",
      "mustSupport" : true
    },
    {
      "id" : "ServiceRequest.identifier:formId",
      "path" : "ServiceRequest.identifier",
      "sliceName" : "formId",
      "short" : "Formulärinstansens id (formId)",
      "definition" : "Det formId som Formulärtjänsten tilldelar formulärinstansen när utskicket skapas.",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formrequesttype",
        "map" : "CreateFormRequestResponse.formId"
      }]
    },
    {
      "id" : "ServiceRequest.identifier:formId.system",
      "path" : "ServiceRequest.identifier.system",
      "min" : 1,
      "patternUri" : "https://fhir.inera.se/ig/formular-r5/NamingSystem/form-id"
    },
    {
      "id" : "ServiceRequest.identifier:formId.value",
      "path" : "ServiceRequest.identifier.value",
      "min" : 1
    },
    {
      "id" : "ServiceRequest.status",
      "path" : "ServiceRequest.status",
      "short" : "active | completed | revoked | entered-in-error",
      "definition" : "Utskickets status. Sätts av Formulärtjänsten. Se statusmodellen på sidan Mappning till profiler.",
      "mustSupport" : true
    },
    {
      "id" : "ServiceRequest.intent",
      "path" : "ServiceRequest.intent",
      "short" : "Alltid order",
      "patternCode" : "order"
    },
    {
      "id" : "ServiceRequest.code",
      "path" : "ServiceRequest.code",
      "binding" : {
        "strength" : "example",
        "description" : "Används inte. Formulärmallen anges med extensionen questionnaire-canonical.",
        "valueSet" : "http://hl7.org/fhir/ValueSet/procedure-code"
      }
    },
    {
      "id" : "ServiceRequest.subject",
      "path" : "ServiceRequest.subject",
      "short" : "Patienten som ska besvara formuläret (subjectOfCare)",
      "definition" : "Patienten som utskicket gäller. Ett utskick riktas alltid till en identifierad patient. Tjänstekontraktet tillåter anonyma utskick, men de ingår inte i den här versionen.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-patient"]
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formrequesttype",
        "map" : "subjectOfCare"
      }]
    },
    {
      "id" : "ServiceRequest.occurrence[x]",
      "path" : "ServiceRequest.occurrence[x]",
      "short" : "Sista svarsdag (expireDate)",
      "definition" : "När formuläret ska vara besvarat. occurrenceDateTime anger sista svarsdag. occurrencePeriod anger en svarsperiod där end är sista svarsdag.",
      "min" : 1,
      "type" : [{
        "code" : "dateTime"
      },
      {
        "code" : "Period"
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formrequesttype",
        "map" : "expireDate"
      }]
    },
    {
      "id" : "ServiceRequest.authoredOn",
      "path" : "ServiceRequest.authoredOn",
      "short" : "När utskicket skapades",
      "mustSupport" : true
    },
    {
      "id" : "ServiceRequest.requester",
      "path" : "ServiceRequest.requester",
      "short" : "Beställande vårdenhet eller vårdpersonal (healthcare_facility_CareUnit)",
      "definition" : "Den som beställer utskicket: vårdenheten (Organization) eller vårdpersonal i sitt medarbetaruppdrag (PractitionerRole), där uppdraget anger vårdenheten.",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-practitioner-role",
        "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-organization"]
      }],
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formrequesttype",
        "map" : "healthcare_facility_CareUnit"
      }]
    },
    {
      "id" : "ServiceRequest.performer",
      "path" : "ServiceRequest.performer",
      "short" : "Den som ska fylla i formuläret, om annan än patienten",
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-patient",
        "http://hl7.org/fhir/StructureDefinition/RelatedPerson"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "ServiceRequest.patientInstruction",
      "path" : "ServiceRequest.patientInstruction",
      "short" : "Text till patienten (formText)",
      "definition" : "Text för just det här utskicket som visas för patienten tillsammans med formuläret. Motsvarar formText.",
      "mustSupport" : true,
      "mapping" : [{
        "identity" : "forminteraction-formrequesttype",
        "map" : "formText"
      }]
    }]
  }
}

```
