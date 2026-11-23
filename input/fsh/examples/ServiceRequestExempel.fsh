Instance: servicerequest-exempel
InstanceOf: IneraFormularRequest
Usage: #example
Title: "Formulärutskick — hälsodeklaration till Kalle Grankvist"
Description: "Exempel på formulärutskick: Doris Doktor på Testvårdcentralen ber Kalle Grankvist att besvara hälsodeklarationen (version 1) senast 2026-12-15."
* extension[questionnaireCanonical].valueCanonical = "https://fhir.inera.se/ig/formular-r5/Questionnaire/halsodeklaration|1"
* extension[clinicalProcessInterestId].valueIdentifier.value = "TSTNMT2321000156-ALFA#HD-2026-0042"
* extension[clinicalProcessInterestId].valueIdentifier.assigner = Reference(organization-vardenhet-exempel)
* extension[clinicalProcessInterestId].valueIdentifier.assigner.display = "Testvårdcentralen"
* extension[keepUntil].valueDate = "2027-11-16"
* identifier[formId].system = $formid
* identifier[formId].value = "F-2026-000123"
* status = #completed
* intent = #order
* subject = Reference(patient-exempel)
* subject.display = "Kalle Grankvist"
* requester = Reference(practitioner-role-exempel)
* requester.display = "Doris Doktor, Testvårdcentralen"
* authoredOn = "2026-11-16"
* occurrencePeriod.start = "2026-11-16"
* occurrencePeriod.end = "2026-12-15"
* patientInstruction.instructionMarkdown = "Besvara hälsodeklarationen före ditt besök på Testvårdcentralen."
