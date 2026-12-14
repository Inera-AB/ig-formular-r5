# Användningsfall - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Användningsfall

Användningsfallen beskriver vad ett vårdsystem gör mot Formulärtjänsten. Aktörerna beskrivs på [Roller och ansvar](roles-and-responsibilities.md) och anropen i detalj på [REST-interaktioner och sökparametrar](rest-interactions.md).

### Översikt

![](flode.svg)

### Skapa formulärmall

Ett vårdsystem med behörighet skapar en mall med `POST Questionnaire`. Formulärtjänsten kontrollerar mallen mot profilen [formular-questionnaire](StructureDefinition-formular-questionnaire.md) och sparar den. En ändring av en publicerad mall görs med `PUT Questionnaire/{id}` och ger en ny mallversion.

Mallen kan delas nationellt, inom ett eller flera län eller med vissa vårdgivare. Delningen anges i `useContext`, se D-12 på sidan [Mappning mot forminteraction 2.1](mapping-forminteraction.md#designbeslut).

Motsvarar `SaveFormTemplate`.

### Hitta och hämta formulärmall

Vårdsystemet söker bland publicerade mallar, till exempel med `GET Questionnaire?status=active&title=hälsodeklaration`, och hämtar den mallversion som ska användas med `GET Questionnaire?url=…&version=…`. Mallens `url` och `version` används sedan i utskicket.

Sökningen ger bara mallar som vårdenheten får använda: vårdenhetens egna mallar och mallar som delas nationellt, inom länet eller med vårdgivaren.

Motsvarar `GetFormTemplates` och `GetFormTemplate`.

### Skicka formulär till invånare

Vårdsystemet skapar ett utskick med `POST ServiceRequest` enligt profilen [formular-request](StructureDefinition-formular-request.md). Utskicket anger mallen och mallversionen, patienten, beställaren och sista svarsdag. Det kan också ange hur länge formuläret ska sparas. Formulärtjänsten skapar formuläret, som invånaren därefter ser och besvarar i 1177.

Vårdsystemet följer utskicket med `GET ServiceRequest/{id}`. När invånaren har skickat in sitt svar har utskicket statusen `completed`.

Motsvarar `CreateFormRequest`.

### Hämta formulärsvar

Vårdsystemet hämtar svaret på ett utskick med `GET QuestionnaireResponse?based-on=ServiceRequest/{id}`. Svaret följer profilen [formular-response](StructureDefinition-formular-response.md) och anger vilken mallversion det gäller.

Motsvarar `GetForms` och `GetForm`.

### Gallra formulärsvar

Vårdsystemet kan gallra ett svar med `DELETE QuestionnaireResponse/{id}`, till exempel när svaret har förts över till journalen. Det är den personuppgiftsansvarige som ansvarar för att formulären gallras.

Hur länge formuläret ska sparas kan anges i utskicket. Anges inget datum sparas formuläret tills vidare.

Tjänstekontraktet har ingen motsvarande interaktion.

### Ingår inte

Följande ingår inte i den här versionen av FHIR-gränssnittet. Motiveringen finns på sidan [Mappning mot forminteraction 2.1](mapping-forminteraction.md), under Interaktioner och i D-08.

* Invånarens ifyllnad i 1177, inklusive sida för sida (`CreateForm`, `SaveForm`, `GetFormQuestionPage`, `SaveFormPage`).
* Makulering av utskick (`CancelForm`). Ett makulerat utskick får statusen `revoked`, som vårdsystemet ser när det läser utskicket.
* Borttag av mall (`DeleteFormTemplate`). En arkiverad mall har statusen `retired`.
* Aviseringar till vårdsystemet när ett formulär har besvarats. Vårdsystemet läser i stället utskickets status.
* Bild och video i mallen (`media`).
* Beräkningar i mallen, det vill säga beräkningsformler som Drools-regler och resultaten av dem.
* Matriser i mallen (`gridConfig`, `gridValue`).
* Sidval och annat i mallen som bara styr hur formuläret visas och fylls i i 1177.

