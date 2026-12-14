# Inledning - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Inledning

### Formulärtjänsten och tjänstekontraktet

Formulärtjänsten erbjuds i dag via tjänstekontraktet `infrastructure:eservicesupply:forminteraction` 2.1. FHIR-gränssnittet i den här IG:n ger anslutande vårdsystem samma funktioner med FHIR R5. Tjänstekontraktet finns kvar för befintliga konsumenter. Hur kontraktets interaktioner och element motsvaras i FHIR beskrivs på sidan [Mappning mot forminteraction 2.1](mapping-forminteraction.md).

### Designprinciper

* **FHIR R5.** IG:n följer Ineras anvisning att använda R5 när inga externa krav på R4 finns.
* **Standardelement före extensions.** Egna extensions används bara där R5 saknar ett element med rätt betydelse. Varje egen extension har ett motiverat designbeslut på mappningssidan.
* **Svenska basprofiler.** HL7 Swedens basprofiler finns bara för R4. IG:n har därför egna R5-profiler för patient, vårdpersonal, medarbetaruppdrag och organisation som har samma begränsningar som basprofilerna. Se [Mappning till profiler](mappings.md#hl7-swedens-basprofiler).
* **Versionerade mallar.** En formulärmall pekas alltid ut med url och version, eftersom mallversionen avgör hur ett svar ska tolkas.

