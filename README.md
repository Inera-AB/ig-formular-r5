# 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide

FHIR R5-profiler för anslutning av vårdsystem till Ineras Formulärtjänst: formulärmallar (Questionnaire), formulärutskick (ServiceRequest) och formulärsvar (QuestionnaireResponse). Motsvarar för anslutande vårdsystem tjänstekontraktet `infrastructure:eservicesupply:forminteraction` 2.1.

| | |
|---|---|
| Paket | `inera.blankett.formular-r5` |
| Canonical | `https://fhir.inera.se/ig/formular-r5` |
| FHIR | R5 (5.0.0) |
| Mall | [IneraFHIRTemplate](https://github.com/Inera-AB/IneraFHIRTemplate) 2.3.0 |

Hur repot sätts upp, byggs och releasas beskrivs i mallens dokumentation och på Confluence (TG › FHIR baserad utveckling).

## Bygga lokalt

```bash
sushi .
java -jar input-cache/publisher.jar -ig ig.ini -tx https://tx.fhir.org/r5
open output/index.html
```

`input-cache/publisher.jar` hämtas från https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar.
