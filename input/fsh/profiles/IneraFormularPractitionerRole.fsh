Profile: IneraFormularPractitionerRole
Parent: PractitionerRole
Id: formular-practitioner-role
Title: "PractitionerRole (spegling av SEBasePractitionerRole)"
Description: "R5-spegling av HL7 Swedens basprofil SEBasePractitionerRole (hl7se.fhir.base 1.1.0, FHIR R4). Speglar identifier-slicing (medarbetaruppdragets HSA-id) samt code/specialty-slicing (SOSNYK, SKR-yrke, HSA-befattning respektive SOSNYK/SKR-specialitet). Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler."
* ^purpose = "Svensk basprofilering i R5 av vårdpersonalens medarbetaruppdrag i formulärflödet."

* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.description = "Slicing för medarbetaruppdragets HSA-id"
* identifier ^slicing.rules = #open
* identifier ^short = "Uppdragets identifierare"
* identifier contains hsaid 0..1
* identifier[hsaid] ^short = "HSA-id för medarbetaruppdraget"
* identifier[hsaid] ^definition = "Medarbetaruppdragets HSA-id ur HSA-katalogen."
* identifier[hsaid].type = $v2-0203#PRN
* identifier[hsaid].system 1..1
* identifier[hsaid].system = $hsaid

* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #open
* code.coding ^short = "Rollkoder (SOSNYK, SKR-yrke, HSA-befattning)"
* code.coding contains
    sosnyk 0..1 and
    skr-yrke 0..1 and
    hsa-befattning 0..1
* code.coding[sosnyk] ^short = "Yrke enligt SOSNYK"
* code.coding[sosnyk].system 1..1
* code.coding[sosnyk].system = "urn:oid:1.2.752.116.1.3.6"
* code.coding[sosnyk].code from http://hl7.se/fhir/ig/base/ValueSet/SEBaseSOSNYKVS (preferred)
* code.coding[skr-yrke] ^short = "Yrke enligt SKR (SNOMED CT)"
* code.coding[skr-yrke].system 1..1
* code.coding[skr-yrke].system = $sct
* code.coding[skr-yrke].code from http://hl7.se/fhir/ig/base/ValueSet/SEBaseSKRYrkeVS (preferred)
* code.coding[hsa-befattning] ^short = "Befattning enligt HSA (KV Befattning)"
* code.coding[hsa-befattning] ^definition = "Befattningskod enligt HSA. Systemet är OID 1.2.752.129.2.2.1.4."
* code.coding[hsa-befattning].system 1..1
* code.coding[hsa-befattning].system = "urn:oid:1.2.752.129.2.2.1.4"
* code.coding[hsa-befattning].code from http://hl7.se/fhir/ig/base/ValueSet/SEBaseHSABefattningVS (preferred)

* specialty.coding ^slicing.discriminator.type = #value
* specialty.coding ^slicing.discriminator.path = "system"
* specialty.coding ^slicing.rules = #open
* specialty.coding ^short = "Specialitetskoder (SOSNYK, SKR-specialitet)"
* specialty.coding contains
    sosnyk 0..1 and
    skr-yrke 0..1
* specialty.coding[sosnyk] ^short = "Specialitet enligt SOSNYK"
* specialty.coding[sosnyk].system 1..1
* specialty.coding[sosnyk].system = "urn:oid:1.2.752.116.1.3.6"
* specialty.coding[sosnyk].code from http://hl7.se/fhir/ig/base/ValueSet/SEBaseSOSNYKVS (preferred)
* specialty.coding[skr-yrke] ^short = "Specialitet enligt SKR (SNOMED CT)"
* specialty.coding[skr-yrke].system 1..1
* specialty.coding[skr-yrke].system = $sct
* specialty.coding[skr-yrke].code from http://hl7.se/fhir/ig/base/ValueSet/SEBaseSKRYrkeSpecialtyVS (preferred)

* practitioner only Reference(formular-practitioner)
* practitioner ^short = "Personen bakom uppdraget"
* organization only Reference(formular-organization)
* organization ^short = "Vårdenheten uppdraget gäller"
