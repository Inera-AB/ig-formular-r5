### Lyckade anrop

| Anrop | Svar |
|---|---|
| `POST` | `201 Created` med `Location` och den skapade resursen |
| `PUT` | `200 OK` med den uppdaterade resursen |
| Läsning | `200 OK` med resursen |
| Sökning | `200 OK` med en `Bundle` av typen `searchset`. Fler träffar hämtas med länken `next` |
| `DELETE` | `204 No Content`. En senare läsning av svaret ger `410 Gone` |

### Avvisade anrop

Ett avvisat anrop får ett `OperationOutcome` som beskriver felet. Se [Felhantering](error-handling.html).
