// Instansens id måste vara samma som sista delen av url.
Instance: halsodeklaration
InstanceOf: IneraFormularQuestionnaire
Usage: #example
Title: "Formulärmall — Hälsodeklaration"
Description: "Exempel på formulärmall: hälsodeklaration inför besök. Två sidor med frågeblock, frågor med kod (LOINC och SNOMED CT), svarsalternativ med kod (SNOMED CT), svarsalternativ utan kod och en följdfråga som bara visas vid ett visst svar."
* url = "https://fhir.inera.se/ig/formular-r5/Questionnaire/halsodeklaration"
* version = "1"
* versionAlgorithmString = "integer"
* name = "Halsodeklaration"
* title = "Hälsodeklaration"
* status = #active
* language = #sv
* date = "2026-11-16"
* description = "Besvara frågorna innan ditt besök. Svaren används som underlag vid besöket."
* purpose = "Hälsodeklaration inför nybesök. Svaren läses av vårdpersonal före besöket."
* extension[anonymousForm].valueBoolean = false
* extension[formMandatory].valueBoolean = false
* extension[healthcareFacility].valueReference = Reference(organization-vardenhet-exempel)
* extension[healthcareFacility].valueReference.display = "Testvårdcentralen"
* useContext[formularKategori].code = $usage-context-type#topic
* useContext[formularKategori].valueCodeableConcept = FormularKategoriCS#halsodeklaration "Hälsodeklaration"
* useContext[delningOmrade].code = $usage-context-type#jurisdiction
* useContext[delningOmrade].valueCodeableConcept = $iso3166-2#SE-AB "Stockholms län"

// Sida 1
* item[0].linkId = "1"
* item[0].type = #group
* item[0].text = "Kroppsmått"
* item[0].item[0].linkId = "1-1"
* item[0].item[0].type = #group
* item[0].item[0].text = "Längd och vikt"
* item[0].item[0].item[0].linkId = "1-1-1"
* item[0].item[0].item[0].type = #decimal
* item[0].item[0].item[0].text = "Hur lång är du (cm)?"
* item[0].item[0].item[0].code = $loinc#8302-2 "Body height"
* item[0].item[0].item[0].required = true
* item[0].item[0].item[1].linkId = "1-1-2"
* item[0].item[0].item[1].type = #decimal
* item[0].item[0].item[1].text = "Hur mycket väger du (kg)?"
* item[0].item[0].item[1].code = $loinc#29463-7 "Body weight"
* item[0].item[0].item[1].required = true

// Sida 2
* item[1].linkId = "2"
* item[1].type = #group
* item[1].text = "Levnadsvanor"
* item[1].item[0].linkId = "2-1"
* item[1].item[0].type = #group
* item[1].item[0].text = "Tobak"
// Fråga och svarsalternativ med kod (code i tjänstekontraktet)
* item[1].item[0].item[0].linkId = "2-1-1"
* item[1].item[0].item[0].type = #coding
* item[1].item[0].item[0].code = $sct#229819007 "Tobacco use and exposure"
* item[1].item[0].item[0].answerConstraint = #optionsOnly
* item[1].item[0].item[0].text = "Röker du?"
* item[1].item[0].item[0].required = true
* item[1].item[0].item[0].answerOption[0].valueCoding = $sct#77176002 "Smoker"
* item[1].item[0].item[0].answerOption[1].valueCoding = $sct#8517006 "Ex-smoker"
* item[1].item[0].item[0].answerOption[2].valueCoding = $sct#8392000 "Non-smoker"
* item[1].item[0].item[1].linkId = "2-1-2"
* item[1].item[0].item[1].type = #integer
* item[1].item[0].item[1].text = "Hur många cigaretter röker du per dag?"
* item[1].item[0].item[1].enableWhen.question = "2-1-1"
* item[1].item[0].item[1].enableWhen.operator = #=
* item[1].item[0].item[1].enableWhen.answerCoding = $sct#77176002 "Smoker"
* item[1].item[1].linkId = "2-2"
* item[1].item[1].type = #group
* item[1].item[1].text = "Övrigt"
// Svarsalternativ utan kod
* item[1].item[1].item[0].linkId = "2-2-1"
* item[1].item[1].item[0].type = #string
* item[1].item[1].item[0].answerConstraint = #optionsOnly
* item[1].item[1].item[0].text = "Hur ofta tar du läkemedel?"
* item[1].item[1].item[0].required = true
* item[1].item[1].item[0].answerOption[0].valueString = "Varje dag"
* item[1].item[1].item[0].answerOption[1].valueString = "Ibland"
* item[1].item[1].item[0].answerOption[2].valueString = "Aldrig"
* item[1].item[1].item[1].linkId = "2-2-2"
* item[1].item[1].item[1].type = #text
* item[1].item[1].item[1].text = "Är det något mer du vill att vi ska veta inför besöket?"
* item[1].item[1].item[1].required = false
