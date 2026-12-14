# Resource 1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide



## Resource Content

```json
{
  "resourceType" : "ImplementationGuide",
  "id" : "inera.blankett.formular-r5",
  "language" : "sv",
  "url" : "https://fhir.inera.se/ig/formular-r5/ImplementationGuide/inera.blankett.formular-r5",
  "version" : "1.0.0",
  "name" : "IneraFormular",
  "title" : "1177 formulärhantering (Formulärtjänsten) — FHIR R5 Implementation Guide",
  "status" : "draft",
  "date" : "2026-12-14T12:46:51+00:00",
  "publisher" : "Inera AB",
  "contact" : [{
    "name" : "Inera AB",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.inera.se"
    }]
  }],
  "description" : "FHIR R5-profiler för anslutning av vårdsystem till Ineras Formulärtjänst (1177 formulärhantering): formulärmallar (Questionnaire), formulärutskick (ServiceRequest) och formulärsvar (QuestionnaireResponse). Gränssnittet motsvarar för anslutande vårdsystem tjänstekontraktet infrastructure:eservicesupply:forminteraction 2.1.\n",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "SE",
      "display" : "Sweden"
    }]
  }],
  "packageId" : "inera.blankett.formular-r5",
  "fhirVersion" : ["5.0.0"],
  "dependsOn" : [{
    "id" : "hl7tx",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on HL7 Terminology"
    }],
    "uri" : "http://terminology.hl7.org/ImplementationGuide/hl7.terminology",
    "packageId" : "hl7.terminology.r5",
    "version" : "7.5.0"
  },
  {
    "id" : "hl7ext",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on the HL7 Extension Pack"
    }],
    "uri" : "http://hl7.org/fhir/extensions/ImplementationGuide/hl7.fhir.uv.extensions",
    "packageId" : "hl7.fhir.uv.extensions.r5",
    "version" : "5.4.1"
  }],
  "definition" : {
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-internal-dependency",
      "valueCode" : "hl7.fhir.uv.tools.r5#1.3.0"
    }],
    "resource" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-anonymous-form.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/anonymous-form"
      },
      "name" : "Anonymt formulär",
      "description" : "Anger om formulärmallen är avsedd för anonym ifyllnad. När värdet är true SKA formulärsvarets QuestionnaireResponse.subject utelämnas; när värdet är false eller extensionen saknas SKA subject anges. Motsvarar anonymousForm.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-formular-delningsomrade.html"
      }],
      "reference" : {
        "reference" : "ValueSet/formular-delningsomrade"
      },
      "name" : "Delningsområde för formulärmallar",
      "description" : "Områden som en formulärmall kan delas inom: hela Sverige (SE enligt ISO 3166) eller ett län (enligt ISO 3166-2). Motsvarar templatePropagate i tjänstekontraktet, som anger länen med koder enligt ISO 3166-2:SE.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-form-id.html"
      }],
      "reference" : {
        "reference" : "NamingSystem/form-id"
      },
      "name" : "Formulärinstansens id (formId)",
      "description" : "Identifierarsystem för det formId som Formulärtjänsten tilldelar varje formulärinstans. Används i ServiceRequest.identifier och QuestionnaireResponse.identifier.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-formular-kategori.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/formular-kategori"
      },
      "name" : "Formulärkategori",
      "description" : "Exempel på kategorier för formulärmallar, hämtade ur dagens mallbestånd. Kodverket är inte nationellt fastställt. Tjänstekontraktet anger kategori som fri text (category), och det finns i dag inget fastställt kodverk för formulärkategori. Kodverket är därför bundet med styrkan example: vårdgivare får använda egna kategorier.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-formular-questionnaire.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/formular-questionnaire"
      },
      "name" : "Formulärmall",
      "description" : "Formulärmall i Formulärtjänsten. Motsvarar FormTemplateType och FormTemplateInfoType i tjänstekontraktet infrastructure:eservicesupply:forminteraction 2.1.\n\nMallen identifieras med sin **versionerade kanoniska adress** `url|version`. Formulärutskick och formulärsvar pekar ut mallen med den adressen.\n\nMappningen mot tjänstekontraktet, inklusive vilka element som inte ingår i den här versionen och varför, finns på sidan [Mappning mot forminteraction 2.1](mapping-forminteraction.html).",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-questionnaire-canonical.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/questionnaire-canonical"
      },
      "name" : "Formulärmall för utskicket",
      "description" : "Pekar ut formulärmallen som ska besvaras i utskicket, som versionerad kanonisk adress `url|version`. ServiceRequest i R5 saknar ett element för en referens till Questionnaire (instantiatesCanonical tillåter bara ActivityDefinition och PlanDefinition). Motsvarar templateId och templateVersion i FormRequestType.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-halsodeklaration.html"
      }],
      "reference" : {
        "reference" : "Questionnaire/halsodeklaration"
      },
      "name" : "Formulärmall — Hälsodeklaration",
      "description" : "Exempel på formulärmall: hälsodeklaration inför besök. Två sidor med frågeblock, frågor med kod (LOINC och SNOMED CT), svarsalternativ med kod (SNOMED CT), svarsalternativ utan kod och en följdfråga som bara visas vid ett visst svar.",
      "isExample" : true,
      "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-questionnaire"]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-formular-response.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/formular-response"
      },
      "name" : "Formulärsvar",
      "description" : "Formulärsvar i Formulärtjänsten. Motsvarar FormType med svarsstrukturen PageType → QuestionBlockType → QuestionType → AnswerType i tjänstekontraktet infrastructure:eservicesupply:forminteraction 2.1.\n\nSvaret skapas och uppdateras av Formulärtjänsten när invånaren besvarar formuläret i 1177. Vårdsystemet hämtar svaret och kan gallra det. Statusmodell och aktörsmodell beskrivs på sidan [Mappning till profiler](mappings.html).",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-questionnaireresponse-pagaende-exempel.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/questionnaireresponse-pagaende-exempel"
      },
      "name" : "Formulärsvar — ifyllt men inte inskickat",
      "description" : "Exempel på ett formulärsvar där invånaren har besvarat alla frågor men ännu inte skickat in svaret (PENDING_COMPLETION i tjänstekontraktet). Statusen är in-progress, samma som för ett svar där ifyllnaden pågår (ONGOING).",
      "isExample" : true,
      "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-response"]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-questionnaireresponse-exempel.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/questionnaireresponse-exempel"
      },
      "name" : "Formulärsvar — Kalle Grankvists hälsodeklaration",
      "description" : "Exempel på inskickat formulärsvar på utskicket servicerequest-exempel. Visar svar på en fråga med kodade svarsalternativ, svar på en fråga med svarsalternativ utan kod och en fri textfråga som invånaren inte har besvarat.",
      "isExample" : true,
      "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-response"]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-formulartjansten-server.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/formulartjansten-server"
      },
      "name" : "Formulärtjänsten som FHIR-server (krav)",
      "description" : "Krav på det FHIR R5-API som Formulärtjänsten ska erbjuda anslutande vårdsystem.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-formular-request.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/formular-request"
      },
      "name" : "Formulärutskick",
      "description" : "Begäran om att en patient ska besvara en formulärmall (formulärutskick). Ett utskick motsvarar en FormRequestType i CreateFormRequest i tjänstekontraktet infrastructure:eservicesupply:forminteraction 2.1. Flera begäran i samma anrop blir flera ServiceRequest.\n\nUtskickets status sätts av Formulärtjänsten. Vårdsystemet skapar utskicket och kan sedan bara läsa det. Statusmodellen beskrivs på sidan [Mappning till profiler](mappings.html).",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-servicerequest-exempel.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/servicerequest-exempel"
      },
      "name" : "Formulärutskick — hälsodeklaration till Kalle Grankvist",
      "description" : "Exempel på formulärutskick: Doris Doktor på Testvårdcentralen ber Kalle Grankvist att besvara hälsodeklarationen (version 1) senast 2026-12-15.",
      "isExample" : true,
      "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-request"]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-clinical-process-interest-id.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/clinical-process-interest-id"
      },
      "name" : "Hälsoärendeidentitet",
      "description" : "Identifierare som kopplar formulärutskicket (och i förlängningen formulärsvaret) till ett hälsoärende hos framställaren. Motsvarar clinicalProcessInterestIdType i tjänstekontraktet: framställarens HSA-id i kombination med en för framställaren unik identifierare. Identifier.value bär den sammansatta identiteten; Identifier.assigner kan peka ut den framställande organisationen.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PractitionerRole"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PractitionerRole-practitioner-role-exempel.html"
      }],
      "reference" : {
        "reference" : "PractitionerRole/practitioner-role-exempel"
      },
      "name" : "Medarbetaruppdrag — Doris Doktors medarbetaruppdrag",
      "description" : "Exempel på medarbetaruppdrag som kopplar Doris Doktor till Testvårdcentralen. Används som requester i formulärutskick.",
      "isExample" : true,
      "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-practitioner-role"]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-form-mandatory.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/form-mandatory"
      },
      "name" : "Obligatoriskt formulär",
      "description" : "Anger om formuläret är obligatoriskt att besvara. Motsvarar mandatory.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-se-address-person-type.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/se-address-person-type"
      },
      "name" : "Officiell adresstyp (spegling av SEBaseAddressPersonExtension)",
      "description" : "R5-spegling av HL7 Swedens SEBaseAddressPersonExtension (hl7se.fhir.base 1.1.0, FHIR R4). Anger adressens officiella typ — folkbokföringsadress, särskild postadress m.m. — enligt SEBaseAddressPersonVS. Speglingen har egen kanonisk adress eftersom en R4-extension inte kan användas i en R5-IG.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-formular-organization.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/formular-organization"
      },
      "name" : "Organization (spegling av SEBaseOrganization)",
      "description" : "R5-spegling av HL7 Swedens basprofil SEBaseOrganization (hl7se.fhir.base 1.1.0, FHIR R4). Speglar identifier-slicing (HSA-id och organisationsnummer) samt type-bindningen till HSA-verksamhetskoder. Används för vårdgivare och vårdenheter i formulärflödet (beställande enhet, mallägande enhet). Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-formular-patient.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/formular-patient"
      },
      "name" : "Patient (spegling av SEBasePatient)",
      "description" : "R5-spegling av HL7 Swedens basprofil SEBasePatient (hl7se.fhir.base 1.1.0, FHIR R4). Begränsningarna (identifier-slicing för personnummer/samordningsnummer/nationellt reservnummer, name-kardinalitet, bindningar) är kopierade från originalet, eftersom en R5-profil inte kan bygga på en R4-profil. Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-patient-exempel.html"
      }],
      "reference" : {
        "reference" : "Patient/patient-exempel"
      },
      "name" : "Patient — Kalle Grankvist",
      "description" : "Exempelpatient med personnummer (testnummer) enligt profilen formular-patient.",
      "isExample" : true,
      "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-patient"]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-formular-practitioner.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/formular-practitioner"
      },
      "name" : "Practitioner (spegling av SEBasePractitioner)",
      "description" : "R5-spegling av HL7 Swedens basprofil SEBasePractitioner (hl7se.fhir.base 1.1.0, FHIR R4). Speglar identifier-slicing (HSA-id), name-kardinalitet samt qualification-slicing (förskrivarkod, legitimationskod, HOSP/SOSNYK/SKR-yrkeskoder och HSA-befattning). Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-formular-practitioner-role.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/formular-practitioner-role"
      },
      "name" : "PractitionerRole (spegling av SEBasePractitionerRole)",
      "description" : "R5-spegling av HL7 Swedens basprofil SEBasePractitionerRole (hl7se.fhir.base 1.1.0, FHIR R4). Speglar identifier-slicing (medarbetaruppdragets HSA-id) samt code/specialty-slicing (SOSNYK, SKR-yrke, HSA-befattning respektive SOSNYK/SKR-specialitet). Profilen byter förälder till HL7 Swedens R5-profil när en sådan finns, se sidan Mappning till profiler.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-keep-until.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/keep-until"
      },
      "name" : "Sparas till",
      "description" : "Datum för hur länge formuläret ska sparas i Formulärtjänsten innan det gallras eller arkiveras. Saknas extensionen sparas formuläret tills vidare. Det är den personuppgiftsansvarige som ansvarar för att formulär gallras. Motsvarar keepUntil i FormRequestType, där ett tomt värde betyder tills vidare. Varken ServiceRequest eller QuestionnaireResponse har ett element för hur länge information sparas.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-formular-kontexttyp.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/formular-kontexttyp"
      },
      "name" : "Typ av användningskontext för formulärmallar",
      "description" : "Typer av användningskontext som formulärmallar behöver men som saknas i HL7:s kodverk usage-context-type. Används i Questionnaire.useContext.code.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-formular-kategori.html"
      }],
      "reference" : {
        "reference" : "ValueSet/formular-kategori"
      },
      "name" : "Värdemängd för formulärkategori",
      "description" : "Exempel på formulärkategorier. Bindningen i profilen formular-questionnaire har styrkan example.",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-healthcare-facility.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/healthcare-facility"
      },
      "name" : "Vårdenhet",
      "description" : "Den vårdenhet som äger/tillhandahåller formulärmallen. Motsvarar healthCareFacilityUnit. Referensen får vara logisk: eftersom det saknas ett nationellt FHIR-register över organisationer tillåts antingen en direkt referens (reference) eller en logisk referens via identifier (HSA-id) — minst en av dem SKA finnas (invariant formular-1).",
      "isExample" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-organization-vardenhet-exempel.html"
      }],
      "reference" : {
        "reference" : "Organization/organization-vardenhet-exempel"
      },
      "name" : "Vårdenhet — Testvårdcentralen",
      "description" : "Exempel på vårdenhet med HSA-id (testvärde). Mallägande och beställande enhet i exemplen.",
      "isExample" : true,
      "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-organization"]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Practitioner"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Practitioner-practitioner-exempel.html"
      }],
      "reference" : {
        "reference" : "Practitioner/practitioner-exempel"
      },
      "name" : "Vårdpersonal — Doris Doktor",
      "description" : "Exempel på vårdpersonal med HSA-id (testvärde) enligt profilen formular-practitioner.",
      "isExample" : true,
      "profile" : ["https://fhir.inera.se/ig/formular-r5/StructureDefinition/formular-practitioner"]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-vardsystem-klient.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/vardsystem-klient"
      },
      "name" : "Vårdsystem som FHIR-klient (krav)",
      "description" : "Det ett anslutande vårdsystem minst ska klara som FHIR R5-klient mot Formulärtjänsten.",
      "isExample" : false
    }],
    "page" : {
      "sourceUrl" : "toc.html",
      "name" : "toc.html",
      "title" : "Table of Contents",
      "generation" : "html",
      "page" : [{
        "sourceUrl" : "index.html",
        "name" : "index.html",
        "title" : "Hem",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "introduction.html",
        "name" : "introduction.html",
        "title" : "Inledning",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "information-basis.html",
        "name" : "information-basis.html",
        "title" : "Informationsunderlag",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "use-cases.html",
        "name" : "use-cases.html",
        "title" : "Användningsfall",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "roles-and-responsibilities.html",
        "name" : "roles-and-responsibilities.html",
        "title" : "Roller och ansvar",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "mappings.html",
        "name" : "mappings.html",
        "title" : "Mappning till profiler",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "mapping-forminteraction.html",
        "name" : "mapping-forminteraction.html",
        "title" : "Mappning mot forminteraction 2.1",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "rest-interactions.html",
        "name" : "rest-interactions.html",
        "title" : "REST-interaktioner och sökparametrar",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "expected-responses.html",
        "name" : "expected-responses.html",
        "title" : "Förväntade svar",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "error-handling.html",
        "name" : "error-handling.html",
        "title" : "Felhantering",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "capabilitystatement.html",
        "name" : "capabilitystatement.html",
        "title" : "CapabilityStatement",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "security.html",
        "name" : "security.html",
        "title" : "Säkerhet och behörighet",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "testing.html",
        "name" : "testing.html",
        "title" : "Testning och validering",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "about.html",
        "name" : "about.html",
        "title" : "Om",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "downloads.html",
        "name" : "downloads.html",
        "title" : "Nedladdningar",
        "generation" : "markdown"
      },
      {
        "sourceUrl" : "version-history.html",
        "name" : "version-history.html",
        "title" : "Versionshistorik",
        "generation" : "markdown"
      }]
    },
    "parameter" : [{
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "copyrightyear"
      },
      "value" : "2026+"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "releaselabel"
      },
      "value" : "ci-build"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "show-inherited-invariants"
      },
      "value" : "false"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "usage-stats-opt-out"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "i18n-default-lang"
      },
      "value" : "sv"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "apply-jurisdiction"
      },
      "value" : "false"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "apply-publisher"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "apply-version"
      },
      "value" : "false"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "default-version"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "apply-contact"
      },
      "value" : "false"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "display-warnings"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "autoload-resources"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "input/capabilities"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "input/examples"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "input/extensions"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "input/models"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "input/operations"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "input/profiles"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "input/resources"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "input/vocabulary"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "input/maps"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "input/testing"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "input/history"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-resource"
      },
      "value" : "fsh-generated/resources"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-pages"
      },
      "value" : "template/config"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-pages"
      },
      "value" : "input/assets"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-pages"
      },
      "value" : "input/images"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "path-liquid-template"
      },
      "value" : "template/liquid"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "path-liquid-template"
      },
      "value" : "input/liquid"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "path-qa"
      },
      "value" : "temp/qa"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "path-temp"
      },
      "value" : "temp/pages"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "path-output"
      },
      "value" : "output"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/guide-parameter-code",
        "code" : "path-tx-cache"
      },
      "value" : "input-cache/txcache"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "path-suppressed-warnings"
      },
      "value" : "input/ignoreWarnings.txt"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "path-history"
      },
      "value" : "https://fhir.inera.se/ig/formular-r5/history.html"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "template-html"
      },
      "value" : "template-page.html"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "template-md"
      },
      "value" : "template-page-md.html"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "apply-context"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "apply-copyright"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "apply-license"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "apply-wg"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "active-tables"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "fmm-definition"
      },
      "value" : "http://hl7.org/fhir/versions.html#maturity"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "propagate-status"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "excludelogbinaryformat"
      },
      "value" : "true"
    },
    {
      "code" : {
        "system" : "http://hl7.org/fhir/tools/CodeSystem/ig-parameters",
        "code" : "tabbed-snapshots"
      },
      "value" : "true"
    }]
  }
}

```
