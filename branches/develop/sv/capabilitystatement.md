# CapabilityStatement - 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide v1.0.0

## CapabilityStatement

IG:n innehåller två CapabilityStatements som anger krav (`kind = requirements`):

* [Formulärtjänsten som FHIR-server](CapabilityStatement-formulartjansten-server.md): vad Formulärtjänsten ska erbjuda.
* [Vårdsystem som FHIR-klient](CapabilityStatement-vardsystem-klient.md): vad ett anslutande vårdsystem minst ska klara.

Formulärtjänstens faktiska förmåga anges av den CapabilityStatement som servern returnerar på `GET /metadata`. Den skapas av servern och skrivs inte för hand. Den anger kravet ovan i `instantiates`.

