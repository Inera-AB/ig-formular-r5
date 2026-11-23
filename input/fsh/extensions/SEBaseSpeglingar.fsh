Extension: SEAddressPersonType
Id: se-address-person-type
Title: "Officiell adresstyp (spegling av SEBaseAddressPersonExtension)"
Description: "R5-spegling av HL7 Swedens SEBaseAddressPersonExtension (hl7se.fhir.base 1.1.0, FHIR R4). Anger adressens officiella typ — folkbokföringsadress, särskild postadress m.m. — enligt SEBaseAddressPersonVS. Speglingen har egen kanonisk adress eftersom en R4-extension inte kan användas i en R5-IG."
Context: Address
* extension ..0
* value[x] 1..1
* value[x] only CodeableConcept
* value[x] from http://hl7.se/fhir/ig/base/ValueSet/SEBaseAddressPersonVS (preferred)
* value[x] ^short = "Adresstyp enligt SEBaseAddressPersonVS"
* value[x] ^definition = "Adressens officiella typ. SEBase binder med styrkan required. Här används preferred eftersom R4-värdemängden inte kan läsas in i en R5-IG."
