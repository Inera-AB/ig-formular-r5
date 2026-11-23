Profile: IneraFormularPatient
Parent: Patient
Id: formular-patient
Title: "Patient (spegling av SEBasePatient)"
Description: "R5-spegling av HL7 Swedens basprofil SEBasePatient (hl7se.fhir.base 1.1.0, FHIR R4). Begränsningarna (identifier-slicing för personnummer/samordningsnummer/nationellt reservnummer, name-kardinalitet, bindningar) är kopierade från originalet, eftersom en R5-profil inte kan bygga på en R4-profil. Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler."
* ^purpose = "Svensk basprofilering i R5 av patienten i formulärflödet."

* meta.security.code from http://hl7.se/fhir/ig/base/ValueSet/SecurityLabelVS (extensible)
* meta.security ^short = "Säkerhetsetiketter (t.ex. sekretessmarkering)"
* meta.security ^definition = "Säkerhetsetiketter enligt HL7 SE-basens SecurityLabelVS, bl.a. sekretessmarkering och skyddade personuppgifter."

* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.description = "Slicing för svenska patientidentifierare"
* identifier ^slicing.rules = #open
* identifier ^short = "Svenska patientidentifierare"
* identifier contains
    personnummer 0..1 and
    samordningsnummer 0..1 and
    nationelltReservnummer 0..1
* identifier[personnummer] ^short = "Personnummer"
* identifier[personnummer] ^definition = "Svenskt personnummer enligt E-hälsomyndighetens identifierarsystem."
* identifier[personnummer].system 1..1
* identifier[personnummer].system = $personnummer
* identifier[samordningsnummer] ^short = "Samordningsnummer"
* identifier[samordningsnummer] ^definition = "Svenskt samordningsnummer enligt E-hälsomyndighetens identifierarsystem."
* identifier[samordningsnummer].system 1..1
* identifier[samordningsnummer].system = $samordningsnummer
* identifier[nationelltReservnummer] ^short = "Nationellt reservnummer"
* identifier[nationelltReservnummer] ^definition = "Nationellt reservnummer enligt E-hälsomyndighetens identifierarsystem."
* identifier[nationelltReservnummer].system 1..1
* identifier[nationelltReservnummer].system = $reservnummer

* name 0..1
* name ^short = "Patientens namn (högst ett)"
* name ^definition = "Patientens officiella namn. SEBasePatient begränsar name till högst en förekomst; kardinaliteten speglas här. Datatypsprofilen SEBaseHumanName ingår inte i speglingen."

* maritalStatus from http://hl7.se/fhir/ig/base/ValueSet/SEBaseMaritalStatusVS (extensible)
* maritalStatus ^short = "Civilstånd (svensk värdemängd)"
* maritalStatus ^definition = "Civilstånd bundet till HL7 SE-basens SEBaseMaritalStatusVS som utöver de internationella koderna inkluderar det svenska kodsystemet se-base-marital-status."
