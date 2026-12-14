CodeSystem: FormularKategoriCS
Id: formular-kategori
Title: "Formulärkategori"
Description: "Exempel på kategorier för formulärmallar, hämtade ur dagens mallbestånd. Kodverket är inte nationellt fastställt. Tjänstekontraktet anger kategori som fri text (category), och det finns i dag inget fastställt kodverk för formulärkategori. Kodverket är därför bundet med styrkan example: vårdgivare får använda egna kategorier."
* ^caseSensitive = true
* ^experimental = true
* ^content = #complete
* #halsodeklaration "Hälsodeklaration" "Hälsodeklaration inför besök eller behandling."
* #symtomskattning "Symtomskattning" "Skattningsformulär för symtom, till exempel EQ-5D eller AUDIT-C."
* #screening "Screening" "Formulär inom ett screeningprogram."
* #anamnes "Anamnes" "Uppgifter om sjukhistoria inför en vårdkontakt."
* #uppfoljning "Uppföljning" "Uppföljning efter besök, behandling eller åtgärd."
* #ansokan "Ansökan" "Ansökan eller begäran till vården."
* #ovrigt "Övrigt" "Formulär som inte passar i någon annan kategori."

ValueSet: FormularKategoriVS
Id: formular-kategori
Title: "Värdemängd för formulärkategori"
Description: "Exempel på formulärkategorier. Bindningen i profilen formular-questionnaire har styrkan example."
* ^experimental = true
* include codes from system FormularKategoriCS

CodeSystem: FormularKontexttypCS
Id: formular-kontexttyp
Title: "Typ av användningskontext för formulärmallar"
Description: "Typer av användningskontext som formulärmallar behöver men som saknas i HL7:s kodverk usage-context-type. Används i Questionnaire.useContext.code."
* ^caseSensitive = true
* ^experimental = false
* ^content = #complete
* #vardgivare "Vårdgivare" "Vårdgivare som formulärmallen delas med. Värdet är en referens till vårdgivaren."

ValueSet: FormularDelningsomradeVS
Id: formular-delningsomrade
Title: "Delningsområde för formulärmallar"
Description: "Områden som en formulärmall kan delas inom: hela Sverige (SE enligt ISO 3166) eller ett län (enligt ISO 3166-2). Motsvarar templatePropagate i tjänstekontraktet, som anger länen med koder enligt ISO 3166-2:SE."
* ^experimental = false
* $iso3166#SE
* $iso3166-2#SE-AB "Stockholms län"
* $iso3166-2#SE-AC "Västerbottens län"
* $iso3166-2#SE-BD "Norrbottens län"
* $iso3166-2#SE-C "Uppsala län"
* $iso3166-2#SE-D "Södermanlands län"
* $iso3166-2#SE-E "Östergötlands län"
* $iso3166-2#SE-F "Jönköpings län"
* $iso3166-2#SE-G "Kronobergs län"
* $iso3166-2#SE-H "Kalmar län"
* $iso3166-2#SE-I "Gotlands län"
* $iso3166-2#SE-K "Blekinge län"
* $iso3166-2#SE-M "Skåne län"
* $iso3166-2#SE-N "Hallands län"
* $iso3166-2#SE-O "Västra Götalands län"
* $iso3166-2#SE-S "Värmlands län"
* $iso3166-2#SE-T "Örebro län"
* $iso3166-2#SE-U "Västmanlands län"
* $iso3166-2#SE-W "Dalarnas län"
* $iso3166-2#SE-X "Gävleborgs län"
* $iso3166-2#SE-Y "Västernorrlands län"
* $iso3166-2#SE-Z "Jämtlands län"
