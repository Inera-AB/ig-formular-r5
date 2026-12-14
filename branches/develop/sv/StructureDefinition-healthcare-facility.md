# Vårdenhet - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Extension: Vårdenhet 

**Context of Use**

**Usage info**

**Användningar:**

* Använd denna Extension: [Formulärmall](StructureDefinition-formular-questionnaire.md)
* Exempel för denna Extension: [Halsodeklaration](Questionnaire-halsodeklaration.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-healthcare-facility.json)

### Formella vyer av extensioninnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

#### Begränsningar

#### Begränsningar

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

 **Differentialvy** 

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

#### Begränsningar

 **Ögonblicksbildsvy** 

#### Begränsningar

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-healthcare-facility.csv), [Excel](../StructureDefinition-healthcare-facility.xlsx), [Schematron](../StructureDefinition-healthcare-facility.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "healthcare-facility",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/healthcare-facility",
  "version" : "1.0.0",
  "name" : "HealthcareFacility",
  "title" : "Vårdenhet",
  "status" : "draft",
  "date" : "2026-12-14T12:46:51+00:00",
  "publisher" : "Inera AB",
  "description" : "Den vårdenhet som äger/tillhandahåller formulärmallen. Motsvarar healthCareFacilityUnit. Referensen får vara logisk: eftersom det saknas ett nationellt FHIR-register över organisationer tillåts antingen en direkt referens (reference) eller en logisk referens via identifier (HSA-id) — minst en av dem SKA finnas (invariant formular-1).",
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
    "expression" : "Questionnaire"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Vårdenhet",
      "definition" : "Den vårdenhet som äger/tillhandahåller formulärmallen. Motsvarar healthCareFacilityUnit. Referensen får vara logisk: eftersom det saknas ett nationellt FHIR-register över organisationer tillåts antingen en direkt referens (reference) eller en logisk referens via identifier (HSA-id) — minst en av dem SKA finnas (invariant formular-1)."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/healthcare-facility"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "short" : "Vårdenhet (direkt eller logisk referens med HSA-id)",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-organization"]
      }],
      "constraint" : [{
        "key" : "formular-1",
        "severity" : "error",
        "human" : "Referensen ska innehålla reference eller identifier (logisk referens med HSA-id tillåten).",
        "expression" : "reference.exists() or identifier.exists()",
        "source" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/healthcare-facility"
      }],
      "mustSupport" : true
    }]
  }
}

```
