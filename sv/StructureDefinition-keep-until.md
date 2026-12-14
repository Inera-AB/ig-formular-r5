# Sparas till - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Extension: Sparas till 

**Context of Use**

**Usage info**

**Användningar:**

* Använd denna Extension: [Formulärutskick](StructureDefinition-formular-request.md)
* Exempel för denna Extension: [ServiceRequest/servicerequest-exempel](ServiceRequest-servicerequest-exempel.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-keep-until.json)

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

 

Andra representationer av profilen: [CSV](../StructureDefinition-keep-until.csv), [Excel](../StructureDefinition-keep-until.xlsx), [Schematron](../StructureDefinition-keep-until.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "keep-until",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/keep-until",
  "version" : "1.0.0",
  "name" : "KeepUntil",
  "title" : "Sparas till",
  "status" : "draft",
  "date" : "2026-12-14T12:44:20+00:00",
  "publisher" : "Inera AB",
  "description" : "Datum för hur länge formuläret ska sparas i Formulärtjänsten innan det gallras eller arkiveras. Saknas extensionen sparas formuläret tills vidare. Det är den personuppgiftsansvarige som ansvarar för att formulär gallras. Motsvarar keepUntil i FormRequestType, där ett tomt värde betyder tills vidare. Varken ServiceRequest eller QuestionnaireResponse har ett element för hur länge information sparas.",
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
      "short" : "Sparas till",
      "definition" : "Datum för hur länge formuläret ska sparas i Formulärtjänsten innan det gallras eller arkiveras. Saknas extensionen sparas formuläret tills vidare. Det är den personuppgiftsansvarige som ansvarar för att formulär gallras. Motsvarar keepUntil i FormRequestType, där ett tomt värde betyder tills vidare. Varken ServiceRequest eller QuestionnaireResponse har ett element för hur länge information sparas."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/keep-until"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "short" : "Datum för hur länge formuläret sparas",
      "min" : 1,
      "type" : [{
        "code" : "date"
      }],
      "mustSupport" : true
    }]
  }
}

```
