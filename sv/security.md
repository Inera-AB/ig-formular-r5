# Säkerhet och behörighet - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## Säkerhet och behörighet

Anslutning till Formulärtjänsten följer Ineras generella krav på säkerhet för FHIR-API:er. Kraven beskrivs på [FHIR på Inera](https://fhir.inera.se/) och upprepas inte här.

### Det som gäller Formulärtjänsten

* Vårdsystemet autentiserar sig som system, med OAuth 2.0 Client Credentials.
* Behörigheten avgör vilka anrop vårdsystemet får göra. Att skapa och ändra mallar och att gallra svar kräver egen behörighet.
* Vårdsystemet kan bara läsa utskick och svar som hör till de vårdenheter det är anslutet för.

