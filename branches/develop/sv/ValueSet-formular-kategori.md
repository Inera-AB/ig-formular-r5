# Värdemängd för formulärkategori - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## ValueSet: Värdemängd för formulärkategori (Experimentell) 

 **References** 

* [Formulärmall](StructureDefinition-formular-questionnaire.md)

### Logisk definition (CLD)

 

### Expansion

-------

 [Beskrivning av ovanstående tabell(er)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "formular-kategori",
  "url" : "https://fhir.inera.se/ig/formular-r5/ValueSet/formular-kategori",
  "version" : "1.0.0",
  "name" : "FormularKategoriVS",
  "title" : "Värdemängd för formulärkategori",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-12-14T12:46:51+00:00",
  "publisher" : "Inera AB",
  "description" : "Exempel på formulärkategorier. Bindningen i profilen formular-questionnaire har styrkan example.",
  "compose" : {
    "include" : [{
      "system" : "https://fhir.inera.se/ig/formular-r5/CodeSystem/formular-kategori"
    }]
  }
}

```
