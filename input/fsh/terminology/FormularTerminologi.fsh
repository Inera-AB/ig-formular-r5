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

CodeSystem: FormularMalltypCS
Id: formular-malltyp
Title: "Formulärmallens förvaltningsnivå"
Description: "Anger på vilken nivå en formulärmall förvaltas och därmed vilka som kan återanvända den: nationellt, regionalt eller lokalt. Syftet är att underlätta delning av mallar mellan vårdgivare. Kodverket är inte nationellt fastställt och binds inte av någon profil i den här versionen."
* ^caseSensitive = true
* ^experimental = true
* ^content = #complete
* #nationell "Nationell mall" "Mallen förvaltas nationellt och kan användas av alla vårdgivare."
* #regional "Regional mall" "Mallen förvaltas av en region och kan användas av vårdgivare inom regionen."
* #lokal "Lokal mall" "Mallen förvaltas av en enskild vårdgivare eller vårdenhet och används där."

ValueSet: FormularMalltypVS
Id: formular-malltyp
Title: "Värdemängd för formulärmallens förvaltningsnivå"
Description: "Alla koder i kodsystemet Formulärmallens förvaltningsnivå."
* ^experimental = true
* include codes from system FormularMalltypCS
