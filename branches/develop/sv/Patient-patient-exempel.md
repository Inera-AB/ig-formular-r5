# Patient — Kalle Grankvist - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Exempel Patient: Patient — Kalle Grankvist

Profil: [Patient (spegling av SEBasePatient)](StructureDefinition-formular-patient.md)

Kalle Grankvist Male, Födelsedatum: 1912-12-12 ( http://electronichealth.se/identifier/personnummer#191212121212)

-------



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "patient-exempel",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-patient"]
  },
  "identifier" : [{
    "system" : "http://electronichealth.se/identifier/personnummer",
    "value" : "191212121212"
  }],
  "name" : [{
    "family" : "Grankvist",
    "given" : ["Kalle"]
  }],
  "gender" : "male",
  "birthDate" : "1912-12-12"
}

```
