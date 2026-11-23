Instance: patient-exempel
InstanceOf: IneraFormularPatient
Usage: #example
Title: "Patient — Kalle Grankvist"
Description: "Exempelpatient med personnummer (testnummer) enligt profilen formular-patient."
* identifier[personnummer].system = $personnummer
* identifier[personnummer].value = "191212121212"
* name.family = "Grankvist"
* name.given = "Kalle"
* gender = #male
* birthDate = "1912-12-12"

Instance: practitioner-exempel
InstanceOf: IneraFormularPractitioner
Usage: #example
Title: "Vårdpersonal — Doris Doktor"
Description: "Exempel på vårdpersonal med HSA-id (testvärde) enligt profilen formular-practitioner."
* identifier[hsaid].system = $hsaid
* identifier[hsaid].value = "TSTNMT2321000156-1079"
* name.family = "Doktor"
* name.given = "Doris"
* name.prefix = "Dr"

Instance: practitioner-role-exempel
InstanceOf: IneraFormularPractitionerRole
Usage: #example
Title: "Medarbetaruppdrag — Doris Doktors medarbetaruppdrag"
Description: "Exempel på medarbetaruppdrag som kopplar Doris Doktor till Testvårdcentralen. Används som requester i formulärutskick."
* identifier[hsaid].system = $hsaid
* identifier[hsaid].value = "TSTNMT2321000156-MU01"
* practitioner = Reference(practitioner-exempel)
* practitioner.display = "Dr Doris Doktor"
* organization = Reference(organization-vardenhet-exempel)
* organization.display = "Testvårdcentralen"

Instance: organization-vardenhet-exempel
InstanceOf: IneraFormularOrganization
Usage: #example
Title: "Vårdenhet — Testvårdcentralen"
Description: "Exempel på vårdenhet med HSA-id (testvärde). Mallägande och beställande enhet i exemplen."
* identifier[hsaid].system = $hsaid
* identifier[hsaid].value = "TSTNMT2321000156-ALFA"
* name = "Testvårdcentralen"
* active = true
