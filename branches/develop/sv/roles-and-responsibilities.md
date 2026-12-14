# Roller och ansvar - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Roller och ansvar

| | | |
| :--- | :--- | :--- |
| **Formulärtjänsten**(Inera) | Förvaltar mallar, skapar formulär från utskick, tar emot invånarens svar och sätter status | FHIR-server, se[krav på servern](CapabilityStatement-formulartjansten-server.md) |
| **Vårdsystem** | Skapar eller hämtar mallar, skapar utskick, följer status, hämtar och gallrar svar | FHIR-klient, se[krav på klienten](CapabilityStatement-vardsystem-klient.md) |
| **Invånare** | Besvarar formulär i 1177, själv eller som ombud | Använder inte FHIR-gränssnittet |
| **Vårdpersonal** | Besvarar ibland ett formulär åt invånaren | Använder inte FHIR-gränssnittet. Anges som författare till svaret |

Vem som har fyllt i ett formulär framgår av `QuestionnaireResponse.author`, se [aktörsmodellen](mappings.md#vem-som-fyllde-i-formuläret).

