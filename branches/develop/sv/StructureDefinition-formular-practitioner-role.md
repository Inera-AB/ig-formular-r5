# PractitionerRole (spegling av SEBasePractitionerRole) - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Resursprofil: PractitionerRole (spegling av SEBasePractitionerRole) 

**Användningar:**

* Referera till denna Profil: [Formulärutskick](StructureDefinition-formular-request.md) and [Formulärsvar](StructureDefinition-formular-response.md)
* Exempel för denna Profil: [PractitionerRole/practitioner-role-exempel](PractitionerRole-practitioner-role-exempel.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-formular-practitioner-role.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [PractitionerRole](http://hl7.org/fhir/R5/practitionerrole.html) 

#### Terminologibindningar (differential)

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [PractitionerRole](http://hl7.org/fhir/R5/practitionerrole.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [PractitionerRole](http://hl7.org/fhir/R5/practitionerrole.html) 

#### Terminologibindningar (differential)

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [PractitionerRole](http://hl7.org/fhir/R5/practitionerrole.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-formular-practitioner-role.csv), [Excel](../StructureDefinition-formular-practitioner-role.xlsx), [Schematron](../StructureDefinition-formular-practitioner-role.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "formular-practitioner-role",
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-practitioner-role",
  "version" : "1.0.0",
  "name" : "IneraFormularPractitionerRole",
  "title" : "PractitionerRole (spegling av SEBasePractitionerRole)",
  "status" : "draft",
  "date" : "2026-12-14T12:46:51+00:00",
  "publisher" : "Inera AB",
  "description" : "R5-spegling av HL7 Swedens basprofil SEBasePractitionerRole (hl7se.fhir.base 1.1.0, FHIR R4). Speglar identifier-slicing (medarbetaruppdragets HSA-id) samt code/specialty-slicing (SOSNYK, SKR-yrke, HSA-befattning respektive SOSNYK/SKR-specialitet). Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler.",
  "purpose" : "Svensk basprofilering i R5 av vårdpersonalens medarbetaruppdrag i formulärflödet.",
  "fhirVersion" : "5.0.0",
  "mapping" : [{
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
    "identity" : "interface",
    "uri" : "http://hl7.org/fhir/interface",
    "name" : "Interface Pattern"
  },
  {
    "identity" : "servd",
    "uri" : "http://www.omg.org/spec/ServD/1.0/",
    "name" : "ServD"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "PractitionerRole",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/PractitionerRole",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "PractitionerRole",
      "path" : "PractitionerRole"
    },
    {
      "id" : "PractitionerRole.identifier",
      "path" : "PractitionerRole.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "Slicing för medarbetaruppdragets HSA-id",
        "rules" : "open"
      },
      "short" : "Uppdragets identifierare"
    },
    {
      "id" : "PractitionerRole.identifier:hsaid",
      "path" : "PractitionerRole.identifier",
      "sliceName" : "hsaid",
      "short" : "HSA-id för medarbetaruppdraget",
      "definition" : "Medarbetaruppdragets HSA-id ur HSA-katalogen.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "PractitionerRole.identifier:hsaid.type",
      "path" : "PractitionerRole.identifier.type",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
          "code" : "PRN"
        }]
      }
    },
    {
      "id" : "PractitionerRole.identifier:hsaid.system",
      "path" : "PractitionerRole.identifier.system",
      "min" : 1,
      "patternUri" : "urn:oid:1.2.752.29.4.19"
    },
    {
      "id" : "PractitionerRole.practitioner",
      "path" : "PractitionerRole.practitioner",
      "short" : "Personen bakom uppdraget",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-practitioner"]
      }]
    },
    {
      "id" : "PractitionerRole.organization",
      "path" : "PractitionerRole.organization",
      "short" : "Vårdenheten uppdraget gäller",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-organization"]
      }]
    },
    {
      "id" : "PractitionerRole.code.coding",
      "path" : "PractitionerRole.code.coding",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "rules" : "open"
      },
      "short" : "Rollkoder (SOSNYK, SKR-yrke, HSA-befattning)"
    },
    {
      "id" : "PractitionerRole.code.coding:sosnyk",
      "path" : "PractitionerRole.code.coding",
      "sliceName" : "sosnyk",
      "short" : "Yrke enligt SOSNYK",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "PractitionerRole.code.coding:sosnyk.system",
      "path" : "PractitionerRole.code.coding.system",
      "min" : 1,
      "patternUri" : "urn:oid:1.2.752.116.1.3.6"
    },
    {
      "id" : "PractitionerRole.code.coding:sosnyk.code",
      "path" : "PractitionerRole.code.coding.code",
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseSOSNYKVS"
      }
    },
    {
      "id" : "PractitionerRole.code.coding:skr-yrke",
      "path" : "PractitionerRole.code.coding",
      "sliceName" : "skr-yrke",
      "short" : "Yrke enligt SKR (SNOMED CT)",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "PractitionerRole.code.coding:skr-yrke.system",
      "path" : "PractitionerRole.code.coding.system",
      "min" : 1,
      "patternUri" : "http://snomed.info/sct"
    },
    {
      "id" : "PractitionerRole.code.coding:skr-yrke.code",
      "path" : "PractitionerRole.code.coding.code",
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseSKRYrkeVS"
      }
    },
    {
      "id" : "PractitionerRole.code.coding:hsa-befattning",
      "path" : "PractitionerRole.code.coding",
      "sliceName" : "hsa-befattning",
      "short" : "Befattning enligt HSA (KV Befattning)",
      "definition" : "Befattningskod enligt HSA. Systemet är OID 1.2.752.129.2.2.1.4.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "PractitionerRole.code.coding:hsa-befattning.system",
      "path" : "PractitionerRole.code.coding.system",
      "min" : 1,
      "patternUri" : "urn:oid:1.2.752.129.2.2.1.4"
    },
    {
      "id" : "PractitionerRole.code.coding:hsa-befattning.code",
      "path" : "PractitionerRole.code.coding.code",
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseHSABefattningVS"
      }
    },
    {
      "id" : "PractitionerRole.specialty.coding",
      "path" : "PractitionerRole.specialty.coding",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "rules" : "open"
      },
      "short" : "Specialitetskoder (SOSNYK, SKR-specialitet)"
    },
    {
      "id" : "PractitionerRole.specialty.coding:sosnyk",
      "path" : "PractitionerRole.specialty.coding",
      "sliceName" : "sosnyk",
      "short" : "Specialitet enligt SOSNYK",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "PractitionerRole.specialty.coding:sosnyk.system",
      "path" : "PractitionerRole.specialty.coding.system",
      "min" : 1,
      "patternUri" : "urn:oid:1.2.752.116.1.3.6"
    },
    {
      "id" : "PractitionerRole.specialty.coding:sosnyk.code",
      "path" : "PractitionerRole.specialty.coding.code",
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseSOSNYKVS"
      }
    },
    {
      "id" : "PractitionerRole.specialty.coding:skr-yrke",
      "path" : "PractitionerRole.specialty.coding",
      "sliceName" : "skr-yrke",
      "short" : "Specialitet enligt SKR (SNOMED CT)",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "PractitionerRole.specialty.coding:skr-yrke.system",
      "path" : "PractitionerRole.specialty.coding.system",
      "min" : 1,
      "patternUri" : "http://snomed.info/sct"
    },
    {
      "id" : "PractitionerRole.specialty.coding:skr-yrke.code",
      "path" : "PractitionerRole.specialty.coding.code",
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseSKRYrkeSpecialtyVS"
      }
    }]
  }
}

```
