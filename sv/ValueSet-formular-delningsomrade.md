# Delningsområde för formulärmallar - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## ValueSet: Delningsområde för formulärmallar 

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
  "id" : "formular-delningsomrade",
  "url" : "https://fhir.inera.se/ig/formular-r5/ValueSet/formular-delningsomrade",
  "version" : "1.0.0",
  "name" : "FormularDelningsomradeVS",
  "title" : "Delningsområde för formulärmallar",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-14T12:44:20+00:00",
  "publisher" : "Inera AB",
  "description" : "Områden som en formulärmall kan delas inom: hela Sverige (SE enligt ISO 3166) eller ett län (enligt ISO 3166-2). Motsvarar templatePropagate i tjänstekontraktet, som anger länen med koder enligt ISO 3166-2:SE.",
  "compose" : {
    "include" : [{
      "system" : "urn:iso:std:iso:3166",
      "concept" : [{
        "code" : "SE"
      }]
    },
    {
      "system" : "urn:iso:std:iso:3166:-2",
      "concept" : [{
        "code" : "SE-AB",
        "display" : "Stockholms län"
      },
      {
        "code" : "SE-AC",
        "display" : "Västerbottens län"
      },
      {
        "code" : "SE-BD",
        "display" : "Norrbottens län"
      },
      {
        "code" : "SE-C",
        "display" : "Uppsala län"
      },
      {
        "code" : "SE-D",
        "display" : "Södermanlands län"
      },
      {
        "code" : "SE-E",
        "display" : "Östergötlands län"
      },
      {
        "code" : "SE-F",
        "display" : "Jönköpings län"
      },
      {
        "code" : "SE-G",
        "display" : "Kronobergs län"
      },
      {
        "code" : "SE-H",
        "display" : "Kalmar län"
      },
      {
        "code" : "SE-I",
        "display" : "Gotlands län"
      },
      {
        "code" : "SE-K",
        "display" : "Blekinge län"
      },
      {
        "code" : "SE-M",
        "display" : "Skåne län"
      },
      {
        "code" : "SE-N",
        "display" : "Hallands län"
      },
      {
        "code" : "SE-O",
        "display" : "Västra Götalands län"
      },
      {
        "code" : "SE-S",
        "display" : "Värmlands län"
      },
      {
        "code" : "SE-T",
        "display" : "Örebro län"
      },
      {
        "code" : "SE-U",
        "display" : "Västmanlands län"
      },
      {
        "code" : "SE-W",
        "display" : "Dalarnas län"
      },
      {
        "code" : "SE-X",
        "display" : "Gävleborgs län"
      },
      {
        "code" : "SE-Y",
        "display" : "Västernorrlands län"
      },
      {
        "code" : "SE-Z",
        "display" : "Jämtlands län"
      }]
    }]
  }
}

```
