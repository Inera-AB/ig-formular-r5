Alla anrop görs över HTTPS med ett åtkomstintyg, se [Säkerhet och behörighet](security.html). Kraven på server och klient finns som [CapabilityStatement](capabilitystatement.html).

### Formulärmall — Questionnaire

| Anrop | Användning |
|---|---|
| `POST Questionnaire` | Skapa en mall |
| `PUT Questionnaire/{id}` | Ändra en mall. En ändring av en publicerad mall ger en ny version |
| `GET Questionnaire?status=active&title=…` | Söka bland publicerade mallar som vårdenheten får använda. Kan också sökas på kategori eller delningsområde med `context`, eller med `context-type-value` tillsammans med typen, till exempel `context-type-value=jurisdiction$urn:iso:std:iso:3166:-2|SE-AB`. `_summary=true` ger mallarna utan frågor |
| `GET Questionnaire?url=…&version=…` | Hämta en viss mallversion |
| `GET Questionnaire/{id}` | Läsa en mall |

### Formulärutskick — ServiceRequest

| Anrop | Användning |
|---|---|
| `POST ServiceRequest` | Skapa ett utskick |
| `GET ServiceRequest/{id}` | Läsa ett utskick och dess status |
| `GET ServiceRequest?requester=…&status=…` | Söka bland egna utskick. Kan också sökas på `patient` och `identifier` (`formId`) |

Vårdsystemet kan inte ändra ett utskick. Status ändras av Formulärtjänsten.

### Formulärsvar — QuestionnaireResponse

| Anrop | Användning |
|---|---|
| `GET QuestionnaireResponse?based-on=ServiceRequest/{id}` | Hämta svaret på ett utskick |
| `GET QuestionnaireResponse?patient=…&status=completed` | Söka svar för en patient. Kan också sökas på `questionnaire` |
| `GET QuestionnaireResponse/{id}` | Läsa ett svar |
| `DELETE QuestionnaireResponse/{id}` | Gallra ett svar |

### Format

Formulärtjänsten tar emot och returnerar JSON (`application/fhir+json`). XML (`application/fhir+xml`) stöds också av servern.
