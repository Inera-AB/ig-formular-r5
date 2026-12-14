# Formulärmall för utskicket - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Extension: Formulärmall för utskicket 

**Context of Use**

**Usage info**

**Användningar:**

* Använd denna Extension: [Formulärutskick](StructureDefinition-formular-request.md)
* Exempel för denna Extension: [ServiceRequest/servicerequest-exempel](ServiceRequest-servicerequest-exempel.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-questionnaire-canonical.json)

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

 

Andra representationer av profilen: [CSV](../StructureDefinition-questionnaire-canonical.csv), [Excel](../StructureDefinition-questionnaire-canonical.xlsx), [Schematron](../StructureDefinition-questionnaire-canonical.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "questionnaire-canonical",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/questionnaire-canonical",
  "version" : "1.0.0",
  "name" : "QuestionnaireCanonical",
  "title" : "Formulärmall för utskicket",
  "status" : "draft",
  "date" : "2026-12-14T12:44:20+00:00",
  "publisher" : "Inera AB",
  "description" : "Pekar ut formulärmallen som ska besvaras i utskicket, som versionerad kanonisk adress `url|version`. ServiceRequest i R5 saknar ett element för en referens till Questionnaire (instantiatesCanonical tillåter bara ActivityDefinition och PlanDefinition). Motsvarar templateId och templateVersion i FormRequestType.",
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
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Formulärmall för utskicket",
      "definition" : "Pekar ut formulärmallen som ska besvaras i utskicket, som versionerad kanonisk adress `url|version`. ServiceRequest i R5 saknar ett element för en referens till Questionnaire (instantiatesCanonical tillåter bara ActivityDefinition och PlanDefinition). Motsvarar templateId och templateVersion i FormRequestType."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/questionnaire-canonical"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "short" : "Versionerad kanonisk adress till mallen",
      "definition" : "Versionerad kanonisk adress `url|version` till en mall som följer profilen formular-questionnaire.",
      "min" : 1,
      "type" : [{
        "code" : "canonical",
        "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/Questionnaire"]
      }],
      "mustSupport" : true
    }]
  }
}

```
