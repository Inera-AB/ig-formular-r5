Instance: questionnaireresponse-exempel
InstanceOf: IneraFormularResponse
Usage: #example
Title: "Formulärsvar — Kalle Grankvists hälsodeklaration"
Description: "Exempel på inskickat formulärsvar på utskicket servicerequest-exempel. Visar svar på en fråga med kodade svarsalternativ, svar på en fråga med svarsalternativ utan kod och en fri textfråga som invånaren inte har besvarat."
* extension[clinicalProcessInterestId].valueIdentifier.value = "TSTNMT2321000156-ALFA#HD-2026-0042"
* identifier.system = $formid
* identifier.value = "F-2026-000123"
* questionnaire = "https://fhir.inera.se/ig/formular-r5/Questionnaire/halsodeklaration|1"
* basedOn = Reference(servicerequest-exempel)
* status = #completed
* subject = Reference(patient-exempel)
* subject.display = "Kalle Grankvist"
* author = Reference(patient-exempel)
* author.display = "Kalle Grankvist"
* authored = "2026-11-20T14:32:00+01:00"

* item[0].linkId = "1"
* item[0].text = "Kroppsmått"
* item[0].item[0].linkId = "1-1"
* item[0].item[0].text = "Längd och vikt"
* item[0].item[0].item[0].linkId = "1-1-1"
* item[0].item[0].item[0].text = "Hur lång är du (cm)?"
* item[0].item[0].item[0].answer.valueDecimal = 178
* item[0].item[0].item[1].linkId = "1-1-2"
* item[0].item[0].item[1].text = "Hur mycket väger du (kg)?"
* item[0].item[0].item[1].answer.valueDecimal = 82.5

* item[1].linkId = "2"
* item[1].text = "Levnadsvanor"
* item[1].item[0].linkId = "2-1"
* item[1].item[0].text = "Tobak"
* item[1].item[0].item[0].linkId = "2-1-1"
* item[1].item[0].item[0].text = "Röker du?"
* item[1].item[0].item[0].answer.valueCoding = $sct#8392000 "Non-smoker"
// 2-1-2 saknas eftersom följdfrågan inte visades
* item[1].item[1].linkId = "2-2"
* item[1].item[1].text = "Övrigt"
* item[1].item[1].item[0].linkId = "2-2-1"
* item[1].item[1].item[0].text = "Hur ofta tar du läkemedel?"
* item[1].item[1].item[0].answer.valueString = "Ibland"
// 2-2-2 saknas eftersom frågan inte besvarades

Instance: questionnaireresponse-pagaende-exempel
InstanceOf: IneraFormularResponse
Usage: #example
Title: "Formulärsvar — ifyllt men inte inskickat"
Description: "Exempel på ett formulärsvar där invånaren har besvarat alla frågor men ännu inte skickat in svaret (PENDING_COMPLETION i tjänstekontraktet). Statusen är in-progress, samma som för ett svar där ifyllnaden pågår (ONGOING)."
* identifier.system = $formid
* identifier.value = "F-2026-000124"
* questionnaire = "https://fhir.inera.se/ig/formular-r5/Questionnaire/halsodeklaration|1"
* status = #in-progress
* subject = Reference(patient-exempel)
* author = Reference(patient-exempel)
* authored = "2026-11-18T09:05:00+01:00"
* item[0].linkId = "1"
* item[0].item[0].linkId = "1-1"
* item[0].item[0].item[0].linkId = "1-1-1"
* item[0].item[0].item[0].answer.valueDecimal = 165
* item[0].item[0].item[1].linkId = "1-1-2"
* item[0].item[0].item[1].answer.valueDecimal = 61
* item[1].linkId = "2"
* item[1].item[0].linkId = "2-1"
* item[1].item[0].item[0].linkId = "2-1-1"
* item[1].item[0].item[0].answer.valueCoding = $sct#8517006 "Ex-smoker"
* item[1].item[1].linkId = "2-2"
* item[1].item[1].item[0].linkId = "2-2-1"
* item[1].item[1].item[0].answer.valueString = "Aldrig"
