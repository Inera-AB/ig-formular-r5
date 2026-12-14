# Practitioner (spegling av SEBasePractitioner) - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Resursprofil: Practitioner (spegling av SEBasePractitioner) 

**Användningar:**

* Referera till denna Profil: [PractitionerRole (spegling av SEBasePractitionerRole)](StructureDefinition-formular-practitioner-role.md)
* Exempel för denna Profil: [Practitioner/practitioner-exempel](Practitioner-practitioner-exempel.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-formular-practitioner.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Practitioner](http://hl7.org/fhir/R5/practitioner.html) 

#### Terminologibindningar (differential)

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Practitioner](http://hl7.org/fhir/R5/practitioner.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [Practitioner](http://hl7.org/fhir/R5/practitioner.html) 

#### Terminologibindningar (differential)

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Practitioner](http://hl7.org/fhir/R5/practitioner.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-formular-practitioner.csv), [Excel](../StructureDefinition-formular-practitioner.xlsx), [Schematron](../StructureDefinition-formular-practitioner.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "formular-practitioner",
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-practitioner",
  "version" : "1.0.0",
  "name" : "IneraFormularPractitioner",
  "title" : "Practitioner (spegling av SEBasePractitioner)",
  "status" : "draft",
  "date" : "2026-12-14T12:44:20+00:00",
  "publisher" : "Inera AB",
  "description" : "R5-spegling av HL7 Swedens basprofil SEBasePractitioner (hl7se.fhir.base 1.1.0, FHIR R4). Speglar identifier-slicing (HSA-id), name-kardinalitet samt qualification-slicing (förskrivarkod, legitimationskod, HOSP/SOSNYK/SKR-yrkeskoder och HSA-befattning). Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler.",
  "purpose" : "Svensk basprofilering i R5 av vårdpersonal i formulärflödet.",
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
  "type" : "Practitioner",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Practitioner",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Practitioner",
      "path" : "Practitioner"
    },
    {
      "id" : "Practitioner.identifier",
      "path" : "Practitioner.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "Slicing för svensk personalidentifierare (HSA-id)",
        "rules" : "open"
      },
      "short" : "Svenska personalidentifierare"
    },
    {
      "id" : "Practitioner.identifier:hsaid",
      "path" : "Practitioner.identifier",
      "sliceName" : "hsaid",
      "short" : "HSA-id",
      "definition" : "Personens HSA-id ur HSA-katalogen.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Practitioner.identifier:hsaid.type",
      "path" : "Practitioner.identifier.type",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
          "code" : "PRN"
        }]
      }
    },
    {
      "id" : "Practitioner.identifier:hsaid.system",
      "path" : "Practitioner.identifier.system",
      "min" : 1,
      "patternUri" : "urn:oid:1.2.752.29.4.19"
    },
    {
      "id" : "Practitioner.name",
      "path" : "Practitioner.name",
      "short" : "Personens namn (högst ett)",
      "definition" : "Personens officiella namn. SEBasePractitioner begränsar name till högst en förekomst; kardinaliteten speglas här. Datatypsprofilen SEBaseHumanName ingår inte i speglingen.",
      "max" : "1"
    },
    {
      "id" : "Practitioner.address.extension:officialAddressType",
      "path" : "Practitioner.address.extension",
      "sliceName" : "officialAddressType",
      "short" : "Officiell adresstyp",
      "definition" : "Adresstyp enligt SEBaseAddressPersonVS (folkbokföringsadress, särskild postadress m.m.).",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/se-address-person-type"]
      }]
    },
    {
      "id" : "Practitioner.qualification.identifier",
      "path" : "Practitioner.qualification.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "rules" : "open"
      },
      "short" : "Identifierare för behörighet (förskrivarkod, legitimationskod)"
    },
    {
      "id" : "Practitioner.qualification.identifier:prescriber",
      "path" : "Practitioner.qualification.identifier",
      "sliceName" : "prescriber",
      "short" : "Förskrivarkod",
      "definition" : "Socialstyrelsens förskrivarkod.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Practitioner.qualification.identifier:prescriber.system",
      "path" : "Practitioner.qualification.identifier.system",
      "min" : 1,
      "patternUri" : "urn:oid:1.2.752.116.3.1.2"
    },
    {
      "id" : "Practitioner.qualification.identifier:legitimation",
      "path" : "Practitioner.qualification.identifier",
      "sliceName" : "legitimation",
      "short" : "Legitimationskod",
      "definition" : "Socialstyrelsens legitimationskod.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Practitioner.qualification.identifier:legitimation.system",
      "path" : "Practitioner.qualification.identifier.system",
      "min" : 1,
      "patternUri" : "urn:oid:1.2.752.116.3.1.1"
    },
    {
      "id" : "Practitioner.qualification.code.coding",
      "path" : "Practitioner.qualification.code.coding",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "rules" : "open"
      },
      "short" : "Kvalifikationskoder (HOSP, SOSNYK, SKR-yrke, HSA-befattning)"
    },
    {
      "id" : "Practitioner.qualification.code.coding:hosp",
      "path" : "Practitioner.qualification.code.coding",
      "sliceName" : "hosp",
      "short" : "Legitimerat yrke (HOSP)",
      "definition" : "Legitimerat yrke enligt Socialstyrelsens HOSP-register.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Practitioner.qualification.code.coding:hosp.system",
      "path" : "Practitioner.qualification.code.coding.system",
      "min" : 1,
      "patternUri" : "urn:oid:1.2.752.116.3.1.3"
    },
    {
      "id" : "Practitioner.qualification.code.coding:hosp.code",
      "path" : "Practitioner.qualification.code.coding.code",
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseHOSPLegitimationsYrkeVS"
      }
    },
    {
      "id" : "Practitioner.qualification.code.coding:sosnyk",
      "path" : "Practitioner.qualification.code.coding",
      "sliceName" : "sosnyk",
      "short" : "Yrke enligt SOSNYK",
      "definition" : "Yrke enligt Socialstyrelsens nomenklatur för yrkeskategorier (SOSNYK).",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Practitioner.qualification.code.coding:sosnyk.system",
      "path" : "Practitioner.qualification.code.coding.system",
      "min" : 1,
      "patternUri" : "urn:oid:1.2.752.116.1.3.6"
    },
    {
      "id" : "Practitioner.qualification.code.coding:sosnyk.code",
      "path" : "Practitioner.qualification.code.coding.code",
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseSOSNYKVS"
      }
    },
    {
      "id" : "Practitioner.qualification.code.coding:skr-yrke",
      "path" : "Practitioner.qualification.code.coding",
      "sliceName" : "skr-yrke",
      "short" : "Yrke enligt SKR (SNOMED CT)",
      "definition" : "Yrkeskod enligt SKR:s urval ur SNOMED CT.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Practitioner.qualification.code.coding:skr-yrke.system",
      "path" : "Practitioner.qualification.code.coding.system",
      "min" : 1,
      "patternUri" : "http://snomed.info/sct"
    },
    {
      "id" : "Practitioner.qualification.code.coding:skr-yrke.code",
      "path" : "Practitioner.qualification.code.coding.code",
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseSKRYrkeVS"
      }
    },
    {
      "id" : "Practitioner.qualification.code.coding:hsa-befattning",
      "path" : "Practitioner.qualification.code.coding",
      "sliceName" : "hsa-befattning",
      "short" : "Befattning enligt HSA",
      "definition" : "Befattningskod enligt HSA (KV Befattning). Systemet är OID 1.2.752.129.2.2.1.4.",
      "min" : 0,
      "max" : "1",
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseHSABefattningVS"
      }
    },
    {
      "id" : "Practitioner.qualification.code.coding:hsa-befattning.system",
      "path" : "Practitioner.qualification.code.coding.system",
      "min" : 1,
      "patternUri" : "urn:oid:1.2.752.129.2.2.1.4"
    }]
  }
}

```
