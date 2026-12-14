// Två CapabilityStatements med kind = requirements: vad Formulärtjänsten ska erbjuda
// och vad ett anslutande vårdsystem minst ska klara. Tjänstens faktiska förmåga
// beskrivs av den CapabilityStatement som servern genererar på /metadata.

RuleSet: SearchParam(name, definition, type, doc)
* rest.resource[=].searchParam[+].name = "{name}"
* rest.resource[=].searchParam[=].definition = "{definition}"
* rest.resource[=].searchParam[=].type = #{type}
* rest.resource[=].searchParam[=].documentation = "{doc}"

Instance:      formulartjansten-server
InstanceOf:    CapabilityStatement
Usage:         #definition
Title:         "Formulärtjänsten som FHIR-server (krav)"
Description:   "Krav på det FHIR R5-API som Formulärtjänsten ska erbjuda anslutande vårdsystem."
* name = "FormulartjanstenServer"
* status = #draft
* experimental = false
* date = "2026-11-16"
* publisher = "Inera AB"
* description = "Krav på det FHIR R5-API som Formulärtjänsten ska erbjuda anslutande vårdsystem: formulärmallar (Questionnaire), formulärutskick (ServiceRequest) och formulärsvar (QuestionnaireResponse). Tjänstens faktiska förmåga anges av den CapabilityStatement som servern returnerar på /metadata."
* kind = #requirements
* fhirVersion = #5.0.0
* format[0] = #json
* format[+] = #xml
* rest.mode = #server
* rest.documentation = "Se sidan REST-interaktioner och sökparametrar för hur interaktionerna används."
* rest.security.description = "Se sidan Säkerhet och behörighet."

* rest.resource[0].type = #Questionnaire
* rest.resource[=].supportedProfile = Canonical(formular-questionnaire)
* rest.resource[=].documentation = "Formulärmallar. Vårdsystem med behörighet kan skapa och uppdatera mallar. En ändring av en publicerad mall ger en ny mallversion. En sökning ger bara mallar som den anropande vårdenheten får använda: egna mallar och mallar som delas med vårdenheten nationellt, inom länet eller via vårdgivaren."
* rest.resource[=].interaction[0].code = #create
* rest.resource[=].interaction[+].code = #update
* rest.resource[=].interaction[+].code = #read
* rest.resource[=].interaction[+].code = #search-type
* insert SearchParam(url, http://hl7.org/fhir/SearchParameter/CanonicalResource-url, uri, Mallens kanoniska adress.)
* insert SearchParam(version, http://hl7.org/fhir/SearchParameter/CanonicalResource-version, token, Mallversion. Används tillsammans med url.)
* insert SearchParam(status, http://hl7.org/fhir/SearchParameter/CanonicalResource-status, token, Publiceringsstatus.)
* insert SearchParam(context, http://hl7.org/fhir/SearchParameter/CanonicalResource-context, token, Formulärkategori eller delningsområde.)
* insert SearchParam(context-type-value, http://hl7.org/fhir/SearchParameter/CanonicalResource-context-type-value, composite, Kategori eller delningsområde tillsammans med typen topic eller jurisdiction.)
* insert SearchParam(title, http://hl7.org/fhir/SearchParameter/CanonicalResource-title, string, Mallens rubrik.)

* rest.resource[+].type = #ServiceRequest
* rest.resource[=].supportedProfile = Canonical(formular-request)
* rest.resource[=].documentation = "Formulärutskick. Vårdsystemet skapar utskick och kan sedan läsa och söka dem. Status ändras bara av Formulärtjänsten."
* rest.resource[=].interaction[0].code = #create
* rest.resource[=].interaction[+].code = #read
* rest.resource[=].interaction[+].code = #search-type
* insert SearchParam(patient, http://hl7.org/fhir/SearchParameter/clinical-patient, reference, Utskick till en viss patient.)
* insert SearchParam(requester, http://hl7.org/fhir/SearchParameter/ServiceRequest-requester, reference, Utskick från en viss beställare.)
* insert SearchParam(status, http://hl7.org/fhir/SearchParameter/ServiceRequest-status, token, Utskickets status.)
* insert SearchParam(identifier, http://hl7.org/fhir/SearchParameter/clinical-identifier, token, Formulärinstansens id.)

* rest.resource[+].type = #QuestionnaireResponse
* rest.resource[=].supportedProfile = Canonical(formular-response)
* rest.resource[=].documentation = "Formulärsvar. Skapas av Formulärtjänsten när invånaren besvarar formuläret. Vårdsystemet kan läsa, söka och gallra svar."
* rest.resource[=].interaction[0].code = #read
* rest.resource[=].interaction[+].code = #search-type
* rest.resource[=].interaction[+].code = #delete
* insert SearchParam(based-on, http://hl7.org/fhir/SearchParameter/QuestionnaireResponse-based-on, reference, Svar på ett visst utskick.)
* insert SearchParam(patient, http://hl7.org/fhir/SearchParameter/clinical-patient, reference, Svar som gäller en viss patient.)
* insert SearchParam(status, http://hl7.org/fhir/SearchParameter/QuestionnaireResponse-status, token, Svarets status.)
* insert SearchParam(questionnaire, http://hl7.org/fhir/SearchParameter/QuestionnaireResponse-questionnaire, reference, Svar på en viss mall.)

Instance:      vardsystem-klient
InstanceOf:    CapabilityStatement
Usage:         #definition
Title:         "Vårdsystem som FHIR-klient (krav)"
Description:   "Det ett anslutande vårdsystem minst ska klara som FHIR R5-klient mot Formulärtjänsten."
* name = "VardsystemKlient"
* status = #draft
* experimental = false
* date = "2026-11-16"
* publisher = "Inera AB"
* description = "Det ett anslutande vårdsystem minst ska klara: söka och hämta formulärmallar, skapa formulärutskick och hämta formulärsvar på sina utskick. Att skapa mallar och gallra svar är frivilligt."
* kind = #requirements
* fhirVersion = #5.0.0
* format[0] = #json
* rest.mode = #client

* rest.resource[0].type = #Questionnaire
* rest.resource[=].supportedProfile = Canonical(formular-questionnaire)
* rest.resource[=].interaction[0].code = #read
* rest.resource[=].interaction[+].code = #search-type
* insert SearchParam(url, http://hl7.org/fhir/SearchParameter/CanonicalResource-url, uri, Mallens kanoniska adress.)
* insert SearchParam(version, http://hl7.org/fhir/SearchParameter/CanonicalResource-version, token, Mallversion.)
* insert SearchParam(status, http://hl7.org/fhir/SearchParameter/CanonicalResource-status, token, Publiceringsstatus.)

* rest.resource[+].type = #ServiceRequest
* rest.resource[=].supportedProfile = Canonical(formular-request)
* rest.resource[=].interaction[0].code = #create
* rest.resource[=].interaction[+].code = #read

* rest.resource[+].type = #QuestionnaireResponse
* rest.resource[=].supportedProfile = Canonical(formular-response)
* rest.resource[=].interaction[0].code = #search-type
* insert SearchParam(based-on, http://hl7.org/fhir/SearchParameter/QuestionnaireResponse-based-on, reference, Svar på ett visst utskick.)
