# Vårdenhet — Testvårdcentralen - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Exempel Organization: Vårdenhet — Testvårdcentralen

Profil: [Organization (spegling av SEBaseOrganization)](StructureDefinition-formular-organization.md)

Testvårdcentralen (urn:oid:1.2.752.29.4.19#TSTNMT2321000156-ALFA)

-------

| | |
| :--- | :--- |
| Aktiv: | true |



## Resource Content

```json
{
  "resourceType" : "Organization",
  "id" : "organization-vardenhet-exempel",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-organization"]
  },
  "identifier" : [{
    "system" : "urn:oid:1.2.752.29.4.19",
    "value" : "TSTNMT2321000156-ALFA"
  }],
  "active" : true,
  "name" : "Testvårdcentralen"
}

```
