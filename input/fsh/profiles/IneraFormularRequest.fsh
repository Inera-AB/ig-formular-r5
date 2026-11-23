Profile: IneraFormularRequest
Parent: ServiceRequest
Id: formular-request
Title: "Formulärutskick"
Description: """Begäran om att en patient ska besvara en formulärmall (formulärutskick). Ett utskick motsvarar en FormRequestType i CreateFormRequest i tjänstekontraktet infrastructure:eservicesupply:forminteraction 2.1. Flera begäran i samma anrop blir flera ServiceRequest.

Utskickets status sätts av Formulärtjänsten. Vårdsystemet skapar utskicket och kan sedan bara läsa det. Statusmodellen beskrivs på sidan [Mappning till profiler](mappings.html)."""

* extension contains
    QuestionnaireCanonical named questionnaireCanonical 1..1 MS and
    ClinicalProcessInterestId named clinicalProcessInterestId 0..1 MS and
    KeepUntil named keepUntil 0..1 MS
* extension[questionnaireCanonical] ^short = "Formulärmallen som ska besvaras (templateId, templateVersion)"
* extension[clinicalProcessInterestId] ^short = "Hälsoärende (clinicalProcessInterestId)"
* extension[keepUntil] ^short = "Hur länge formuläret sparas (keepUntil)"

* code from http://hl7.org/fhir/ValueSet/procedure-code (example)
* code ^binding.description = "Används inte. Formulärmallen anges med extensionen questionnaire-canonical."

* identifier MS
* identifier ^short = "Utskickets identifierare"
* identifier ^definition = "Identifierare för utskicket. Formulärtjänsten lägger till formulärinstansens formId. Vårdsystemet kan också ange egna identifierare, med ett eget system."
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "formId skiljs från andra identifierare genom sitt system."
* identifier contains formId 0..1 MS
* identifier[formId] ^short = "Formulärinstansens id (formId)"
* identifier[formId] ^definition = "Det formId som Formulärtjänsten tilldelar formulärinstansen när utskicket skapas."
* identifier[formId].system 1..1
* identifier[formId].system = $formid
* identifier[formId].value 1..1

* status MS
* status ^short = "active | completed | revoked | entered-in-error"
* status ^definition = "Utskickets status. Sätts av Formulärtjänsten. Se statusmodellen på sidan Mappning till profiler."

* intent = #order
* intent ^short = "Alltid order"

* subject 1..1 MS
* subject only Reference(formular-patient)
* subject ^short = "Patienten som ska besvara formuläret (subjectOfCare)"
* subject ^definition = "Patienten som utskicket gäller. Ett utskick riktas alltid till en identifierad patient. Tjänstekontraktet tillåter anonyma utskick, men de ingår inte i den här versionen."

* requester 1..1 MS
* requester only Reference(formular-practitioner-role or formular-organization)
* requester ^short = "Beställande vårdenhet eller vårdpersonal (healthcare_facility_CareUnit)"
* requester ^definition = "Den som beställer utskicket: vårdenheten (Organization) eller vårdpersonal i sitt medarbetaruppdrag (PractitionerRole), där uppdraget anger vårdenheten."

* performer ..1 MS
* performer only Reference(formular-patient or RelatedPerson)
* performer ^short = "Den som ska fylla i formuläret, om annan än patienten"

* occurrence[x] only dateTime or Period
* occurrence[x] 1..1 MS
* occurrence[x] ^short = "Sista svarsdag (expireDate)"
* occurrence[x] ^definition = "När formuläret ska vara besvarat. occurrenceDateTime anger sista svarsdag. occurrencePeriod anger en svarsperiod där end är sista svarsdag."

* authoredOn MS
* authoredOn ^short = "När utskicket skapades"

* patientInstruction MS
* patientInstruction ^short = "Text till patienten (formText)"
* patientInstruction ^definition = "Text för just det här utskicket som visas för patienten tillsammans med formuläret. Motsvarar formText."

Mapping: IneraFormularRequestToFormRequestType
Source: IneraFormularRequest
Target: "http://rivta.se/domains/infrastructure_eservicesupply_forminteraction/formRequestType|2.1"
Id: forminteraction-formrequesttype
Title: "forminteraction 2.1 — FormRequestType"
* -> "CreateFormRequest.formRequests"
* extension[questionnaireCanonical] -> "templateId + templateVersion"
* extension[clinicalProcessInterestId] -> "clinicalProcessInterestId"
* identifier[formId] -> "CreateFormRequestResponse.formId"
* subject -> "subjectOfCare"
* requester -> "healthcare_facility_CareUnit"
* occurrence[x] -> "expireDate"
* extension[keepUntil] -> "keepUntil"
* patientInstruction -> "formText"
