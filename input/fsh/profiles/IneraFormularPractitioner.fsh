Profile: IneraFormularPractitioner
Parent: Practitioner
Id: formular-practitioner
Title: "Practitioner (spegling av SEBasePractitioner)"
Description: "R5-spegling av HL7 Swedens basprofil SEBasePractitioner (hl7se.fhir.base 1.1.0, FHIR R4). Speglar identifier-slicing (HSA-id), name-kardinalitet samt qualification-slicing (förskrivarkod, legitimationskod, HOSP/SOSNYK/SKR-yrkeskoder och HSA-befattning). Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler."
* ^purpose = "Svensk basprofilering i R5 av vårdpersonal i formulärflödet."

* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.description = "Slicing för svensk personalidentifierare (HSA-id)"
* identifier ^slicing.rules = #open
* identifier ^short = "Svenska personalidentifierare"
* identifier contains hsaid 0..1
* identifier[hsaid] ^short = "HSA-id"
* identifier[hsaid] ^definition = "Personens HSA-id ur HSA-katalogen."
* identifier[hsaid].type = $v2-0203#PRN
* identifier[hsaid].system 1..1
* identifier[hsaid].system = $hsaid

* name 0..1
* name ^short = "Personens namn (högst ett)"
* name ^definition = "Personens officiella namn. SEBasePractitioner begränsar name till högst en förekomst; kardinaliteten speglas här. Datatypsprofilen SEBaseHumanName ingår inte i speglingen."

* address.extension contains SEAddressPersonType named officialAddressType 0..1
* address.extension[officialAddressType] ^short = "Officiell adresstyp"
* address.extension[officialAddressType] ^definition = "Adresstyp enligt SEBaseAddressPersonVS (folkbokföringsadress, särskild postadress m.m.)."

* qualification.identifier ^slicing.discriminator.type = #value
* qualification.identifier ^slicing.discriminator.path = "system"
* qualification.identifier ^slicing.rules = #open
* qualification.identifier ^short = "Identifierare för behörighet (förskrivarkod, legitimationskod)"
* qualification.identifier contains
    prescriber 0..1 and
    legitimation 0..1
* qualification.identifier[prescriber] ^short = "Förskrivarkod"
* qualification.identifier[prescriber] ^definition = "Socialstyrelsens förskrivarkod."
* qualification.identifier[prescriber].system 1..1
* qualification.identifier[prescriber].system = "urn:oid:1.2.752.116.3.1.2"
* qualification.identifier[legitimation] ^short = "Legitimationskod"
* qualification.identifier[legitimation] ^definition = "Socialstyrelsens legitimationskod."
* qualification.identifier[legitimation].system 1..1
* qualification.identifier[legitimation].system = "urn:oid:1.2.752.116.3.1.1"

* qualification.code.coding ^slicing.discriminator.type = #value
* qualification.code.coding ^slicing.discriminator.path = "system"
* qualification.code.coding ^slicing.rules = #open
* qualification.code.coding ^short = "Kvalifikationskoder (HOSP, SOSNYK, SKR-yrke, HSA-befattning)"
* qualification.code.coding contains
    hosp 0..1 and
    sosnyk 0..1 and
    skr-yrke 0..1 and
    hsa-befattning 0..1
* qualification.code.coding[hosp] ^short = "Legitimerat yrke (HOSP)"
* qualification.code.coding[hosp] ^definition = "Legitimerat yrke enligt Socialstyrelsens HOSP-register."
* qualification.code.coding[hosp].system 1..1
* qualification.code.coding[hosp].system = "urn:oid:1.2.752.116.3.1.3"
* qualification.code.coding[hosp].code from http://hl7.se/fhir/ig/base/ValueSet/SEBaseHOSPLegitimationsYrkeVS (preferred)
* qualification.code.coding[sosnyk] ^short = "Yrke enligt SOSNYK"
* qualification.code.coding[sosnyk] ^definition = "Yrke enligt Socialstyrelsens nomenklatur för yrkeskategorier (SOSNYK)."
* qualification.code.coding[sosnyk].system 1..1
* qualification.code.coding[sosnyk].system = "urn:oid:1.2.752.116.1.3.6"
* qualification.code.coding[sosnyk].code from http://hl7.se/fhir/ig/base/ValueSet/SEBaseSOSNYKVS (preferred)
* qualification.code.coding[skr-yrke] ^short = "Yrke enligt SKR (SNOMED CT)"
* qualification.code.coding[skr-yrke] ^definition = "Yrkeskod enligt SKR:s urval ur SNOMED CT."
* qualification.code.coding[skr-yrke].system 1..1
* qualification.code.coding[skr-yrke].system = $sct
* qualification.code.coding[skr-yrke].code from http://hl7.se/fhir/ig/base/ValueSet/SEBaseSKRYrkeVS (extensible)
* qualification.code.coding[hsa-befattning] ^short = "Befattning enligt HSA"
* qualification.code.coding[hsa-befattning] ^definition = "Befattningskod enligt HSA (KV Befattning). Systemet är OID 1.2.752.129.2.2.1.4."
* qualification.code.coding[hsa-befattning] from http://hl7.se/fhir/ig/base/ValueSet/SEBaseHSABefattningVS (preferred)
* qualification.code.coding[hsa-befattning].system 1..1
* qualification.code.coding[hsa-befattning].system = "urn:oid:1.2.752.129.2.2.1.4"
