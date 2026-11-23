Profile: IneraFormularResponse
Parent: QuestionnaireResponse
Id: formular-response
Title: "Formulärsvar"
Description: """Formulärsvar i Formulärtjänsten. Motsvarar FormType med svarsstrukturen PageType → QuestionBlockType → QuestionType → AnswerType i tjänstekontraktet infrastructure:eservicesupply:forminteraction 2.1.

Svaret skapas och uppdateras av Formulärtjänsten när invånaren besvarar formuläret i 1177. Vårdsystemet hämtar svaret och kan gallra det. Statusmodell och aktörsmodell beskrivs på sidan [Mappning till profiler](mappings.html)."""

* extension contains
    ClinicalProcessInterestId named clinicalProcessInterestId 0..1
* extension[clinicalProcessInterestId] ^short = "Hälsoärende från utskicket (clinicalProcessInterestId)"

* identifier MS
* identifier ^short = "Formulärinstansens id (formId)"
* identifier.system = $formid

* questionnaire MS
* questionnaire ^short = "Formulärmallen, versionerad kanonisk adress"
* questionnaire ^definition = "Den formulärmall och mallversion som svaret gäller, som `url|version`. Versionen ska anges eftersom den styr hur svaret tolkas."

* basedOn 0..1 MS
* basedOn only Reference(formular-request)
* basedOn ^short = "Utskicket som svaret besvarar"
* basedOn ^definition = "Utskicket som svaret besvarar. Saknas när invånaren själv har startat formuläret i 1177."

* status MS
* status ^short = "in-progress | completed | entered-in-error"
* status ^definition = "Svarets status. ONGOING och PENDING_COMPLETION i tjänstekontraktet blir båda in-progress, COMPLETED blir completed och ett makulerat svar blir entered-in-error."

* subject 0..1 MS
* subject only Reference(formular-patient)
* subject ^short = "Patienten som svaret gäller (subjectOfCare)"
* subject ^definition = "Patienten som svaret gäller. Utelämnas när mallen är anonym (anonymous-form = true), annars ska den anges."

* author 1..1 MS
* author only Reference(formular-patient or formular-practitioner-role or RelatedPerson)
* author ^short = "Den som fyllde i formuläret (actor)"
* author ^definition = "Den som fyllde i formuläret. Referensens typ anger aktören: Patient för CITIZEN, RelatedPerson för GUARDIAN och PractitionerRole för CAREGIVER."

* authored MS
* authored ^short = "När svaret senast sparades (lastSavedDate)"

* item MS
* item ^short = "Svar per sida, frågeblock och fråga"
* item ^definition = "Svaret har samma struktur som mallen, med samma linkId på varje nivå."
* item.linkId MS
* item.answer MS
* item.answer obeys formular-qr-1
* item.answer ^short = "Svar på frågan (answers)"
* item.answer ^definition = "Svaret på frågan. Ett val av kodat svarsalternativ anges som valueCoding med samma system och code som svarsalternativet i mallen. En fråga som inte har besvarats tas inte med i svaret."
* item.answer.value[x] MS

Invariant: formular-qr-1
Description: "Ett svar av typen Coding ska ha system."
Expression: "value.ofType(Coding).exists() implies value.ofType(Coding).system.exists()"
Severity: #error

Mapping: IneraFormularResponseToFormType
Source: IneraFormularResponse
Target: "http://rivta.se/domains/infrastructure_eservicesupply_forminteraction/formType|2.1"
Id: forminteraction-formtype
Title: "forminteraction 2.1 — FormType"
* identifier -> "formId"
* questionnaire -> "templateId + templateVersion"
* status -> "formStatus"
* subject -> "subjectOfCare"
* author -> "actor (CreateForm, SaveForm)"
* authored -> "lastSavedDate"
* item -> "answeredPages / questionBlocks / questions"
* item.answer -> "QuestionType.answers (AnswerType)"
* item.answer.value[x] -> "AnswerType.value, eller koden för valt answerAlternativeNumber"
