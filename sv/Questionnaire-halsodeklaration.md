# Formulärmall — Hälsodeklaration - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Questionnaire: Hälsodeklaration 

*  [Trädvy](#tabs-tree) 
*  [Exempelvisning](#tabs-sample) 
*  [Formulärlogik](#tabs-logic) 

### Testa detta frågeformulär

### Svar för detta frågeformulär

Det finns för närvarande inga QuestionnaireResponse-instanser för detta frågeformulär definierade i denna IG.



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "halsodeklaration",
  "meta" : {
    "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-questionnaire"]
  },
  "language" : "sv",
  "extension" : [{
    "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/healthcare-facility",
    "valueReference" : {
      "reference" : "Organization/organization-vardenhet-exempel",
      "display" : "Testvårdcentralen"
    }
  },
  {
    "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/anonymous-form",
    "valueBoolean" : false
  },
  {
    "url" : "https://fhir.inera.se/ig/formular-r5/StructureDefinition/form-mandatory",
    "valueBoolean" : false
  }],
  "url" : "https://fhir.inera.se/ig/formular-r5/Questionnaire/halsodeklaration",
  "version" : "1",
  "versionAlgorithmString" : "integer",
  "name" : "Halsodeklaration",
  "title" : "Hälsodeklaration",
  "status" : "active",
  "date" : "2026-11-16",
  "publisher" : "Inera AB",
  "description" : "Besvara frågorna innan ditt besök. Svaren används som underlag vid besöket.",
  "useContext" : [{
    "code" : {
      "system" : "http://terminology.hl7.org/CodeSystem/usage-context-type",
      "code" : "topic"
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "https://fhir.inera.se/ig/formular-r5/CodeSystem/formular-kategori",
        "code" : "halsodeklaration",
        "display" : "Hälsodeklaration"
      }]
    }
  },
  {
    "code" : {
      "system" : "http://terminology.hl7.org/CodeSystem/usage-context-type",
      "code" : "jurisdiction"
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "urn:iso:std:iso:3166:-2",
        "code" : "SE-AB",
        "display" : "Stockholms län"
      }]
    }
  }],
  "purpose" : "Hälsodeklaration inför nybesök. Svaren läses av vårdpersonal före besöket.",
  "item" : [{
    "linkId" : "1",
    "text" : "Kroppsmått",
    "type" : "group",
    "item" : [{
      "linkId" : "1-1",
      "text" : "Längd och vikt",
      "type" : "group",
      "item" : [{
        "linkId" : "1-1-1",
        "code" : [{
          "system" : "http://loinc.org",
          "code" : "8302-2",
          "display" : "Body height"
        }],
        "text" : "Hur lång är du (cm)?",
        "type" : "decimal",
        "required" : true
      },
      {
        "linkId" : "1-1-2",
        "code" : [{
          "system" : "http://loinc.org",
          "code" : "29463-7",
          "display" : "Body weight"
        }],
        "text" : "Hur mycket väger du (kg)?",
        "type" : "decimal",
        "required" : true
      }]
    }]
  },
  {
    "linkId" : "2",
    "text" : "Levnadsvanor",
    "type" : "group",
    "item" : [{
      "linkId" : "2-1",
      "text" : "Tobak",
      "type" : "group",
      "item" : [{
        "linkId" : "2-1-1",
        "code" : [{
          "system" : "http://snomed.info/sct",
          "code" : "229819007",
          "display" : "Tobacco use and exposure"
        }],
        "text" : "Röker du?",
        "type" : "coding",
        "required" : true,
        "answerConstraint" : "optionsOnly",
        "answerOption" : [{
          "valueCoding" : {
            "system" : "http://snomed.info/sct",
            "code" : "77176002",
            "display" : "Smoker"
          }
        },
        {
          "valueCoding" : {
            "system" : "http://snomed.info/sct",
            "code" : "8517006",
            "display" : "Ex-smoker"
          }
        },
        {
          "valueCoding" : {
            "system" : "http://snomed.info/sct",
            "code" : "8392000",
            "display" : "Non-smoker"
          }
        }]
      },
      {
        "linkId" : "2-1-2",
        "text" : "Hur många cigaretter röker du per dag?",
        "type" : "integer",
        "enableWhen" : [{
          "question" : "2-1-1",
          "operator" : "=",
          "answerCoding" : {
            "system" : "http://snomed.info/sct",
            "code" : "77176002",
            "display" : "Smoker"
          }
        }]
      }]
    },
    {
      "linkId" : "2-2",
      "text" : "Övrigt",
      "type" : "group",
      "item" : [{
        "linkId" : "2-2-1",
        "text" : "Hur ofta tar du läkemedel?",
        "type" : "string",
        "required" : true,
        "answerConstraint" : "optionsOnly",
        "answerOption" : [{
          "valueString" : "Varje dag"
        },
        {
          "valueString" : "Ibland"
        },
        {
          "valueString" : "Aldrig"
        }]
      },
      {
        "linkId" : "2-2-2",
        "text" : "Är det något mer du vill att vi ska veta inför besöket?",
        "type" : "text",
        "required" : false
      }]
    }]
  }]
}

```
