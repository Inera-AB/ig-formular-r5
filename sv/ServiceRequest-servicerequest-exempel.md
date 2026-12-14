# Formulärutskick — hälsodeklaration till Kalle Grankvist - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Exempel ServiceRequest: Formulärutskick — hälsodeklaration till Kalle Grankvist

Profil: [Formulärutskick](StructureDefinition-formular-request.md)

**Formulärmall för utskicket**: [Hälsodeklaration](Questionnaire-halsodeklaration.md) version: 1

**Hälsoärendeidentitet**: TSTNMT2321000156-ALFA#HD-2026-0042

**Sparas till**: 2027-11-16

**identifier**: [Formulärinstansens id (formId)](NamingSystem-form-id.md)/F-2026-000123

**status**: Completed

**intent**: Order

**subject**: [Kalle Grankvist](Patient-patient-exempel.md)

**occurrence**: 2026-11-16 --> 2026-12-15

**authoredOn**: 2026-11-16

**requester**: [Doris Doktor, Testvårdcentralen](PractitionerRole-practitioner-role-exempel.md)

### PatientInstructions

| | |
| :--- | :--- |
| - | **Instruction[x]** |
| * | Besvara hälsodeklarationen före ditt besök på Testvårdcentralen. |



## Resource Content

```json
{
  "resourceType" : "ServiceRequest",
  "id" : "servicerequest-exempel",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-request"]
  },
  "extension" : [{
    "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/questionnaire-canonical",
    "valueCanonical" : "https://fhir.inera.se/ig/formular-r5/Questionnaire/halsodeklaration|1"
  },
  {
    "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/clinical-process-interest-id",
    "valueIdentifier" : {
      "value" : "TSTNMT2321000156-ALFA#HD-2026-0042",
      "assigner" : {
        "reference" : "Organization/organization-vardenhet-exempel",
        "display" : "Testvårdcentralen"
      }
    }
  },
  {
    "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/keep-until",
    "valueDate" : "2027-11-16"
  }],
  "identifier" : [{
    "system" : "https://fhir.inera.se/ig/formular-r5/NamingSystem/form-id",
    "value" : "F-2026-000123"
  }],
  "status" : "completed",
  "intent" : "order",
  "subject" : {
    "reference" : "Patient/patient-exempel",
    "display" : "Kalle Grankvist"
  },
  "occurrencePeriod" : {
    "start" : "2026-11-16",
    "end" : "2026-12-15"
  },
  "authoredOn" : "2026-11-16",
  "requester" : {
    "reference" : "PractitionerRole/practitioner-role-exempel",
    "display" : "Doris Doktor, Testvårdcentralen"
  },
  "patientInstruction" : [{
    "instructionMarkdown" : "Besvara hälsodeklarationen före ditt besök på Testvårdcentralen."
  }]
}

```
