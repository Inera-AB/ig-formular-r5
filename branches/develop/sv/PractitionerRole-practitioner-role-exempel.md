# Medarbetaruppdrag — Doris Doktors medarbetaruppdrag - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Exempel PractitionerRole: Medarbetaruppdrag — Doris Doktors medarbetaruppdrag

Profil: [PractitionerRole (spegling av SEBasePractitionerRole)](StructureDefinition-formular-practitioner-role.md)

Dr Doris Doktor at Testvårdcentralen (urn:oid:1.2.752.29.4.19#TSTNMT2321000156-MU01)

-------

| | |
| :--- | :--- |
| Practitioner: | [Dr Doris Doktor](Practitioner-practitioner-exempel.md) |
| Organization: | [Testvårdcentralen](Organization-organization-vardenhet-exempel.md) |



## Resource Content

```json
{
  "resourceType" : "PractitionerRole",
  "id" : "practitioner-role-exempel",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-practitioner-role"]
  },
  "identifier" : [{
    "system" : "urn:oid:1.2.752.29.4.19",
    "value" : "TSTNMT2321000156-MU01"
  }],
  "practitioner" : {
    "reference" : "Practitioner/practitioner-exempel",
    "display" : "Dr Doris Doktor"
  },
  "organization" : {
    "reference" : "Organization/organization-vardenhet-exempel",
    "display" : "Testvårdcentralen"
  }
}

```
