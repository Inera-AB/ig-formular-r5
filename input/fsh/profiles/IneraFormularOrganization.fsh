Profile: IneraFormularOrganization
Parent: Organization
Id: formular-organization
Title: "Organization (spegling av SEBaseOrganization)"
Description: "R5-spegling av HL7 Swedens basprofil SEBaseOrganization (hl7se.fhir.base 1.1.0, FHIR R4). Speglar identifier-slicing (HSA-id och organisationsnummer) samt type-bindningen till HSA-verksamhetskoder. Används för vårdgivare och vårdenheter i formulärflödet (beställande enhet, mallägande enhet). Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler."
* ^purpose = "Svensk basprofilering i R5 av vårdgivare och vårdenheter i formulärflödet."

* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.description = "Slicing för svenska organisationsidentifierare"
* identifier ^slicing.rules = #open
* identifier ^short = "Svenska organisationsidentifierare"
* identifier contains
    hsaid 0..1 and
    organizationIdentifier 0..1
* identifier[hsaid] ^short = "HSA-id"
* identifier[hsaid] ^definition = "Organisationens/vårdenhetens HSA-id ur HSA-katalogen. Det är den identifierare som formulärflödet använder."
* identifier[hsaid].type = $v2-0203#PRN
* identifier[hsaid].system 1..1
* identifier[hsaid].system = $hsaid
* identifier[organizationIdentifier] ^short = "Organisationsnummer"
* identifier[organizationIdentifier] ^definition = "Organisationsnummer från Bolagsverket/Skatteverket."
* identifier[organizationIdentifier].type = $v2-0203#XX
* identifier[organizationIdentifier].system 1..1
* identifier[organizationIdentifier].system = $orgnr

* type from http://hl7.se/fhir/ig/base/ValueSet/SEBaseHSAVerksamhetVS (extensible)
* type ^short = "Verksamhetstyp (HSA verksamhetskod)"
* type ^definition = "Organisationens verksamhetstyp enligt HSA:s verksamhetskoder (SEBaseHSAVerksamhetVS)."

* name MS
* name ^short = "Organisationens/vårdenhetens namn"
