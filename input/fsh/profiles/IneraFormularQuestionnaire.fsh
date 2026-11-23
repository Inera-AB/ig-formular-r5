Profile: IneraFormularQuestionnaire
Parent: Questionnaire
Id: formular-questionnaire
Title: "Formulärmall"
Description: """Formulärmall i Formulärtjänsten. Motsvarar FormTemplateType och FormTemplateInfoType i tjänstekontraktet infrastructure:eservicesupply:forminteraction 2.1.

Mallen identifieras med sin **versionerade kanoniska adress** `url|version`. Formulärutskick och formulärsvar pekar ut mallen med den adressen.

Mappningen mot tjänstekontraktet, inklusive vilka element som inte ingår i den här versionen och varför, finns på sidan [Mappning mot forminteraction 2.1](mapping-forminteraction.html)."""

// ----- Identitet och metadata -----
* url 1..1 MS
* url ^short = "Mallens kanoniska adress (templateId)"
* url ^definition = "Kanonisk adress som tillsammans med version identifierar mallen. Motsvarar templateId."
* version 1..1 MS
* version ^short = "Mallversion (templateVersion)"
* version ^definition = "Mallens version som ett heltal, till exempel 1. Motsvarar templateVersion, som är ett heltal i tjänstekontraktet. Ingår i den versionerade kanoniska adressen `url|version`."
* version obeys formular-q-2
* name 0..1
* name ^short = "Maskinläsbart namn (formName)"
* name ^definition = "Maskinläsbart namn på mallen. Motsvarar formName."
* title 1..1 MS
* title ^short = "Rubrik som visas för invånaren (formTitle)"
* title ^definition = "Mallens rubrik, som visas för invånaren. Motsvarar formTitle."
* status MS
* status ^short = "Publiceringsstatus: draft | active | retired"
* status ^definition = "Mallens publiceringsstatus. Unpublished och Pending blir draft, Published blir active och Archived blir retired. Koden unknown används inte."
* identifier MS
* identifier ^short = "Kompletterande identifierare för mallen"
* identifier ^definition = "Kompletterande identifierare, till exempel källsystemets id för mallen. Mallens identitet är alltid url och version."
* description MS
* description ^short = "Beskrivning och instruktion till invånaren (description)"
* description ^definition = "Beskrivning och instruktion som visas för invånaren, till exempel \"Besvara formuläret före ditt besök.\" Motsvarar description."
* purpose MS
* purpose ^short = "Beskrivning för vårdpersonal (descriptionInternal)"
* purpose ^definition = "Beskrivning för vårdpersonal. Visas inte för invånaren. Motsvarar descriptionInternal."
* language 0..1 MS
* language ^short = "Mallens språk (language), BCP-47"
* language ^definition = "Språket mallen är skriven på, enligt BCP-47, till exempel sv. Motsvarar language."
* code MS
* code ^short = "Kod för hela formuläret (code)"
* code ^definition = "Kod som klassificerar formuläret som helhet, till exempel en LOINC-kod för ett standardiserat instrument. Motsvarar code (codeValue och codeSystem) på mallnivå."

// ----- Kategori -----
* useContext ^slicing.discriminator.type = #value
* useContext ^slicing.discriminator.path = "code"
* useContext ^slicing.rules = #open
* useContext contains formularKategori 0..1 MS
* useContext[formularKategori] ^short = "Formulärkategori (category)"
* useContext[formularKategori] ^definition = "Formulärets kategori. Motsvarar category. Se sidan Mappning till profiler om kodverkets status."
* useContext[formularKategori].code = $usage-context-type#focus
* useContext[formularKategori].value[x] only CodeableConcept
* useContext[formularKategori].valueCodeableConcept from FormularKategoriVS (example)

// ----- Extensions -----
* extension contains
    AnonymousForm named anonymousForm 0..1 MS
    and FormMandatory named formMandatory 0..1 MS
    and HealthcareFacility named healthcareFacility 1..1 MS
* extension[anonymousForm] ^short = "Anonymt formulär (anonymousForm)"
* extension[formMandatory] ^short = "Obligatoriskt formulär (mandatory)"
* extension[healthcareFacility] ^short = "Vårdenhet som äger mallen (healthCareFacilityUnit)"

// ----- Frågestruktur -----
* item MS
* item ^short = "Sida → frågeblock → fråga"
* item ^definition = "Mallens frågestruktur. Första nivån är sidor (TemplatePageType), andra nivån frågeblock (TemplateQuestionBlockType) och tredje nivån frågor (TemplateQuestionType). Sidor och frågeblock har type = group."
* item.linkId MS
* item.linkId ^short = "Stabil identifierare för sidan, blocket eller frågan"
* item.code MS
* item.code ^short = "Kod för frågan (code)"
* item.code ^definition = "Kod som anger frågans betydelse, till exempel en SNOMED CT- eller LOINC-kod. Motsvarar code (codeValue och codeSystem) på frågan. codeSystem anges som OID i tjänstekontraktet och skrivs som `urn:oid:` följt av OID:n i system, om det inte finns en känd FHIR-adress för kodsystemet."
* item.text MS
* item.text ^short = "Frågetext (subject)"
* item.type MS
* item.type ^short = "Frågetyp"
* item.type ^definition = "Frågans typ. En fråga med kodade svarsalternativ har type = coding. En fråga med svarsalternativ utan kod har type = string. Se sidan Mappning mot forminteraction 2.1."
* item.enableWhen MS
* item.enableWhen ^short = "Villkor för att frågan visas (questionSuperior)"
* item.answerConstraint MS
* item.answerConstraint ^short = "Hur svarsalternativen begränsar svaret"
* item.answerConstraint ^definition = "Ska anges när answerOption finns. optionsOnly för en stängd lista och optionsOrString när invånaren även kan skriva ett eget svar."
* item.answerOption MS
* item.answerOption ^short = "Svarsalternativ (answerAlternatives)"
* item.answerOption ^definition = "Fördefinierade svarsalternativ. Har svarsalternativen en kod i tjänstekontraktet (AnswerAlternativeType.code) anges de som valueCoding med system, code och alternativets text som display. Saknar de kod anges de som valueString med alternativets text."
* item.answerOption obeys formular-q-1
* item.answerOption.value[x] MS

Invariant: formular-q-2
Description: "Mallversionen ska vara ett heltal, eftersom templateVersion är ett heltal i tjänstekontraktet."
Expression: "matches('^[0-9]+$')"
Severity: #error

Invariant: formular-q-1
Description: "Ett svarsalternativ av typen Coding ska ha system."
Expression: "value.ofType(Coding).exists() implies value.ofType(Coding).system.exists()"
Severity: #error

Mapping: IneraFormularQuestionnaireToFormTemplateType
Source: IneraFormularQuestionnaire
Target: "http://rivta.se/domains/infrastructure_eservicesupply_forminteraction/formTemplateType|2.1"
Id: forminteraction-formtemplatetype
Title: "forminteraction 2.1 — FormTemplateType"
* url -> "templateId"
* version -> "templateVersion"
* name -> "formName"
* title -> "formTitle"
* description -> "description"
* purpose -> "descriptionInternal"
* language -> "language"
* status -> "publishStatus"
* code -> "code"
* useContext[formularKategori] -> "category"
* extension[anonymousForm] -> "anonymousForm"
* extension[formMandatory] -> "mandatory"
* extension[healthcareFacility] -> "healthCareFacilityUnit"
* item -> "pages / questionBlocks / questions"
* item.code -> "TemplateQuestionType.code"
* item.text -> "TemplateQuestionType.subject"
* item.required -> "TemplateQuestionType.mandatory"
* item.maxLength -> "TemplateQuestionType.answerMaxLength"
* item.enableWhen -> "TemplateQuestionType.questionSuperior"
* item.answerOption -> "TemplateQuestionType.answerAlternatives"
* item.answerOption.value[x] -> "AnswerAlternativeType.code + alternativeValue"
