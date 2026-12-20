defmodule Kalyna.Translations do
  @moduledoc "Swedish and English copy indexed by stable translation keys."

  @sv %{
    theme_label: "Tema",
    light_label: "Ljust",
    dark_label: "Mörkt",
    logo_alt: "Kalyna Solutions AB logga",
    tagline:
      "Jag är Daniel Jonsson, systemutvecklare och konsult genom Kalyna Solutions AB i Stockholm. Jag hjälper företag med fullstack-utveckling, DevOps och teknisk teamledning, på plats i Stockholmsområdet eller på distans.",
    contact_heading: "Kontakta mig",
    vcard_download: "Ladda ner kontaktkort (vCard)",
    leadership_heading: "Vem håller ihop det tekniska?",
    leadership_problem:
      "I ett litet produktteam är det ofta samma personer som ska bygga nästa version, stötta kollegorna och fatta beslut om hur systemet ska utvecklas. När nästa leverans tar all tid blir de större teknikfrågorna lätt liggande. Under tiden behöver teamet bygga vidare på beslut som ännu inte är fattade.",
    leadership_offer:
      "Jag går in i teamet och tar ansvar för att reda ut de frågorna och få besluten på plats. Tillsammans med er avgör jag vad som behöver lösas nu, vad som kan vänta och hur vi delar upp arbetet. Sedan är jag med och bygger. Beroende på var teamet behöver mig kan jag jobba med allt från arkitektur och utveckling till tester och driftsättning.",
    leadership_contact: "Prata med mig om ert team",
    leadership_example_heading: "Exempel från Consilium",
    leadership_example:
      "Jag tog fram arkitekturen för ett konfigurationsverktyg, höll i kunddialogen och byggde stora delar av verktyget tillsammans med teamet. Jag var med från förstudien till överlämningen.",
    leadership_example_link: "Läs om uppdraget hos Consilium",
    about_heading: "Om Daniel Jonsson",
    about_background:
      "Jag är en systemutvecklare med %{years}+ års erfarenhet av mjukvaruutveckling professionellt inom flera programmeringsspråk. Framförallt har jag arbetat med C#/.NET, men har även gedigen erfarenhet av JavaScript, C++, Python, Swift, HTML och CSS. Jag började programmera som nioåring och har en civilingenjörsexamen i informationsteknik från Chalmers tekniska högskola. Plattformarna som jag har arbetat professionellt med är Windows, Linux, webben, iOS och inbyggda system.",
    about_approach:
      "Jag har ett analytiskt sinne, är duktig på att lösa komplexa uppgifter och är snabbt produktiv i nya system. Jag är en människokännare, en bra lagspelare och duktig på att lyssna på mina kunder och kollegor.",
    projects_heading: "Ett av mina projekt",
    daily_diff_tagline: "Din dagliga dos tekniknyheter. För dig som bygger.",
    daily_diff_description:
      "Hacker News, Lobsters och Programming.dev i en samlad nyhetsöversikt. Byggt för att göra det enkelt att hänga med i de mest uppröstade och diskuterade nyheterna.",
    daily_diff_read_label: "Läs senaste nyheterna",
    daily_diff_visit_label: "Besök Daily Diff",
    daily_diff_image_alt:
      "Daily Diff – en synthwave-solnedgång över ett lysande cyanblått rutnät.",
    expertise_heading: "Teknologier & expertis",
    roles_heading: "Roller",
    team_leader_role: "Teamledare",
    lead_developer_role: "Lead-utvecklare",
    developer_role: "Systemutvecklare",
    areas_heading: "Områden",
    platforms_heading: "Plattformar",
    web_platform: "Webb",
    architecture_heading: "Arkitektur som teamet kan bygga vidare på",
    architecture_approach:
      "När jag tar fram en arkitektur utgår jag från vad systemet behöver klara och hur teamet kommer att arbeta med det. Vilka delar behöver teamet kunna ändra var för sig? Vad behöver vi faktiskt bygga nu? Min erfarenhet av fullstackutveckling och DevOps hjälper mig att göra de avvägningarna och sedan vara med och bygga lösningen.",
    architecture_agents_heading: "AI-agenter i utvecklingen",
    architecture_agents:
      "I det arbetet använder jag också AI-agenter för avgränsade uppgifter, till exempel att kartlägga beroenden, ta fram en prototyp eller skriva tester. Jag bedömer resultatet utifrån hur det passar in i systemet och vad kollegorna behöver kunna förstå och ändra senare.",
    testimonial_heading: "Vad en tidigare kollega säger",
    testimonial_quote:
      "”Daniel var utvecklare i många projekt (konsult), varav vissa med mig. Han tog stort eget ansvar för planering, ledning och utförande, samt direktkontakt med kund. Han var allmänt (även av ledningen) ansedd som en schweizisk armékniv som kunde skickas in i vilket mjukvaruprojekt som helst och glänsa.”",
    testimonial_attribution: "— Citat från tidigare kollega.",
    personal_heading: "Utanför jobbet",
    personal_background:
      "Jag är gift och pappa till två döttrar. Varje år reser vi till Ukraina för att besöka min frus familj. Som DanOpcode skriver jag och gör videor om mjukvaruutveckling, Linux, öppen källkod och hur man driver egna tjänster.",
    interests_heading: "Personliga intressen",
    finance_interest: "Sparande och finans",
    self_hosting_interest: "Self-hosting, Linux och öppen källkod",
    elixir_interest: "Funktionell programmering (Elixir) och AI-driven utveckling",
    health_interest: "Löpning, träning och hälsa",
    kvadrat_logo_alt: "Kvadrat logga",
    network_heading: "Del av Kvadrat",
    network_description:
      "Medlem i Kvadrat – Sveriges största nätverk av egenföretagare som hjälper företag och organisationer till förändring, med spetskonsulter inom systemutveckling, digitalisering, informationshantering, ledning, organisations- och verksamhetsutveckling.",
    kvadrat_profile_label: "Se min profil hos Kvadrat",
    contact_description:
      "Har du några behov, tankar eller idéer? Du får gärna kontakta mig oavsett anledning.",
    email_heading: "E-post",
    phone_heading: "Telefon",
    gpg_heading: "Publik OpenPGP-nyckel",
    gpg_fingerprint_label: "Fingeravtryck",
    gpg_help_label: "Hjälp med OpenPGP",
    mastodon_description: "Korta inlägg om utveckling och teknik.",
    mastodon_label: "Följ mig på Mastodon",
    github_description: "Kod, öppen källkod och projekt på GitHub.",
    github_label: "Se min GitHub-profil",
    x_description: "Korta inlägg och uppdateringar på X.",
    x_label: "Följ mig på X",
    linkedin_label: "Se min LinkedIn-profil",
    community_heading: "Följ mig",
    blog_heading: "Blogg",
    blog_description: "Personliga tankar om livet och teknik i textformat.",
    blog_label: "Läs artiklar",
    youtube_description: "Personliga tankar om livet och teknik i videoformat.",
    youtube_label: "Titta på videos",
    kalyna_heading: "Om Kalyna",
    kalyna_intro:
      "“Kalyna“ är det ukrainska ordet “Калина“ skrivet med latinska bokstäver. Калина är en växt som på svenska översätts till",
    plant_link_title: "Wikipedia-artikel om skogsolvon.",
    plant_link_label: "skogsolvon",
    kalyna_symbolism:
      ". Det är en anrik symbol för Ukraina med lång tradition, och dess bär symboliserar hemlandet. Skogsolvon dyker i Ukraina upp i sånger, konst, broderi och poesi. En numera välkänd sång är “",
    song_link_title: "Wikipedia-artikel om sången 'Ett rött olvon vid ängen'.",
    song_link_label: "Ett rött olvon vid ängen",
    song_history: "“ som skrevs 1914; “Ой у лузі червона калина“ är dess originaltitel och",
    song_video_title: "En grupp personer som sjunger sången 'Ой у лузі червона калина'.",
    song_video_label: "sjungs fortfarande",
    company_heading: "Bolagsinformation",
    legal_name_label: "Juridiskt namn:",
    registration_label: "Organisationsnummer:",
    vat_label: "VAT-nummer:",
    location_label: "Plats:",
    company_location: "Stockholm, Sverige",
    registered_office_label: "Säte:",
    registered_office: "Lidingö kommun, Stockholms län, Sverige",
    tax_label: "Skattestatus:",
    company_tax_status: "Godkänd för F-skatt",
    availability_heading: "Så jobbar jag",
    availability_description: "Jag tar uppdrag på plats i Stockholmsområdet och på distans.",
    faq_heading: "Vanliga frågor",
    faq_availability_question: "Tar du uppdrag?",
    faq_availability_answer: "Jag tar uppdrag på plats i Stockholmsområdet och på distans.",
    faq_remote_question: "Kan du arbeta på distans?",
    faq_remote_answer: "Ja, jag tar uppdrag på distans, liksom på plats i Stockholmsområdet.",
    faq_engagement_question: "Hur kan jag anlita dig?",
    faq_engagement_answer:
      "Du kan anlita mig som konsult genom Kalyna Solutions AB. Beroende på vad teamet behöver kan jag bidra som teamledare, lead-utvecklare eller systemutvecklare.",
    faq_technology_question: "Vilka tekniker och områden arbetar du med?",
    faq_technology_answer:
      "Jag brinner för Linux och trivs i hela kedjan från arkitektur och utveckling till DevOps med pipelines, CI/CD, containrar och driftsättning. Jag har arbetat professionellt med Windows, Linux, webben, iOS och inbyggda system. Jag rör mig gärna mellan objektorienterad och funktionell programmering och använder agentisk utveckling med AI-agenter där det gör nytta. Med min erfarenhet kan jag fatta välgrundade arkitektur- och teknikbeslut och sedan vara med och bygga lösningen.",
    faq_team_question: "Hur hjälper du ett team med tekniska frågor?",
    faq_team_answer:
      "Jag går in i teamet och tar ansvar för att reda ut frågorna och få besluten på plats. Tillsammans avgör vi vad som behöver lösas nu, vad som kan vänta och hur vi delar upp arbetet. Sedan är jag med och bygger.",
    faq_start_question: "Hur kommer vi igång?",
    faq_start_answer:
      "Kontakta mig via e-post daniel@kalyna.se eller telefon +46 70 732 98 68. Därefter avgör vi tillsammans vad som behöver lösas nu, vad som kan vänta och hur vi delar upp arbetet.",
    kalyna_image_alt: "Skogsolvon i blom",
    devops_consultant: "DevOps • Konsultuppdrag",
    carmenta_logo_alt: "Carmenta logga",
    carmenta_description:
      "Carmenta utvecklar geospatial mjukvara för försvarsindustrin som visualiserar och analyserar geografisk information i realtid.",
    carmenta_assignment:
      "Jag arbetar med DevOps på Windows och Linux, där jag arbetar med pipelines, kontinuerlig integration (CI) och containrar med Docker och Podman. Jag arbetar också med fullstackutveckling i C# och .NET med tyngdpunkt på backend.",
    carmenta_benefit:
      "Mina arbetsuppgifter omfattar driftsättning på plats hos kunder, integrationstester och utveckling av webbaserad administration och installationsprogram. Jag arbetar även med containerhantering, installation och loggning.",
    technology_scrum: "agila metoder (Scrum)",
    lead_developer_consultant: "Lead-utvecklare • Konsultuppdrag",
    reit_logo_alt: "Re:it logga",
    reit_description:
      "Re:it hjälper organisationer att digitalisera sin verksamhet med anpassade e-tjänster, systemintegrationer och automatiserade arbetsflöden.",
    reit_assignment:
      "Senior utvecklare i ett tvärfunktionellt team med 6 st kollegor, varav 2 st är programmerare. Tillsammans utvecklar vi ett webbaserat ärendehanteringssystem där både externa användare och handläggare kan logga in.",
    reit_benefit:
      "Jag bidrar till projektet genom att arbeta nära koden, vara med i de beslut som tas gällande implementationen, och stötta mina programmerarkollegor. Jag deltar även tillsammans med teamets arkitekt i möten med andra parter gällande integration med de andra parternas system.",
    technology_agentic_development: "agentisk utveckling",
    imy_name: "Integritetsskyddsmyndigheten",
    imy_url: "https://www.imy.se/",
    imy_logo_alt: "IMY logga",
    imy_description:
      "Integritetsskyddsmyndigheten (IMY) är en statlig myndighet som utövar tillsyn och ger vägledning i frågor om dataskydd och personlig integritet.",
    imy_assignment:
      "Utvecklare hos Integritetsskyddsmyndigheten (IMY), där jag arbetade med DevOps-pipelines, applikationsinfrastruktur och releasehantering. I ett tvärfunktionellt team byggde vi diverse applikationer tillsammans.",
    imy_benefit:
      "Jag drev förbättringar i utvecklingsprocesserna genom att optimera Azure DevOps-arbetsflöden och bidra med viktiga tekniska beslut. Min roll innefattade även programmering i C# och .NET, deltagande i kodgranskningar och dialog med folk ur verksamheten.",
    technology_rest_apis: "REST API:er",
    developer_consultant: "Systemutvecklare • Konsultuppdrag",
    altero_logo_alt: "Altero Consulting logga",
    altero_description:
      "Altero Consulting erbjuder rådgivning inom organisationsutveckling, leder projekt inom administration och hjälper företag att lägga ut ekonomifunktioner.",
    altero_assignment: "Utveckla en lösning som sammanställer data till ett datalager.",
    altero_benefit:
      "Jag arbetade tillsammans med en projektledare i ett projekt där vi tog fram en lösning som automatiskt sammanställer data från databastabeller och Excel-filer till ett datalager. Detta resulterade i att kunden bland annat kan dra större affärsnytta från sin data. Jag jobbade självständigt med mycket kontakt med slutanvändarna för att ta emot feedback och iterativt implementera förbättringar.",
    technology_kanban: "agila metoder (Kanban)",
    developer_cofounder: "Systemutvecklare • Medgrundare",
    idagree_logo_alt: "IdAgree logga",
    idagree_description:
      "IdAgree utvecklar en tjänst för digitala kvitton vid köp av begagnade varor.",
    idagree_assignment:
      "Som medgrundare i ett startup-företag, utvecklade jag en prototyp av en tjänst för att skapa kvitton för secondhand-köp.",
    idagree_benefit:
      "Jag byggde en webbtjänst från grunden och satte upp både produktionsmiljön och kontinuerlig driftsättning dit. Jag arbetade tillsammans med företagets andra grundare, implementerade funktioner enligt deras önskemål och feedback, samt utvecklade en integration med en tredjepartstjänst för att signera PDF-filer.",
    carnegie_url: "https://www.carnegie.se/",
    developer_scrum_master: "Systemutvecklare, scrum-master • Anställd",
    carnegie_logo_alt: "Carnegie Investment Bank logga",
    carnegie_description:
      "Carnegie är en nordisk investmentbank som erbjuder rådgivning vid företagsförvärv och kapitalanskaffning samt tjänster inom aktiehandel och aktieanalys.",
    carnegie_assignment:
      "Vidareutveckling av integration mellan back office- och börshandelssystem, samt av system som används internt av mäklare för hantering av kunders värdepappersportföljer, i ett team med totalt 4-5 st utvecklare.",
    carnegie_benefit:
      "Daniel var både systemutvecklare och scrum master, och representerade teamet i Scrum of Scrums- och arkitekturmöten. Han hjälpte till med att leverera teamets system under ett back office-systembyte på ett lyckat sätt. Daniel vidareutvecklade därefter teamets applikationer och mikrotjänster. Förutom nya funktioner, migrerade han teamets kodbaser från .NET Core 3.1 till .NET 6, och införde körning av enhetstester och automatisk uppdatering av databaserna i CI/CD-pipeline:n. Han hjälpte ofta till med kodgranskning, skriva release notes och deploya nya versioner av mikrotjänsterna. Han löste också ofta akuta problem som användarna stötte på. Både Daniels teamledare och chef uppskattade hur han alltid tog för sig bland arbetsuppgifterna och gärna var inne i alla delar.",
    technology_microservices: "mikrotjänster",
    technology_safe: "agila metoder (SAFe)",
    consultant_employee: "Konsult • Anställd",
    aqc_logo_alt: "AQC Sweden AB logga",
    aqc_description: "Jag var anställd av AQC under en del av mitt uppdrag hos CELLINK.",
    team_leader_developer_consultant: "Teamledare, systemutvecklare • Konsultuppdrag",
    cellink_logo_alt: "Cellink logga",
    cellink_description:
      "CELLINK utvecklar 3D-bioprintrar och biobläck för forskning inom bland annat vävnadsteknik, läkemedelsutveckling och regenerativ medicin.",
    cellink_lead_assignment:
      "Teamledare för 6 st kollegor som arbetade med utveckling i WPF, AWS och Flutter. Daniels team utvecklade det grafiska gränssnittet till deras då kommande produkt CELLCYTE X, som är ett mikroskop som forskare kan schemalägga till att ta foton av cellprover.",
    cellink_lead_benefit:
      "I rollen arbetade Daniel tillsammans med produktägaren med att bryta ner förfrågningar på nya funktioner till tekniska krav. Han gjorde grövre tidsestimat, förberedde arbete genom att designa grafiska gränssnitt och undanröjde hinder för teamet. Han stöttade sina kollegor, planerade och delade ut arbetsuppgifter, samt testade och kodgranskade vad de gjort. Daniel ansvarade för nya releaser av mjukvaran. Han samarbetade med teamledaren för embedded-systemet och de designade tillsammans API:er för systemen. Daniel reproducerade och lokaliserade även buggar från testarna. Han gjorde också viss utveckling själv. Vidare så hade han kontakt med säljare och installatörer för att ge teknisk support och ta emot feedback.",
    cellink_dotnet_title: "Systemutvecklare .NET",
    cellink_dotnet_assignment:
      "Från grunden bygga en Windows-applikation, i ett team med 2-7 st utvecklare, för deras då kommande produkt CELLCYTE X, som är ett mikroskop som forskare kan schemalägga till att ta foton av cellprover.",
    cellink_dotnet_benefit:
      "Daniel byggde tillsammans med sina kollegor från grunden en Windows-baserad WPF-applikation. Som insatt i hur mikroskopets inbyggda system fungerade, så kunde han onboarda kollegor in i teamet och bidra till integrationen. I.o.m. att teamet varierade mycket i storlek så var Daniel en viktig person för projektet. Daniel tog även mycket ansvar för releaser av mjukvaran. Han arbetade också med att implementera automatiska tester i form av enhets- och GUI-tester.",
    cellink_embedded_title: "Systemutvecklare C++",
    cellink_embedded_assignment:
      "Vidareutveckla tillsammans med 2 st kollegor ett inbyggt (embedded) system i deras då kommande produkt CELLCYTE X, som är ett mikroskop som forskare kan schemalägga till att ta foton av cellprover.",
    cellink_embedded_benefit:
      "Daniel arbetade med det inbyggda systemet som körde Linux (ARM) och var byggt med Yocto. Han vidareutvecklade en C++17-applikation där den mesta av logiken fanns. Bland annat implementerade han persistering av experimentdata i en SQLite-databas med stöd för automatiska uppdateringar av databasschemat. Daniel arbetade även med funktionalitet som var implementerad i Python-skript. Samt arbetade han med kalibrering av hårdvaran och gjorde ändringar i dess 3D-skrivarmjukvara som var skriven i C och baserad på Marlin Firmware. I teamet arbetade de testdrivet med krav på hög nivå av kodtäckning av enhetstester.",
    avarn_url: "https://www.avarnsecurity.se/",
    security_guard: "Väktare • Behovsanställd",
    avarn_logo_alt: "AVARN Security logga",
    avarn_description: "Avarn Security erbjuder bevakning, larmtjänster och säkerhetsteknik.",
    avarn_assignment:
      "Behovsanställd som väktare. Planerarna på Avarn kunde ringa och erbjuda mig pass när de var i behov av personal, vilket innebar att mina uppgifter kunde skilja sig från ett pass till ett annat. Som exempel så har jag jobbat natt utanför ambulansinfarten till akuten på ett sjukhus, jobbat natt på ett utomhusbad och på en byggarbetsplats, jobbat kvällspass i shoppingcentrum, och vaktat utanför ett förvar under dagtid.",
    lab_gruppen_logo_alt: "Lab Gruppen logga",
    lab_gruppen_description:
      "Lab Gruppen utvecklar professionella effektförstärkare för turnéer och fasta ljudinstallationer.",
    lab_gruppen_assignment:
      "Daniel och 2 st kollegor hjälpte kunden med att porta en mjukvarulösning för ett inbyggt system utvecklad i C och assembler till att fungera på en annan hårdvaruplattform med en annan DSP (signalprocessor).",
    lab_gruppen_benefit:
      "Daniel utvecklade möjligheten att kunna föra över konfigurationsdata från Linux (ARM-processorkärna) till DSP:ns processorkärna, vilket gjorde det möjligt att styra saker som ljudvolym och equalizer-inställningar.",
    technology_real_time_operating_systems: "realtidsoperativsystem",
    mentice_logo_alt: "Mentice logga",
    mentice_description:
      "Mentice utvecklar simulatorer för bildstyrda, minimalinvasiva ingrepp och hjälper vårdpersonal att öva på procedurer i en realistisk miljö.",
    mentice_ios_title: "iOS-app",
    mentice_ios_assignment:
      "Utveckla en iPad-app för demonstration av kliniska instrument för endovaskulär kirurgi. Till en början var Daniel ensam iOS-utvecklare i projektet, och i 2 st uppföljningsprojekt var han lead-utvecklare för 2 st kollegor.",
    mentice_ios_benefit:
      "Daniel implementerade en simulering av en operation med 3D-modeller av kirurgiska instrument. Han integrerade även stöd för att använda ett fysiskt instrument till att genomföra utvalda moment under operationen, där instrumentet kommunicerade med iPaden via Bluetooth (BLE). Projektet mottogs väl av kunden och ledde till 2 st uppföljningsprojekt, i vilka Daniel var lead-utvecklare tillsammans med 2 st kollegor.",
    mentice_web_title: "Webb-app",
    mentice_web_assignment:
      "Daniel var lead-utvecklare i ett team tillsammans med 2 st utvecklare, där han planerade och tillsammans med dem implementerade en ny version av en webbapplikation där läkare kunde starta övningar i en kirurgisimulator och se resultat från tidigare övningstillfällen. I den nya versionen implementerade de stöd för mer avancerad metrikinsamling, jämförelse av resultaten mot benchmarks, flerspråksstöd, samt möjligheten att kunna konfigurera simulatorövningarna.",
    mentice_web_benefit:
      "Daniel deltog i hela kedjan, från krav till implementation. I början av projektet formulerade Daniel arbetspaket och tidsestimat, ritade GUI-mockups och gjorde ER-diagram över den nya databasmodellen. Kunden var nöjd med planen, och därefter utförde Daniel också en stor del av implementationen tillsammans med sina 2 st kollegor. Han jobbade med både backend och frontend, och hade regelbundet möten med kunden för att ta emot feedback. Kunden var i slutet av projektet väldigt nöjd med resultatet.",
    technical_lead_consultant: "Teamledare, lead-utvecklare, systemutvecklare • Konsultuppdrag",
    consilium_logo_alt: "Consilium Marine & Safety logga",
    consilium_description:
      "Consilium utvecklar system för brand- och gasdetektering inom sjöfart, energi och järnväg.",
    consilium_configuration_title: "Windows-baserat konfigurationsprogram",
    consilium_configuration_assignment:
      "Teamledare för 2 st kollegor i ett projekt där Daniel planerade och utförde en omskrivning av ett konfigurationsprogram som användes till att konfigurera övervakningssystem som upptäcker gasläckage ombord på fraktfartyg.",
    consilium_configuration_benefit:
      "Daniel deltog i hela kedjan, från krav till implementation. Daniel utförde en förstudie innefattande formuleringar av arbetspaket, tidsestimat och GUI-mockups. Daniel var därefter ansvarig för arkitekturen av mjukvaran, kommunikation med kunden och mycket av implementationen. Daniel fördelade ut arbetsuppgifter till sina kollegor, och testade och kodgranskade vad de utvecklat. Övervakningssystemet hade sin egen parser i C++ för att packa och läsa konfigurationsdata, som Daniel integrerade i C#/WPF-applikationen. Vidare så arbetade Daniel testdrivet med hjälp av automatiska tester i form av enhets- och GUI-tester. Slutligen stod Daniel även för överlämningen när Consilium tog över underhållet av applikationen.",
    consilium_fire_alarm_title: "Windows-baserat brandlarmshanteringssystem",
    consilium_fire_alarm_assignment:
      "Ensamt ansvarig för underhåll och vidareutveckling av en stor Windows-applikation hos Consilium som kördes på bryggan på fartyg. Applikationen visualiserade alla branddetektorer ombord på fartygets däck och deras statusar.",
    consilium_fire_alarm_benefit:
      "Daniel implementerade ny funktionalitet, förbättrade användargränssnittet och prestandan, löste buggar och bidrog med teknisk support. Applikationens gränssnitt var byggd med C# och WPF, medan lagret som kommunicerade med brandsystemen var byggd med C++. Daniel vidareutvecklade också en simulator som användes till att spela upp och simulera trafik från ett brandsystem, vilket var användbart vid testning och demonstration av applikationen. Kunden uppskattade stort Daniels hjälp vid behov även på kvällar och helger. Applikationen hade en gammal föregångare (byggd i C++ med MFC och Visual C++ 6) som fortfarande användes på en del fartyg som Daniel också hjälpte till att buggfixa vid behov.",
    consilium_plm_title: "Webbaserat produktlivscykelsystem",
    consilium_plm_assignment:
      "Ensamt ansvarig för underhåll och vidareutveckling av Consiliums instans av Aras Innovator, som är ett PLM-system som används till deras produkter inom brand- och gassäkerhet. I PLM-systemet fanns produkternas komponenter, dokument, ändringshistorik och mjukvara dokumenterat.",
    consilium_plm_benefit:
      "Arbetet var på både frontend- och backend-nivå, och Daniel utvecklade nya funktioner relaterade till presentation av data, export av data och behörighetsnivåer. Daniel utförde också uppdateringar av Aras Innovator till nya versioner.",
    bit_addict_logo_alt: "Bit Addict logga",
    bit_addict_description: "Bit Addict är ett konsultbolag inom mjukvaruutveckling.",
    bit_addict_assignment:
      "Jag arbetade som utvecklare, lead-utvecklare eller teknisk lead i kundprojekt inom brand- och gassäkerhet, medicinsk simulering, professionellt ljud och bioteknik. Beroende på uppdrag arbetade jag självständigt eller i team, ibland med omkring fem projekt parallellt. Jag arbetade i Göteborg från 2016 till och med 2019 och på distans från Stockholm under 2020. Under min tid på Bit Addict växte företaget från sex till 25 personer.",
    bit_addict_benefit:
      "Jag genomförde förstudier och tog fram tidsestimat för nya projekt. Jag utformade arkitekturen och byggde applikationer från grunden, utvecklade nya funktioner i befintliga produkter och ansvarade på egen hand för underhållet av större äldre applikationer. Jag ansvarade för den direkta kundkontakten i de projekt där jag arbetade. Jag planerade arbetet för juniora kollegor, fördelade uppgifter och granskade deras arbete. Jag höll också i de tekniska frågorna vid vissa anställningsintervjuer och hjälpte nya kollegor att komma igång med sina utvecklingsmiljöer.",
    technology_embedded_systems: "inbyggda system",
    technology_web_development: "webbutveckling",
    developer_employee: "Systemutvecklare • Anställd",
    ericsson_logo_alt: "Ericsson logga",
    ericsson_description:
      "Ericsson utvecklar hårdvara, mjukvara och tjänster för mobilnät och hjälper telekomoperatörer världen över att bygga och driva sina nät.",
    ericsson_assignment:
      "Ensamt ansvarig för att porta en avancerad Excel-arbetsbok med cirka 30 länkade arbetsblad till Python. Arbetsboken uppskattade belastningen på företagets servrar givet en mobiloperatörs trafiklast, vilket användes för att skapa underlag till offerter till dem.",
    ericsson_benefit:
      "Daniel jobbade självständigt med portningsarbetet. Samtidigt implementerade han mer avancerad modellering som inte var möjlig att implementera i Excel. Han byggde även ett grafiskt webbaserat gränssnitt.",
    site_description: "Egenkonsult i Stockholm som erbjuder fullstack-utveckling.",
    skip_to_content: "Hoppa till innehållet",
    social_image_alt:
      "Kalyna Solutions AB: fullstack-utveckling i Stockholm, med kalynabär och kretsbanor över stadens silhuett.",
    experience_heading: "Professionell erfarenhet",
    experience_intro: "Företag jag arbetat med.",
    experience_present: "pågående",
    experience_show_more: "Visa mer",
    experience_show_less: "Visa mindre",
    experience_assignment: "Uppdrag",
    experience_contribution: "Nytta",
    experience_technologies: "Tekniker"
  }

  @en %{
    theme_label: "Theme",
    light_label: "Light",
    dark_label: "Dark",
    logo_alt: "Kalyna Solutions AB logo",
    tagline:
      "I am Daniel Jonsson, a software developer and consultant through Kalyna Solutions AB in Stockholm. I help companies with full-stack development, DevOps and technical team leadership, on site in the Stockholm area or remotely.",
    contact_heading: "Contact me",
    vcard_download: "Download contact card (vCard)",
    leadership_heading: "Who keeps the technical work on track?",
    leadership_problem:
      "In a small product team, the same people often build the next release, support their teammates and decide how the system should evolve. When the next release takes up all their time, bigger technical questions can get put off. Meanwhile, the team has to keep building before those decisions are settled.",
    leadership_offer:
      "I join your team and take responsibility for working through those questions and making sure decisions are made. Together we work out what to tackle now, what can wait and how to break up the work. Then I help build it. I can work wherever the team needs me, from architecture and development to testing and deployment.",
    leadership_contact: "Talk to me about your team",
    leadership_example_heading: "Example from Consilium",
    leadership_example:
      "I designed the architecture for a configuration tool, led discussions with the client and built much of the tool with the team. I was involved from the initial study through to handover.",
    leadership_example_link: "Read about the Consilium assignment",
    about_heading: "About Daniel Jonsson",
    about_background:
      "I am a software developer with %{years}+ years of professional experience across several programming languages. I have primarily worked with C#/.NET, with extensive experience in JavaScript, C++, Python, Swift, HTML and CSS. I started programming at the age of nine and hold a master's degree in information technology from Chalmers University of Technology. My professional experience spans Windows, Linux, the web, iOS and embedded systems.",
    about_approach:
      "I have an analytical mind, enjoy solving complex problems and quickly become productive in new systems. I understand people, work well in a team and listen carefully to my customers and colleagues.",
    projects_heading: "One of my projects",
    daily_diff_tagline: "Your daily patch of tech news for people who build.",
    daily_diff_description:
      "Hacker News, Lobsters and Programming.dev in one daily digest. Built to make it easy to keep up with the most upvoted and discussed news.",
    daily_diff_read_label: "Read the latest news",
    daily_diff_visit_label: "Visit Daily Diff",
    daily_diff_image_alt: "Daily Diff — a synthwave sunset above a glowing cyan grid.",
    expertise_heading: "Technologies & expertise",
    roles_heading: "Roles",
    team_leader_role: "Team leader",
    lead_developer_role: "Lead developer",
    developer_role: "Software developer",
    areas_heading: "Areas",
    platforms_heading: "Platforms",
    web_platform: "Web",
    architecture_heading: "Architecture your team can build on",
    architecture_approach:
      "When I design an architecture, I start with what the system needs to do and how the team will work with it. Which parts does the team need to be able to change independently? What do we actually need to build now? My experience in full-stack development and DevOps helps me make those trade-offs and then help build the solution.",
    architecture_agents_heading: "AI agents in development",
    architecture_agents:
      "I also use AI agents for clearly scoped tasks, such as mapping dependencies, building a prototype or writing tests. I review the results based on how they fit into the system and what colleagues will need to understand and change later.",
    testimonial_heading: "What a former colleague says",
    testimonial_quote:
      "“Daniel was a developer on many consulting projects, some of them with me. He took considerable responsibility for planning, leadership and delivery, as well as direct customer contact. He was widely regarded, including by management, as a Swiss Army knife who could be sent into any software project and shine.”",
    testimonial_attribution: "— Quote from a former colleague (translated from Swedish).",
    personal_heading: "Outside work",
    personal_background:
      "I’m married and a dad to two daughters. Every year we travel to Ukraine to visit my wife’s family. As DanOpcode, I write and make videos about software development, Linux, open source and self-hosting.",
    interests_heading: "Personal interests",
    finance_interest: "Saving and finance",
    self_hosting_interest: "Self-hosting, Linux and open source",
    elixir_interest: "Functional programming (Elixir) and AI-driven development",
    health_interest: "Running, exercise and health",
    kvadrat_logo_alt: "Kvadrat logo",
    network_heading: "Part of Kvadrat",
    network_description:
      "Member of Kvadrat, Sweden's largest network of independent consultants helping companies and organisations change, with specialists in software development, digitalisation, information management, leadership and organisational and business development.",
    kvadrat_profile_label: "View my Kvadrat profile",
    contact_description:
      "Do you have a need, a thought or an idea? You are welcome to contact me for any reason.",
    email_heading: "Email",
    phone_heading: "Phone",
    gpg_heading: "OpenPGP public key",
    gpg_fingerprint_label: "Fingerprint",
    gpg_help_label: "OpenPGP help",
    mastodon_description: "Short posts about software development and technology.",
    mastodon_label: "Follow me on Mastodon",
    github_description: "Code, open source and projects on GitHub.",
    github_label: "View my GitHub profile",
    x_description: "Short posts and updates on X.",
    x_label: "Follow me on X",
    linkedin_label: "View my LinkedIn profile",
    community_heading: "Follow me",
    blog_heading: "Blog",
    blog_description: "Personal thoughts on life and technology in writing.",
    blog_label: "Read articles",
    youtube_description: "Personal thoughts on life and technology in video form.",
    youtube_label: "Watch videos",
    kalyna_heading: "About Kalyna",
    kalyna_intro:
      "“Kalyna” is the Ukrainian word “Калина” written in Latin letters. It is a plant known in English as",
    plant_link_title: "Wikipedia article about the guelder rose.",
    plant_link_label: "guelder rose",
    kalyna_symbolism:
      ". It is a traditional Ukrainian symbol whose berries represent the homeland. In Ukraine, the guelder rose appears in songs, art, embroidery and poetry. One now well-known song is “",
    song_link_title: "Wikipedia article about the song Oh, the Red Viburnum in the Meadow.",
    song_link_label: "Oh, the Red Viburnum in the Meadow",
    song_history:
      "”, written in 1914. Its original title is “Ой у лузі червона калина”, and it is",
    song_video_title: "A group singing Oh, the Red Viburnum in the Meadow.",
    song_video_label: "still sung today",
    company_heading: "Company information",
    legal_name_label: "Legal name:",
    registration_label: "Company registration number:",
    vat_label: "VAT number:",
    location_label: "Location:",
    company_location: "Stockholm, Sweden",
    registered_office_label: "Registered office:",
    registered_office: "Lidingö Municipality, Stockholm County, Sweden",
    tax_label: "Tax status:",
    company_tax_status: "Approved for Swedish F-tax",
    availability_heading: "How I work",
    availability_description: "I take on projects on site in the Stockholm area and remotely.",
    faq_heading: "Frequently asked questions",
    faq_availability_question: "Do you take on projects?",
    faq_availability_answer: "I take on projects on site in the Stockholm area and remotely.",
    faq_remote_question: "Can you work remotely?",
    faq_remote_answer:
      "Yes, I take on projects remotely as well as on site in the Stockholm area.",
    faq_engagement_question: "How can I engage you?",
    faq_engagement_answer:
      "You can engage me as a consultant through Kalyna Solutions AB. Depending on what your team needs, I can contribute as a team leader, lead developer or software developer.",
    faq_technology_question: "What technologies and areas do you work with?",
    faq_technology_answer:
      "I have a real passion for Linux and enjoy the whole chain from architecture and development to DevOps with pipelines, CI/CD, containers and deployment. I have worked professionally with Windows, Linux, the web, iOS and embedded systems. I like moving between object-oriented and functional programming, and I use agentic development with AI agents where it adds value. With my experience, I can make well-founded architecture and technology decisions and then help build the solution.",
    faq_team_question: "How do you help a team with technical questions?",
    faq_team_answer:
      "I join the team and take responsibility for working through the questions and making sure decisions are made. Together we work out what to tackle now, what can wait and how to break up the work. Then I help build it.",
    faq_start_question: "How do we get started?",
    faq_start_answer:
      "Contact me by email at daniel@kalyna.se or by phone on +46 70 732 98 68. After that, we work out together what needs to be tackled now, what can wait and how to break up the work.",
    kalyna_image_alt: "Viburnum in bloom",
    devops_consultant: "DevOps • Consulting assignment",
    carmenta_logo_alt: "Carmenta logo",
    carmenta_description:
      "Carmenta develops geospatial software for the defense industry that visualizes and analyzes geographic information in real time.",
    carmenta_assignment:
      "I work on DevOps across Windows and Linux, working with pipelines, continuous integration (CI), and containers using Docker and Podman. I also work on full-stack development in C# and .NET with a focus on the backend.",
    carmenta_benefit:
      "My work includes on-site deployment at customer locations, integration testing, and development of web administration tools and installers. I also work on container management, installation, and logging.",
    technology_scrum: "agile methods (Scrum)",
    lead_developer_consultant: "Lead developer • Consulting assignment",
    reit_logo_alt: "Re:it logo",
    reit_description:
      "Re:it helps organizations digitize their operations with tailored online services, system integrations, and workflow automation.",
    reit_assignment:
      "Senior developer in a cross-functional team of six colleagues, including two programmers. Together we develop a web-based case management system for external users and case officers.",
    reit_benefit:
      "I contribute through hands-on development, implementation decisions and support for fellow programmers. Together with the team's architect, I also meet with external parties to discuss system integrations.",
    technology_agentic_development: "agentic development",
    imy_name: "Swedish Authority for Privacy Protection",
    imy_url: "https://www.imy.se/en/",
    imy_logo_alt: "IMY logo",
    imy_description:
      "The Swedish Authority for Privacy Protection (IMY) supervises compliance and provides guidance on data protection and personal privacy.",
    imy_assignment:
      "Developer at the Swedish Authority for Privacy Protection (IMY), working on DevOps pipelines, application infrastructure and release management. We built a variety of applications in a cross-functional team.",
    imy_benefit:
      "I improved development processes by optimising Azure DevOps workflows and contributing to technical decisions. My role also involved programming in C# and .NET, reviewing code and working with business stakeholders.",
    technology_rest_apis: "REST APIs",
    developer_consultant: "Software developer • Consulting assignment",
    altero_logo_alt: "Altero Consulting logo",
    altero_description:
      "Altero Consulting advises on organizational development, manages projects for administrative functions, and helps businesses outsource finance operations.",
    altero_assignment: "Develop a solution that consolidates data into a data warehouse.",
    altero_benefit:
      "Working with a project manager, I developed a solution that automatically consolidates database tables and Excel files into a data warehouse, helping the customer gain more business value from their data. I worked independently, staying in close contact with end users to gather feedback and deliver iterative improvements.",
    technology_kanban: "agile methods (Kanban)",
    developer_cofounder: "Software developer • Co-founder",
    idagree_logo_alt: "IdAgree logo",
    idagree_description:
      "IdAgree develops a service for creating digital receipts for second-hand purchases.",
    idagree_assignment:
      "As co-founder of a startup, I developed a prototype service for creating receipts for second-hand purchases.",
    idagree_benefit:
      "I built a web service from scratch and set up its production environment and continuous deployment. Working with the other founders, I implemented features based on their requests and feedback, and integrated a third-party service for signing PDF files.",
    carnegie_url: "https://www.dnbcarnegie.com/",
    developer_scrum_master: "Software developer, scrum master • Employee",
    carnegie_logo_alt: "Carnegie Investment Bank logo",
    carnegie_description:
      "Carnegie is a Nordic investment bank that advises on mergers, acquisitions, and capital raising and provides equity trading and research services.",
    carnegie_assignment:
      "Developed integrations between back-office and trading systems, as well as internal applications used by brokers to manage customers' securities portfolios, in a team of four to five developers.",
    carnegie_benefit:
      "Daniel worked as both software developer and scrum master, representing the team at Scrum of Scrums and architecture meetings. He helped successfully deliver the team's systems during a back-office system replacement, then continued developing their applications and microservices. Alongside new features, he migrated codebases from .NET Core 3.1 to .NET 6 and added unit tests and automatic database updates to the CI/CD pipeline. He regularly reviewed code, wrote release notes, deployed microservices and resolved urgent user issues. His team leader and manager valued his initiative and willingness to work across all parts of the systems.",
    technology_microservices: "microservices",
    technology_safe: "agile methods (SAFe)",
    consultant_employee: "Consultant • Full-time",
    aqc_logo_alt: "AQC Sweden AB logo",
    aqc_description: "AQC employed me for part of my assignment at CELLINK.",
    team_leader_developer_consultant: "Team leader, software developer • Consulting assignment",
    cellink_logo_alt: "Cellink logo",
    cellink_description:
      "CELLINK develops 3D bioprinters and bioinks for research in areas such as tissue engineering, drug discovery, and regenerative medicine.",
    cellink_lead_assignment:
      "Led six colleagues developing in WPF, AWS and Flutter. The team built the graphical interface for the upcoming CELLCYTE X microscope, which researchers can schedule to photograph cell samples.",
    cellink_lead_benefit:
      "Daniel worked with the product owner to turn feature requests into technical requirements. He provided estimates, designed interfaces and removed obstacles for the team. He supported colleagues, planned and assigned tasks, tested and reviewed their work, and managed software releases. Together with the embedded team leader, he designed the APIs between the systems. He also investigated bugs reported by testers, contributed code and worked with sales staff and installers to provide technical support and gather feedback.",
    cellink_dotnet_title: ".NET software developer",
    cellink_dotnet_assignment:
      "Built a Windows application from scratch in a team of two to seven developers for the upcoming CELLCYTE X microscope, which researchers can schedule to photograph cell samples.",
    cellink_dotnet_benefit:
      "Daniel and his colleagues built a Windows-based WPF application from scratch. His knowledge of the microscope's embedded system helped him onboard colleagues and contribute to integration. As the team varied considerably in size, he became an important point of continuity. He also took substantial responsibility for software releases and implemented automated unit and GUI tests.",
    cellink_embedded_title: "C++ software developer",
    cellink_embedded_assignment:
      "Developed the embedded system for the upcoming CELLCYTE X microscope with two colleagues. The microscope allows researchers to schedule photographs of cell samples.",
    cellink_embedded_benefit:
      "Daniel worked on an embedded Linux (ARM) system built with Yocto, extending the C++17 application that contained most of its logic. He implemented storage of experiment data in SQLite with automatic database schema updates. He also worked on Python scripts, hardware calibration and changes to the microscope's 3D printer software, written in C and based on Marlin Firmware. The team used test-driven development with high unit-test coverage requirements.",
    avarn_url: "https://www.avarnsecurity.com/",
    security_guard: "Security guard • On-call employee",
    avarn_logo_alt: "AVARN Security logo",
    avarn_description:
      "Avarn Security provides guarding, alarm services, and security technology.",
    avarn_assignment:
      "Worked as an on-call security guard. Avarn's planners offered shifts when staff were needed, so the duties varied. Assignments included night shifts outside a hospital's emergency ambulance entrance, at an outdoor swimming pool and on a construction site, evening shifts in shopping centres, and daytime guarding outside a detention centre.",
    lab_gruppen_logo_alt: "Lab Gruppen logo",
    lab_gruppen_description:
      "Lab Gruppen develops professional power amplifiers for touring and fixed sound installations.",
    lab_gruppen_assignment:
      "Daniel and two colleagues helped port an embedded software solution written in C and assembly to another hardware platform with a different digital signal processor (DSP).",
    lab_gruppen_benefit:
      "Daniel implemented configuration data transfer from Linux on the ARM processor core to the DSP core, enabling control of settings such as volume and equalisation.",
    technology_real_time_operating_systems: "real-time operating systems",
    mentice_logo_alt: "Mentice logo",
    mentice_description:
      "Mentice develops simulators for image-guided, minimally invasive procedures, giving clinicians a realistic environment in which to practice.",
    mentice_ios_title: "iOS app",
    mentice_ios_assignment:
      "Developed an iPad app demonstrating clinical instruments for endovascular surgery. Daniel was initially the sole iOS developer and became lead developer for two colleagues in two follow-up projects.",
    mentice_ios_benefit:
      "Daniel implemented a surgical simulation with 3D models of surgical instruments. He also integrated a physical instrument communicating with the iPad over Bluetooth (BLE), allowing users to perform selected steps of the procedure. The customer received the project well, leading to two follow-up projects with Daniel leading two colleagues.",
    mentice_web_title: "Web app",
    mentice_web_assignment:
      "Daniel led two developers in planning and implementing a new version of a web application where doctors could launch exercises in a surgical simulator and review previous results. The new version added advanced metrics collection, benchmark comparisons, multiple languages and configurable simulator exercises.",
    mentice_web_benefit:
      "Daniel participated from requirements through implementation. He defined work packages and estimates, drew interface mockups and created entity-relationship diagrams for the new database model. After the customer approved the plan, he implemented a large part of the backend and frontend alongside two colleagues, meeting regularly with the customer for feedback. The customer was very pleased with the result.",
    technical_lead_consultant:
      "Team leader, lead developer, software developer • Consulting assignment",
    consilium_logo_alt: "Consilium Marine & Safety logo",
    consilium_description:
      "Consilium develops fire and gas detection systems for the maritime, energy, and rail sectors.",
    consilium_configuration_title: "Windows configuration application",
    consilium_configuration_assignment:
      "Led two colleagues in planning and rewriting a configuration application for monitoring systems that detect gas leaks aboard cargo ships.",
    consilium_configuration_benefit:
      "Daniel worked from requirements through implementation, conducting a feasibility study with work packages, estimates and interface mockups. He then took responsibility for software architecture, customer communication and much of the implementation. He assigned tasks, tested and reviewed colleagues' work, and integrated the monitoring system's C++ configuration parser into the C#/WPF application. He used test-driven development with automated unit and GUI tests and handled the handover when Consilium took over maintenance.",
    consilium_fire_alarm_title: "Windows fire alarm management system",
    consilium_fire_alarm_assignment:
      "Solely responsible for maintaining and developing a large Windows application used on ships' bridges to visualise all fire detectors across the decks and their status.",
    consilium_fire_alarm_benefit:
      "Daniel added features, improved the interface and performance, fixed bugs and provided technical support. The interface used C# and WPF, while the communication layer used C++. He also developed a simulator to replay and simulate fire-system traffic for testing and demonstrations. The customer particularly appreciated his help during evenings and weekends when needed. He also fixed bugs in the legacy application, built with C++, MFC and Visual C++ 6, which remained in use on some ships.",
    consilium_plm_title: "Web-based product lifecycle management system",
    consilium_plm_assignment:
      "Solely responsible for maintaining and developing Consilium's Aras Innovator installation, a PLM system documenting components, documents, change history and software for fire and gas safety products.",
    consilium_plm_benefit:
      "Daniel worked on both frontend and backend, adding features for data presentation, exports and permissions. He also upgraded Aras Innovator to new versions.",
    bit_addict_logo_alt: "Bit Addict logo",
    bit_addict_description: "Bit Addict is a software development consultancy.",
    bit_addict_assignment:
      "I worked as a developer, lead developer, or technical lead on client projects in fire and gas safety, medical simulation, professional audio, and biotechnology. Depending on the assignment, I worked independently or as part of a team, sometimes across about five projects at once. I worked in Gothenburg from 2016 through 2019 and remotely from Stockholm in 2020. During my time at Bit Addict, the company grew from six to 25 people.",
    bit_addict_benefit:
      "I conducted feasibility studies and estimated effort for new projects. I designed and built applications from scratch, added features to existing products, and independently maintained large legacy applications. I handled client communication directly on my projects. I planned and assigned work for junior colleagues and reviewed what they delivered. I also handled the technical questions in some job interviews and helped new colleagues set up their development environments.",
    technology_embedded_systems: "embedded systems",
    technology_web_development: "web development",
    developer_employee: "Software developer • Employee",
    ericsson_logo_alt: "Ericsson logo",
    ericsson_description:
      "Ericsson develops mobile network hardware, software, and services that help telecommunications operators worldwide build and run their networks.",
    ericsson_assignment:
      "Solely responsible for porting an advanced Excel workbook with around 30 linked worksheets to Python. The workbook estimated server load based on a mobile operator's traffic, providing input for customer quotations.",
    ericsson_benefit:
      "Daniel independently carried out the migration and implemented more advanced modelling that had not been possible in Excel. He also built a graphical web interface.",
    site_description: "Independent consultant in Stockholm offering full-stack development.",
    skip_to_content: "Skip to content",
    social_image_alt:
      "Kalyna Solutions AB: full-stack development in Stockholm, with kalyna berries and circuit traces above the skyline.",
    experience_heading: "Professional experience",
    experience_intro: "Companies I have worked with.",
    experience_present: "present",
    experience_show_more: "Show more",
    experience_show_less: "Show less",
    experience_assignment: "Assignment",
    experience_contribution: "Contribution",
    experience_technologies: "Technologies"
  }

  @catalogs %{"sv" => @sv, "en" => @en}

  def keys(lang), do: @catalogs |> Map.fetch!(lang) |> Map.keys()

  def t(lang, key), do: @catalogs |> Map.fetch!(lang) |> Map.fetch!(key)
end
