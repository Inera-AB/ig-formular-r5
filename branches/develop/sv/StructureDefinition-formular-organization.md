# Organization (spegling av SEBaseOrganization) - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Resursprofil: Organization (spegling av SEBaseOrganization) 

**Användningar:**

* Referera till denna Profil: [PractitionerRole (spegling av SEBasePractitionerRole)](StructureDefinition-formular-practitioner-role.md), [Formulärmall](StructureDefinition-formular-questionnaire.md), [Formulärutskick](StructureDefinition-formular-request.md) and [Vårdenhet](StructureDefinition-healthcare-facility.md)
* Exempel för denna Profil: [Testvårdcentralen](Organization-organization-vardenhet-exempel.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-formular-organization.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Organization](http://hl7.org/fhir/R5/organization.html) 

#### Terminologibindningar (differential)

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Organization](http://hl7.org/fhir/R5/organization.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [Organization](http://hl7.org/fhir/R5/organization.html) 

#### Terminologibindningar (differential)

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Organization](http://hl7.org/fhir/R5/organization.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-formular-organization.csv), [Excel](../StructureDefinition-formular-organization.xlsx), [Schematron](../StructureDefinition-formular-organization.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "formular-organization",
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-organization",
  "version" : "1.0.0",
  "name" : "IneraFormularOrganization",
  "title" : "Organization (spegling av SEBaseOrganization)",
  "status" : "draft",
  "date" : "2026-12-14T12:46:51+00:00",
  "publisher" : "Inera AB",
  "description" : "R5-spegling av HL7 Swedens basprofil SEBaseOrganization (hl7se.fhir.base 1.1.0, FHIR R4). Speglar identifier-slicing (HSA-id och organisationsnummer) samt type-bindningen till HSA-verksamhetskoder. Används för vårdgivare och vårdenheter i formulärflödet (beställande enhet, mallägande enhet). Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler.",
  "purpose" : "Svensk basprofilering i R5 av vårdgivare och vårdenheter i formulärflödet.",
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
  "type" : "Organization",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Organization",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Organization",
      "path" : "Organization"
    },
    {
      "id" : "Organization.identifier",
      "path" : "Organization.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "Slicing för svenska organisationsidentifierare",
        "rules" : "open"
      },
      "short" : "Svenska organisationsidentifierare"
    },
    {
      "id" : "Organization.identifier:hsaid",
      "path" : "Organization.identifier",
      "sliceName" : "hsaid",
      "short" : "HSA-id",
      "definition" : "Organisationens/vårdenhetens HSA-id ur HSA-katalogen. Det är den identifierare som formulärflödet använder.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Organization.identifier:hsaid.type",
      "path" : "Organization.identifier.type",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
          "code" : "PRN"
        }]
      }
    },
    {
      "id" : "Organization.identifier:hsaid.system",
      "path" : "Organization.identifier.system",
      "min" : 1,
      "patternUri" : "urn:oid:1.2.752.29.4.19"
    },
    {
      "id" : "Organization.identifier:organizationIdentifier",
      "path" : "Organization.identifier",
      "sliceName" : "organizationIdentifier",
      "short" : "Organisationsnummer",
      "definition" : "Organisationsnummer från Bolagsverket/Skatteverket.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Organization.identifier:organizationIdentifier.type",
      "path" : "Organization.identifier.type",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
          "code" : "XX"
        }]
      }
    },
    {
      "id" : "Organization.identifier:organizationIdentifier.system",
      "path" : "Organization.identifier.system",
      "min" : 1,
      "patternUri" : "urn:oid:2.5.4.97"
    },
    {
      "id" : "Organization.type",
      "path" : "Organization.type",
      "short" : "Verksamhetstyp (HSA verksamhetskod)",
      "definition" : "Organisationens verksamhetstyp enligt HSA:s verksamhetskoder (SEBaseHSAVerksamhetVS).",
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseHSAVerksamhetVS"
      }
    },
    {
      "id" : "Organization.name",
      "path" : "Organization.name",
      "short" : "Organisationens/vårdenhetens namn",
      "mustSupport" : true
    }]
  }
}

```
