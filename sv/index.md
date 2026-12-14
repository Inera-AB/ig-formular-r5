# Hem - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Hem

Den här implementationsguiden (IG) beskriver FHIR R5-gränssnittet till Ineras Formulärtjänst, tjänsten för formulärhantering i 1177. Med Formulärtjänsten kan vården skapa formulärmallar, skicka formulär till invånare, låta invånaren besvara dem i 1177 och hämta svaren.

IG:n vänder sig till regioner och leverantörer av vårdsystem som ska ansluta till Formulärtjänsten med FHIR.

### Omfattning

| | |
| :--- | :--- |
| [Skapa formulärmall](use-cases.md#skapa-formulärmall) | `Questionnaire`create och update |
| [Hitta och hämta formulärmall](use-cases.md#hitta-och-hämta-formulärmall) | `Questionnaire`search och read |
| [Skicka formulär till invånare](use-cases.md#skicka-formulär-till-invånare) | `ServiceRequest`create, read och search |
| [Hämta formulärsvar](use-cases.md#hämta-formulärsvar) | `QuestionnaireResponse`search och read |
| [Gallra formulärsvar](use-cases.md#gallra-formulärsvar) | `QuestionnaireResponse`delete |

Det som inte ingår i den här versionen står på sidan [Användningsfall](use-cases.md#ingår-inte).

### Läsanvisning

* **Funktionellt** beskriver underlaget, användningsfallen, aktörerna, hur informationen uttrycks i profilerna och den fullständiga mappningen mot tjänstekontraktet.
* **Implementering** beskriver anropen, svaren, felhantering, säkerhet och test.
* **Artefakter** listar alla profiler, extensions, kodverk och exempel.

