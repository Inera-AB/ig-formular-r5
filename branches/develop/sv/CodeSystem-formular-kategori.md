# Formulärkategori - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## CodeSystem: Formulärkategori (Experimentell) 

Detta kodsystem refereras i definitionen av följande värdemängder:

* [Värdemängd för formulärkategori](ValueSet-formular-kategori.md)

-------

 [Beskrivning av ovanstående tabell(er)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "formular-kategori",
  "url" : "https://fhir.inera.se/ig/formular-r5/CodeSystem/formular-kategori",
  "version" : "1.0.0",
  "name" : "FormularKategoriCS",
  "title" : "Formulärkategori",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-12-14T12:46:51+00:00",
  "publisher" : "Inera AB",
  "description" : "Exempel på kategorier för formulärmallar, hämtade ur dagens mallbestånd. Kodverket är inte nationellt fastställt. Tjänstekontraktet anger kategori som fri text (category), och det finns i dag inget fastställt kodverk för formulärkategori. Kodverket är därför bundet med styrkan example: vårdgivare får använda egna kategorier.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 7,
  "concept" : [{
    "code" : "halsodeklaration",
    "display" : "Hälsodeklaration",
    "definition" : "Hälsodeklaration inför besök eller behandling."
  },
  {
    "code" : "symtomskattning",
    "display" : "Symtomskattning",
    "definition" : "Skattningsformulär för symtom, till exempel EQ-5D eller AUDIT-C."
  },
  {
    "code" : "screening",
    "display" : "Screening",
    "definition" : "Formulär inom ett screeningprogram."
  },
  {
    "code" : "anamnes",
    "display" : "Anamnes",
    "definition" : "Uppgifter om sjukhistoria inför en vårdkontakt."
  },
  {
    "code" : "uppfoljning",
    "display" : "Uppföljning",
    "definition" : "Uppföljning efter besök, behandling eller åtgärd."
  },
  {
    "code" : "ansokan",
    "display" : "Ansökan",
    "definition" : "Ansökan eller begäran till vården."
  },
  {
    "code" : "ovrigt",
    "display" : "Övrigt",
    "definition" : "Formulär som inte passar i någon annan kategori."
  }]
}

```
