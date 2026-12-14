# Vårdpersonal — Doris Doktor - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Exempel Practitioner: Vårdpersonal — Doris Doktor

Profil: [Practitioner (spegling av SEBasePractitioner)](StructureDefinition-formular-practitioner.md)

Doris Doktor (urn:oid:1.2.752.29.4.19#TSTNMT2321000156-1079)

-------



## Resource Content

```json
{
  "resourceType" : "Practitioner",
  "id" : "practitioner-exempel",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-practitioner"]
  },
  "identifier" : [{
    "system" : "urn:oid:1.2.752.29.4.19",
    "value" : "TSTNMT2321000156-1079"
  }],
  "name" : [{
    "family" : "Doktor",
    "given" : ["Doris"],
    "prefix" : ["Dr"]
  }]
}

```
