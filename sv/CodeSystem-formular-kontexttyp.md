# Typ av användningskontext för formulärmallar - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## CodeSystem: Typ av användningskontext för formulärmallar 

Detta kodsystem refereras i definitionen av följande värdemängder:

* Detta CodeSystem används inte här; det kan användas på andra ställen (t.ex. specifikationer och/eller implementationer som använder detta innehåll)

-------

 [Beskrivning av ovanstående tabell(er)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "formular-kontexttyp",
  "url" : "https://fhir.inera.se/ig/formular-r5/CodeSystem/formular-kontexttyp",
  "version" : "1.0.0",
  "name" : "FormularKontexttypCS",
  "title" : "Typ av användningskontext för formulärmallar",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-14T12:44:20+00:00",
  "publisher" : "Inera AB",
  "description" : "Typer av användningskontext som formulärmallar behöver men som saknas i HL7:s kodverk usage-context-type. Används i Questionnaire.useContext.code.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 1,
  "concept" : [{
    "code" : "vardgivare",
    "display" : "Vårdgivare",
    "definition" : "Vårdgivare som formulärmallen delas med. Värdet är en referens till vårdgivaren."
  }]
}

```
