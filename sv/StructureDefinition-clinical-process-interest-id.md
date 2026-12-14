# Hälsoärendeidentitet - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Extension: Hälsoärendeidentitet 

**Context of Use**

**Usage info**

**Användningar:**

* Använd denna Extension: [Formulärutskick](StructureDefinition-formular-request.md) and [Formulärsvar](StructureDefinition-formular-response.md)
* Exempel för denna Extension: [QuestionnaireResponse/questionnaireresponse-exempel](QuestionnaireResponse-questionnaireresponse-exempel.md) and [ServiceRequest/servicerequest-exempel](ServiceRequest-servicerequest-exempel.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-clinical-process-interest-id.json)

### Formella vyer av extensioninnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

#### Begränsningar

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

 **Differentialvy** 

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

 **Ögonblicksbildsvy** 

#### Begränsningar

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-clinical-process-interest-id.csv), [Excel](../StructureDefinition-clinical-process-interest-id.xlsx), [Schematron](../StructureDefinition-clinical-process-interest-id.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "clinical-process-interest-id",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/clinical-process-interest-id",
  "version" : "1.0.0",
  "name" : "ClinicalProcessInterestId",
  "title" : "Hälsoärendeidentitet",
  "status" : "draft",
  "date" : "2026-12-14T12:44:20+00:00",
  "publisher" : "Inera AB",
  "description" : "Identifierare som kopplar formulärutskicket (och i förlängningen formulärsvaret) till ett hälsoärende hos framställaren. Motsvarar clinicalProcessInterestIdType i tjänstekontraktet: framställarens HSA-id i kombination med en för framställaren unik identifierare. Identifier.value bär den sammansatta identiteten; Identifier.assigner kan peka ut den framställande organisationen.",
  "fhirVersion" : "5.0.0",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "complex-type",
  "abstract" : false,
  "context" : [{
    "type" : "element",
    "expression" : "ServiceRequest"
  },
  {
    "type" : "element",
    "expression" : "QuestionnaireResponse"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Hälsoärendeidentitet",
      "definition" : "Identifierare som kopplar formulärutskicket (och i förlängningen formulärsvaret) till ett hälsoärende hos framställaren. Motsvarar clinicalProcessInterestIdType i tjänstekontraktet: framställarens HSA-id i kombination med en för framställaren unik identifierare. Identifier.value bär den sammansatta identiteten; Identifier.assigner kan peka ut den framställande organisationen."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/clinical-process-interest-id"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "short" : "Hälsoärendets identifierare",
      "definition" : "Hälsoärendets identifierare: framställarens HSA-id + unik identifierare (clinicalProcessInterestIdType).",
      "min" : 1,
      "type" : [{
        "code" : "Identifier"
      }],
      "mustSupport" : true
    }]
  }
}

```
