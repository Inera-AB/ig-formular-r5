# Felhantering - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Felhantering

Fel returneras som `OperationOutcome` med en eller flera `issue`. Felmeddelandet beskriver vad i anropet som är fel, men innehåller inga interna uppgifter om tjänsten.

| | |
| :--- | :--- |
| `400 Bad Request` | Anropet kan inte tolkas, till exempel felaktig JSON eller okänd sökparameter |
| `401 Unauthorized` | Åtkomstintyg saknas eller är ogiltigt |
| `403 Forbidden` | Åtkomstintyget ger inte behörighet till anropet |
| `404 Not Found` | Resursen finns inte |
| `410 Gone` | Formulärsvaret är gallrat |
| `422 Unprocessable Entity` | Resursen följer inte profilen eller bryter mot en regel, till exempel ett utskick till en mall som inte är publicerad |
| `429 Too Many Requests` | För många anrop. Försök igen senare |
| `5xx` | Fel i tjänsten |

Exempel på fel som ger `422`:

* Ett svarsalternativ av typen `Coding` saknar `system`.
* Utskicket anger mallen utan version.
* Utskicket saknar sista svarsdag.

