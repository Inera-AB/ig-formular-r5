# Patient (spegling av SEBasePatient) - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Resursprofil: Patient (spegling av SEBasePatient) 

**Användningar:**

* Referera till denna Profil: [Formulärutskick](StructureDefinition-formular-request.md) and [Formulärsvar](StructureDefinition-formular-response.md)
* Exempel för denna Profil: [Patient/patient-exempel](Patient-patient-exempel.md)

Du kan också kontrollera [användningar i FHIR IG-statistiken](https://packages2.fhir.org/xig/resource/inera.blankett.formular-r5|current/StructureDefinition/StructureDefinition-formular-patient.json)

### Formella vyer av profilinnehåll

 [Beskrivningsdifferentialer, ögonblicksbilder och andra representationer](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tabell med nyckelelement](#tabs-key) 
*  [Differentialtabell](#tabs-diff) 
*  [Ögonblicksbildstabell](#tabs-snap) 
*  [Statistik/referenser](#tabs-summ) 
*  [Alla](#tabs-all) 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Patient](http://hl7.org/fhir/R5/patient.html) 

#### Terminologibindningar (differential)

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Patient](http://hl7.org/fhir/R5/patient.html) 

 **Vy med nyckelelement** 

#### Terminologibindningar

#### Begränsningar

 **Differentialvy** 

Denna struktur är härledd från [Patient](http://hl7.org/fhir/R5/patient.html) 

#### Terminologibindningar (differential)

 **ÖgonblicksbildsvyView** 

#### Terminologibindningar

#### Begränsningar

Denna struktur är härledd från [Patient](http://hl7.org/fhir/R5/patient.html) 

 

Andra representationer av profilen: [CSV](../StructureDefinition-formular-patient.csv), [Excel](../StructureDefinition-formular-patient.xlsx), [Schematron](../StructureDefinition-formular-patient.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "formular-patient",
  "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-patient",
  "version" : "1.0.0",
  "name" : "IneraFormularPatient",
  "title" : "Patient (spegling av SEBasePatient)",
  "status" : "draft",
  "date" : "2026-12-14T12:46:51+00:00",
  "publisher" : "Inera AB",
  "description" : "R5-spegling av HL7 Swedens basprofil SEBasePatient (hl7se.fhir.base 1.1.0, FHIR R4). Begränsningarna (identifier-slicing för personnummer/samordningsnummer/nationellt reservnummer, name-kardinalitet, bindningar) är kopierade från originalet, eftersom en R5-profil inte kan bygga på en R4-profil. Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler.",
  "purpose" : "Svensk basprofilering i R5 av patienten i formulärflödet.",
  "fhirVersion" : "5.0.0",
  "mapping" : [{
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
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
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 V2 Mapping"
  },
  {
    "identity" : "loinc",
    "uri" : "http://loinc.org",
    "name" : "LOINC code for the element"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Patient",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Patient",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Patient",
      "path" : "Patient"
    },
    {
      "id" : "Patient.meta.security",
      "path" : "Patient.meta.security",
      "short" : "Säkerhetsetiketter (t.ex. sekretessmarkering)",
      "definition" : "Säkerhetsetiketter enligt HL7 SE-basens SecurityLabelVS, bl.a. sekretessmarkering och skyddade personuppgifter."
    },
    {
      "id" : "Patient.meta.security.code",
      "path" : "Patient.meta.security.code",
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SecurityLabelVS"
      }
    },
    {
      "id" : "Patient.identifier",
      "path" : "Patient.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "Slicing för svenska patientidentifierare",
        "rules" : "open"
      },
      "short" : "Svenska patientidentifierare"
    },
    {
      "id" : "Patient.identifier:personnummer",
      "path" : "Patient.identifier",
      "sliceName" : "personnummer",
      "short" : "Personnummer",
      "definition" : "Svenskt personnummer enligt E-hälsomyndighetens identifierarsystem.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Patient.identifier:personnummer.system",
      "path" : "Patient.identifier.system",
      "min" : 1,
      "patternUri" : "http://electronichealth.se/identifier/personnummer"
    },
    {
      "id" : "Patient.identifier:samordningsnummer",
      "path" : "Patient.identifier",
      "sliceName" : "samordningsnummer",
      "short" : "Samordningsnummer",
      "definition" : "Svenskt samordningsnummer enligt E-hälsomyndighetens identifierarsystem.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Patient.identifier:samordningsnummer.system",
      "path" : "Patient.identifier.system",
      "min" : 1,
      "patternUri" : "http://electronichealth.se/identifier/samordningsnummer"
    },
    {
      "id" : "Patient.identifier:nationelltReservnummer",
      "path" : "Patient.identifier",
      "sliceName" : "nationelltReservnummer",
      "short" : "Nationellt reservnummer",
      "definition" : "Nationellt reservnummer enligt E-hälsomyndighetens identifierarsystem.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Patient.identifier:nationelltReservnummer.system",
      "path" : "Patient.identifier.system",
      "min" : 1,
      "patternUri" : "http://electronichealth.se/identifier/nationelltReservnummer"
    },
    {
      "id" : "Patient.name",
      "path" : "Patient.name",
      "short" : "Patientens namn (högst ett)",
      "definition" : "Patientens officiella namn. SEBasePatient begränsar name till högst en förekomst; kardinaliteten speglas här. Datatypsprofilen SEBaseHumanName ingår inte i speglingen.",
      "max" : "1"
    },
    {
      "id" : "Patient.maritalStatus",
      "path" : "Patient.maritalStatus",
      "short" : "Civilstånd (svensk värdemängd)",
      "definition" : "Civilstånd bundet till HL7 SE-basens SEBaseMaritalStatusVS som utöver de internationella koderna inkluderar det svenska kodsystemet se-base-marital-status.",
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "http://hl7.se/fhir/ig/base/ValueSet/SEBaseMaritalStatusVS"
      }
    }]
  }
}

```
