
| Aktör | Ansvar | Roll mot FHIR-gränssnittet |
|---|---|---|
| **Formulärtjänsten** (Inera) | Förvaltar mallar, skapar formulär från utskick, tar emot invånarens svar och sätter status | FHIR-server, se [krav på servern](CapabilityStatement-formulartjansten-server.html) |
| **Vårdsystem** | Skapar eller hämtar mallar, skapar utskick, följer status, hämtar och gallrar svar | FHIR-klient, se [krav på klienten](CapabilityStatement-vardsystem-klient.html) |
| **Invånare** | Besvarar formulär i 1177, själv eller som ombud | Använder inte FHIR-gränssnittet |
| **Vårdpersonal** | Besvarar ibland ett formulär åt invånaren | Använder inte FHIR-gränssnittet. Anges som författare till svaret |

Vem som har fyllt i ett formulär framgår av `QuestionnaireResponse.author`, se [aktörsmodellen](mappings.html#vem-som-fyllde-i-formuläret).
