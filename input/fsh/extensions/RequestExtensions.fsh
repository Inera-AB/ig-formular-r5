Extension: QuestionnaireCanonical
Id: questionnaire-canonical
Title: "Formulärmall för utskicket"
Description: "Pekar ut formulärmallen som ska besvaras i utskicket, som versionerad kanonisk adress `url|version`. ServiceRequest i R5 saknar ett element för en referens till Questionnaire (instantiatesCanonical tillåter bara ActivityDefinition och PlanDefinition). Motsvarar templateId och templateVersion i FormRequestType."
Context: ServiceRequest
* extension ..0
* value[x] 1..1 MS
* value[x] only Canonical(Questionnaire)
* value[x] ^short = "Versionerad kanonisk adress till mallen"
* value[x] ^definition = "Versionerad kanonisk adress `url|version` till en mall som följer profilen formular-questionnaire."

Extension: ClinicalProcessInterestId
Id: clinical-process-interest-id
Title: "Hälsoärendeidentitet"
Description: "Identifierare som kopplar formulärutskicket (och i förlängningen formulärsvaret) till ett hälsoärende hos framställaren. Motsvarar clinicalProcessInterestIdType i tjänstekontraktet: framställarens HSA-id i kombination med en för framställaren unik identifierare. Identifier.value bär den sammansatta identiteten; Identifier.assigner kan peka ut den framställande organisationen."
Context: ServiceRequest, QuestionnaireResponse
* extension ..0
* value[x] 1..1 MS
* value[x] only Identifier
* value[x] ^short = "Hälsoärendets identifierare"
* value[x] ^definition = "Hälsoärendets identifierare: framställarens HSA-id + unik identifierare (clinicalProcessInterestIdType)."

Extension: KeepUntil
Id: keep-until
Title: "Sparas till"
Description: "Datum för hur länge formuläret ska sparas i Formulärtjänsten innan det gallras eller arkiveras. Saknas extensionen sparas formuläret tills vidare. Det är den personuppgiftsansvarige som ansvarar för att formulär gallras. Motsvarar keepUntil i FormRequestType, där ett tomt värde betyder tills vidare. Varken ServiceRequest eller QuestionnaireResponse har ett element för hur länge information sparas."
Context: ServiceRequest
* extension ..0
* value[x] 1..1 MS
* value[x] only date
* value[x] ^short = "Datum för hur länge formuläret sparas"
