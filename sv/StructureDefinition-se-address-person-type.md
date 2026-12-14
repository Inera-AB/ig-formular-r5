# Officiell adresstyp (spegling av SEBaseAddressPersonExtension) - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Extension: Officiell adresstyp (spegling av SEBaseAddressPersonExtension) 

**Context of Use**

**Usage info**

**Användningar:**

* Använd denna Extension: [Practitioner (spegling av SEBasePractitioner)](StructureDefinition-formular-practitioner.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-se-address-person-type.json)

### Formella vyer av extensioninnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

#### Terminologibindningar (differential)

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

 **Differentialvy** 

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

#### Terminologibindningar (differential)

 **Ögonblicksbildsvy** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Extension](http://hl7.org/fhir/R5/extensibility.html#Extension) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-se-address-person-type.csv), [Excel](../StructureDefinition-se-address-person-type.xlsx), [Schematron](../StructureDefinition-se-address-person-type.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "se-address-person-type",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-type-characteristics",
    "valueCode" : "can-bind"
  }],
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/se-address-person-type",
  "version" : "1.0.0",
  "name" : "SEAddressPersonType",
  "title" : "Officiell adresstyp (spegling av SEBaseAddressPersonExtension)",
  "status" : "draft",
  "date" : "2026-12-14T12:44:20+00:00",
  "publisher" : "Inera AB",
  "description" : "R5-spegling av HL7 Swedens SEBaseAddressPersonExtension (hl7se.fhir.base 1.1.0, FHIR R4). Anger adressens officiella typ — folkbokföringsadress, särskild postadress m.m. — enligt SEBaseAddressPersonVS. Speglingen har egen kanonisk adress eftersom en R4-extension inte kan användas i en R5-IG.",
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
    "expression" : "Address"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Officiell adresstyp (spegling av SEBaseAddressPersonExtension)",
      "definition" : "R5-spegling av HL7 Swedens SEBaseAddressPersonExtension (hl7se.fhir.base 1.1.0, FHIR R4). Anger adressens officiella typ — folkbokföringsadress, särskild postadress m.m. — enligt SEBaseAddressPersonVS. Speglingen har egen kanonisk adress eftersom en R4-extension inte kan användas i en R5-IG."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/se-address-person-type"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "short" : "Adresstyp enligt SEBaseAddressPersonVS",
      "definition" : "Adressens officiella typ. SEBase binder med styrkan required. Här används preferred eftersom R4-värdemängden inte kan läsas in i en R5-IG.",
      "min" : 1,
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseAddressPersonVS"
      }
    }]
  }
}

```
