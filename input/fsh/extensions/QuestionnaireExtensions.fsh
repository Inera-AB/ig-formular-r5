Extension: AnonymousForm
Id: anonymous-form
Title: "Anonymt formulär"
Description: "Anger om formulärmallen är avsedd för anonym ifyllnad. När värdet är true SKA formulärsvarets QuestionnaireResponse.subject utelämnas; när värdet är false eller extensionen saknas SKA subject anges. Motsvarar anonymousForm."
Context: Questionnaire
* extension ..0
* value[x] 1..1 MS
* value[x] only boolean
* value[x] ^short = "true = mallen fylls i anonymt"

Extension: FormMandatory
Id: form-mandatory
Title: "Obligatoriskt formulär"
Description: "Anger om formuläret är obligatoriskt att besvara. Motsvarar mandatory."
Context: Questionnaire
* extension ..0
* value[x] 1..1 MS
* value[x] only boolean
* value[x] ^short = "true = formuläret är obligatoriskt"

Extension: HealthcareFacility
Id: healthcare-facility
Title: "Vårdenhet"
Description: "Den vårdenhet som äger/tillhandahåller formulärmallen. Motsvarar healthCareFacilityUnit. Referensen får vara logisk: eftersom det saknas ett nationellt FHIR-register över organisationer tillåts antingen en direkt referens (reference) eller en logisk referens via identifier (HSA-id) — minst en av dem SKA finnas (invariant formular-1)."
Context: Questionnaire
* extension ..0
* value[x] 1..1 MS
* value[x] only Reference(formular-organization)
* value[x] obeys formular-1
* value[x] ^short = "Vårdenhet (direkt eller logisk referens med HSA-id)"

Invariant: formular-1
Description: "Referensen ska innehålla reference eller identifier (logisk referens med HSA-id tillåten)."
Expression: "reference.exists() or identifier.exists()"
Severity: #error
