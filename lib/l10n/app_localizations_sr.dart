// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get helloWorld => 'Zdravo svete!';

  @override
  String get login => 'Prijava';

  @override
  String get signInToContinue => 'Prijavite se da biste nastavili';

  @override
  String get email => 'E-pošta';

  @override
  String get enterEmailHint => 'Unesite vašu e-poštu ovde';

  @override
  String get password => 'Lozinka';

  @override
  String get enterPasswordHint => 'Unesite vašu lozinku ovde';

  @override
  String get notRegisteredYet => 'Niste registrovani? Registrujte se ovde';

  @override
  String get errorUserNotFound => 'Korisnik nije pronađen';

  @override
  String get errorWrongCredentials => 'Pogrešni podaci za prijavu!';

  @override
  String get errorAuthError => 'Greška pri autentifikaciji';

  @override
  String get register => 'Registracija';

  @override
  String get createAccountToGetStarted => 'Kreirajte nalog da biste počeli';

  @override
  String get alreadyRegistered => 'Već ste registrovani? Prijavite se ovde';

  @override
  String get errorWeakPassword => 'Slabija lozinka';

  @override
  String get errorEmailAlreadyInUse => 'E-pošta je već u upotrebi';

  @override
  String get errorInvalidEmail => 'Ova e-pošta nije validna';

  @override
  String get errorFailedToRegister => 'Neuspešna registracija';

  @override
  String get continueWithGoogle => 'Nastavi uz Google';

  @override
  String get quickGoogleSignIn => 'Brzi ulaz uz Google nalog';

  @override
  String get orViaEmail => '— ili putem e-pošte —';

  @override
  String get authEpigraph => '„Svaka odluka ostavlja trag u kamenu ili krvi.”';

  @override
  String get sessionKeptHint => 'Sesija ostaje zapamćena';

  @override
  String get passwordStrengthLabel => 'Snaga pečata';

  @override
  String get passwordStrengthWeak => 'Iskra';

  @override
  String get passwordStrengthMedium => 'Plamen';

  @override
  String get passwordStrengthStrong => 'Lomača';

  @override
  String get orContinueWith => 'ili';

  @override
  String get confirmPassword => 'Potvrda lozinke';

  @override
  String get confirmPasswordHint => 'Ponovite vašu lozinku';

  @override
  String get forgotPassword => 'Zaboravili ste lozinku?';

  @override
  String get resetPasswordTitle => 'Resetovanje lozinke';

  @override
  String get resetPasswordDescription =>
      'Unesite vašu e-poštu i poslaćemo vam link za promenu lozinke.';

  @override
  String get sendResetLink => 'Pošalji link';

  @override
  String get passwordResetSent =>
      'Link za promenu lozinke je poslat na vašu e-poštu.';

  @override
  String get errorEmptyEmail => 'Unesite vašu adresu e-pošte.';

  @override
  String get errorEmptyPassword => 'Unesite vašu lozinku.';

  @override
  String get errorPasswordsDoNotMatch => 'Lozinke se ne poklapaju.';

  @override
  String get errorTooManyRequests =>
      'Previše neuspelih pokušaja. Pokušajte ponovo za nekoliko minuta.';

  @override
  String get errorNetworkFailed =>
      'Problem sa mrežom. Proverite internet vezu i pokušajte ponovo.';

  @override
  String get errorAccountExistsDifferentCredential =>
      'Nalog sa ovom e-poštom već postoji putem drugog načina prijave.';

  @override
  String get errorDialogTitle => 'Obaveštenje';

  @override
  String get okButton => 'U redu';

  @override
  String get verifyEmailTitle => 'Verifikacija e-pošte';

  @override
  String get verifyYourEmail => 'Verifikujte vašu e-poštu';

  @override
  String get verificationEmailSent =>
      'Poslali smo vam verifikacioni mejl. Molimo proverite vaše sanduče.';

  @override
  String get checkSpamFolderInstruction =>
      'Ako ga ne vidite, proverite nepoželjnu poštu (spam/junk) i tab sa promocijama.';

  @override
  String get resendVerification => 'Ponovo pošalji verifikaciju';

  @override
  String get restart => 'Restartuj';

  @override
  String get mainMenuTitle => 'Glavni meni';

  @override
  String get signOutTitle => 'Odjava';

  @override
  String get logoutConfirmation =>
      'Da li ste sigurni da želite da se odjavite?';

  @override
  String get cancel => 'Otkaži';

  @override
  String get logout => 'Odjavi se';

  @override
  String get newGame => 'Nova igra';

  @override
  String get loadGame => 'Učitaj igru';

  @override
  String get selectCampaignLocked => 'Izaberi kampanju (Zaključano)';

  @override
  String get chapterSelect => 'Izbor poglavlja';

  @override
  String get settings => 'Podešavanja';

  @override
  String get createNewGameTitle => 'Nova igra - Izaberite slot (do 5)';

  @override
  String get loadGameTitle => 'Učitaj igru - Izaberite slot (do 5)';

  @override
  String get newSlot => 'Novi slot';

  @override
  String get saveSlot => 'Sačuvan slot';

  @override
  String get start => 'Pokreni';

  @override
  String get load => 'Učitaj';

  @override
  String get emptySlot => 'Prazan slot';

  @override
  String get allocatedSlot => 'Alociran';

  @override
  String get deleteSlot => 'Obriši';

  @override
  String get deleteSlotConfirmationTitle => 'Obrisati game slot?';

  @override
  String get deleteSlotConfirmationMessage =>
      'Da li si siguran da želiš da obrišeš ovaj slot? Biće obrisan autosave i svi ručni save-ovi.';

  @override
  String get deleteSaveConfirmationTitle => 'Obrisati save game?';

  @override
  String get deleteSaveConfirmationMessage =>
      'Da li si siguran da želiš da obrišeš ovaj save game? Biće obrisan samo ovaj ručni save slot.';

  @override
  String get startOrLoadGameSlotFirst => 'Prvo pokreni ili učitaj game slot.';

  @override
  String get saveGameButton => 'Sacuvaj igru';

  @override
  String get saveGameSuccessMessage => 'Igra je sacuvana.';

  @override
  String get previousChoicesButton => 'Vidi prethodne izbore';

  @override
  String get previousChoicesTitle => 'Prethodni izbori';

  @override
  String get language => 'Jezik';

  @override
  String get changeLanguageOption => 'Promeni jezik';

  @override
  String get quitGameOption => 'Izađi';

  @override
  String get gameOverTitle => 'Kraj igre';

  @override
  String get gameOverClosingText1 =>
      'Mrak odnosi sve ostalo. Tvoja priča se ovde završava - osim ako izabereš odakle će ponovo početi.';

  @override
  String get gameOverClosingText2 =>
      'Put ne tuguje za tobom. Do zore kiša razredi tvoju krv u prašini, a svet već pronađe novu tišinu koju će čuvati.';

  @override
  String get gameOverClosingText3 =>
      'Nijedna pesma ne nosi tvoje ime dalje od ovog mesta. Oni koji su te možda mogli pamtiti pamtiće samo da neko nikada nije stigao.';

  @override
  String get gameOverClosingText4 =>
      'Negde iza mraka, Tihi glas nastavlja bez tebe. Možda je izgubio jednu ruku, ali ne i svoju nameru.';

  @override
  String get reloadLastSave => 'Učitaj poslednji save';

  @override
  String get startOver => 'Počni iz početka';

  @override
  String get gameOverNoSaveAvailable => 'Nema dostupnog sačuvanog stanja igre.';

  @override
  String get introSceneTitle => 'Prolog';

  @override
  String get introSceneBody =>
      'Postoje mesta koja dugo ne priznaju da se nešto promenilo.\nJutro dođe. Dim se podigne. Zvono pozove.\nI svet, na trenutak, izgleda kao da mu treba verovati.\nOnda se pojave sitnice.\nKašalj koji traje duže nego što bi smeo.\nVrata koja se zatvore malo ranije.\nMajka koja ne pusti dete napolje, ali ne kaže zašto.\nČovek koji se prekrsti dvaput umesto jednom.\nNiko ne govori istinu.\nNe zato što je ne zna.\nVeć zato što bi, izgovorena naglas, postala stvarna.\nPa čekaju.\nČekaju da prođe.\nČekaju da neko drugi prvi prizna.\nAli neka jutra ne popravljaju ništa.\nSamo donesu više tišine.\n\nNegde ispod crkve, jedan čovek otvara oči.\nNe zna gde je.\nNe zna svoje ime.\nNe zna ko ga je tu ostavio - ni zašto ga je neko zaključao dole.\nSamo oseća hladnoću pod obrazom.\nMiris nečega što je predugo bilo zatvoreno.\nI krv ispod noktiju koja možda nije njegova.\nNeko je zaključao vrata.\nNeko je imao razlog.';

  @override
  String get introSceneContinue => 'Nastavi';

  @override
  String get sceneOneTitle => 'Scena 1 - Buđenje u donjoj sobi';

  @override
  String get sceneOneBody =>
      'Budiš se na kamenu.\nPrvo pomisliš da si licem u vodi. Ali nije voda. Kamen je samo hladan i mokar - od vlage, daha, nečega što ne želiš da saznaš.\nPokušavaš da se pomeriš. Telo te jedva sluša.\nIme ti ne dolazi.\nNijedno mesto se ne javlja kad pretražiš pamćenje.\nOstaje samo jedno pitanje: kako si dospeo ovde?';

  @override
  String get sceneOneChoiceLookAtSelf => 'Pogledaj sebe';

  @override
  String get sceneOneChoiceSearchRoom => 'Pretraži prostoriju';

  @override
  String get sceneOneChoiceInspectWallCorpse => 'Pregledaj leš kod zida';

  @override
  String get sceneOneChoiceInspectDoorCorpse => 'Pregledaj leš kod vrata';

  @override
  String get sceneOneChoiceForceDoor => 'Pokušaj da razvališ vrata';

  @override
  String get sceneOneChoicePickLock => 'Pokušaj da obiješ vrata';

  @override
  String get sceneOneChoiceUnlockDoor => 'Pokušaj da otključaš vrata';

  @override
  String get sceneOneChoiceExitRoom => 'Izađi napolje';

  @override
  String get sceneOneChoiceCallForHelp => 'Pozovi pomoć';

  @override
  String get sceneOneChoiceInspectThirdCorpse => 'Pregledaj leš ispod stola';

  @override
  String get sceneOneLookAtSelfOutput =>
      'Spuštaš pogled.\nNa sebi imaš grubu seljačku košulju. Rukavi su prekratki. Tkanina grebe na vratu – kao da nije tvoja. Na levom zglobu vidiš svetliji trag oko kože. Tanak, pravilan. Kao da je dugo stajalo nešto što sada nedostaje. Ispod noktiju imaš krv. Ne znaš da li je tvoja.\nA onda osetiš tup, tinjajući bol u boku. Kada podigneš rub te tuđe košulje, nailaziš na rasekotinu. Nije duboka, utroba je bezbedna, ali polako i uporno krvari. Pokušavaš da napraviš brzi trzaj u stranu, čisto da proveriš reflekse, ali te oštar bol odmah preseče i natera da se poguriš.';

  @override
  String get sceneOneSearchRoomFirstOutput =>
      'Vid ti se polako bistri.\nNe dovoljno da svet postane normalan. Samo dovoljno da prestane da se raspada. Zidovi dobijaju ivice. Pod postaje pod. Vrata postaju vrata.\nSa jasnoćom dolazi i nešto gore.\nUz hladan zid leži telo. Nepomično. Iskrivljeno pod čudnim uglom, kao da ga je neko tu samo odbacio. Drugo sedi pored vrata, glava spuštena na grudi.\nDva tela. Dvoje mrtvih.\nNe izgledaju ti poznato. Tvoje ime i dalje nedostaje. Najgore od svega - ne razumeš zašto baš ti još dišeš.';

  @override
  String get sceneOneSearchRoomRepeatOutput =>
      'Pokušavaš da pogledaš pažljivije.\nZvuči lakše nego što jeste. Svaki put kad pomeriš pogled, soba za trenutak krene za njim.\nNišta novo ne vidiš. Ili ne umeš još da gledaš kako treba.';

  @override
  String get sceneOneSearchRoomPotionOutput =>
      'Sada vidiš bolje.\nI zbog toga primetiš nešto što si pre propustio. Ispod stola, jedva vidljivo u ovoj senci, u ležećem položaju -\nTreće telo.';

  @override
  String get sceneOneForceDoorFirstOutput =>
      'Prilaziš vratima. Drvo je debelo, vlažno, ojačano gvozdenim trakama.\nPovlačiš jednom. Ne pomera se. Povlačiš jače. Nešto ti se zamuti u stomaku i moraš da se nasloniš celim telom dok ne prođe.\nZaključana su. Sa druge strane.';

  @override
  String get sceneOneForceDoorSecondOutput =>
      'Udariš ramenom. Bol ti se razlije niz ruku, tup i dubok. Bele tačke pred očima. Moraš da se uhvatiš za gvozdenu traku da ne padneš.\nVrata nisu jača samo od tebe. Trenutno su jača od tela koje imaš.\n\nNeko nije hteo da izađeš.';

  @override
  String get sceneOneForceDoorRepeatOutput =>
      'Znaš da ne možeš. Pokušavaš jer nemaš bolju ideju. Rame bi ti bilo zahvalno kad bi prestao.';

  @override
  String get sceneOneForceDoorExhaustedOutput =>
      'Ponovo namestiš rame prema vratima, ali telo odbije pre nego što udarac uopšte počne.\nNemaš više snage za ovo. Ne ovakav. Ne dok se nešto ne promeni.';

  @override
  String get sceneOneForceDoorSuccessOutput =>
      'Nasloniš rame na vrata.\nOvog puta svet ne beži od tebe. Noge su ti i dalje slabe, ali slušaju. Ruke ti se tresu, ali ne odustaju.\nUdariš jednom. Drvo zastenji. Drugi put ciljaš niže, tamo gde je vlaga pojela ivicu. Ne znaš zašto baš tamo. Samo vidiš da je slabije. Treći udarac razbije nešto u okviru. Ne bravu. Drvo oko nje.\nHladan vazduh uđe kroz pukotinu.\nVrata se otvore dovoljno da se provučeš.';

  @override
  String get sceneOnePickLockOutput =>
      'Guraš žicu u bravu.\nPrvi pokret ne uradi ništa. Drugi zapne. Treći skoro slomi žicu.\nOnda prestaneš da pokušavaš na silu. Samo slušaš. Metal grebe metal. Negde unutra mali zubac odbija da se pomeri.\nPrsti ti se smire. Disanje ti se uspori.\nTo te uplaši. Čovek koji se probudio među mrtvima ne bi trebalo ovako mirno da obija vrata.\nPritisneš još jednom.\nKlik.\nBrava popusti. Istog trenutka grubi paklc pukne u njoj. Izvlačiš samo beskorisnu polovinu, ali vrata su otključana.';

  @override
  String get sceneOneUnlockDoorOutput =>
      'Ključ je hladan i manji nego što si očekivao.\nNe izgleda kao ključ za teška vrata. Više kao ključ za nešto što ne želi da bude primećeno.\nStavljaš ga u bravu. Ulazi bez otpora. Okreneš ga jednom - zatim još malo, dublje nego što bi obična brava dozvolila.\nIza drveta se pomeri nešto teško. Ne samo jezičak brave. Neka unutrašnja prepreka.\nVrata se otključaju.';

  @override
  String get sceneOneCallForHelpFirstOutput =>
      'Pokušaš da vičeš.\nIz grla izađe samo hrapav zvuk, suv i neprepoznatljiv. Kao da nije tvoj.\nDrugi pokušaj je jači. \"Heeej!\"\nNiko ne odgovara.';

  @override
  String get sceneOneCallForHelpRepeatOutput =>
      'Zastaješ. Čini ti se da si nešto čuo. Napolju. Ili možda nisi. U ovakvoj tišini teško je znati razliku.';

  @override
  String get sceneOneWallCorpsePlaceholder =>
      'Klečiš pored tela uz zid.\nOvo vodi ka sceni 2.';

  @override
  String get sceneOneDoorCorpsePlaceholder =>
      'Prilaziš telu pored vrata.\nOvo vodi ka sceni 3.';

  @override
  String get sceneOneThirdCorpsePlaceholder =>
      'Spuštaš se pored tela ispod stola.\nOvo vodi ka sceni 4.';

  @override
  String get sceneOneExitPlaceholder =>
      'Provlačiš se kroz otvor.\nOvo vodi ka sceni 5.';

  @override
  String get sceneTwoTitle => 'Scena 2 - Leš kod zida';

  @override
  String get sceneTwoBody =>
      'Čovek kod zida je umro mlad.\nIli je bolest bila dovoljno milostiva da mu ostavi lice.\nLeži na boku, jedna ruka ispod kaputa, druga preko stomaka. Kao da čuva nešto što ni smrt nije uspela da mu uzme. Na usnama mu je osušena pena. Na prstima nema prsten. Ali koža na jednom mestu kaže da ga je nekad bilo.';

  @override
  String get sceneTwoChoiceSearchCoat => 'Pretraži kaput';

  @override
  String get sceneTwoChoiceReadLetter => 'Pročitaj pismo';

  @override
  String get sceneTwoChoiceSearchBoots => 'Pretraži čizme';

  @override
  String get sceneTwoChoiceTakeKnife => 'Uzmi nož';

  @override
  String get sceneTwoChoiceSearchCorpseCarefully => 'Pretraži leš pažljivije';

  @override
  String get sceneTwoChoiceInspectDoorCorpse => 'Pregledaj leš kod vrata';

  @override
  String get sceneTwoChoiceLeaveBody => 'Ostavi telo';

  @override
  String get sceneTwoSearchCoatOutput =>
      'Zavlačiš ruku pod kaput. Tkanina je hladna i tvrda od osušene vlage.\nPrsti ti nailaze na presavijen papir.\nPismo. Više puta otvarano.';

  @override
  String get sceneTwoReadLetterOutput =>
      'Sadržaj pisma:\n\nNe čekaj me kod trga. Moj muž je zaključao zadnja vrata, a stari Portforio gleda kroz prozor i kad spava.\nAko si još živ kad ovo prođe, idi na suvi potok. Tamo gde se kamen račva, drži se desno do stare vodenice. Iza nje put pada ka Dolini.\nNe dolazi ako kašlješ.\nNe dolazi ako si bio u redu.';

  @override
  String get sceneTwoSearchBootsOutput =>
      'Jedna čizma mu je labava.\nKada je povučeš, ispadne kratak nož. Nije vojnički. Nije ni kuhinjski. Previše je dobro sakriven da bi bio slučajan.';

  @override
  String get sceneTwoTakeKnifeOutput =>
      'Stavljaš ga kod sebe. Hladan je i lakši nego što izgleda.';

  @override
  String get sceneTwoSearchCorpseCarefullyOutput =>
      'Moraš da ga okreneš.\nTo zvuči jednostavno dok ne probaš. Kada ga pomeriš, miris koji izađe iz odeće skoro te obori. Čekaš dok ne prođe, pa nastaviš.\nNešto sklizne ispod njegovog vrata.\nPodigneš to sa kamena. Polovina tankog prstena, prekinuta na sredini. Kao da je neko odlomio tačno polovinu i otišao s njom. Na unutrašnjoj strani urezano je samo jedno slovo.\nM.\nNe znaš čije je. Ne znaš zašto je ovde.\nAli dok ga držiš, imaš osećaj da je važno.';

  @override
  String get sceneTwoDoorCorpsePlaceholder =>
      'Prilaziš telu pored vrata.\nOvo vodi ka sceni 3.';

  @override
  String get sceneThreeTitle => 'Scena 3 - Leš kod vrata';

  @override
  String get sceneThreeBody =>
      'Drugo telo sedi pored vrata.\nNa prvi pogled izgleda kao da se samo naslonio da odmori. Glava mu je pala na grudi, jedna ruka visi niz bok, druga ispružena ka bravi.\nTek kada priđeš bliže, vidiš koliko je očajnički morao da umre.\nNokti su mu polomljeni. Na drvetu ispred njega ostali su kratki, besni tragovi grebanja. U jednoj šaci nešto steže toliko jako da mu se koža oko prstiju osušila u istom položaju.\nBio je blizu vrata.\nPreviše blizu da bi to bila slučajnost.';

  @override
  String get sceneThreeChoiceOpenHand => 'Otvori mu šaku';

  @override
  String get sceneThreeChoiceSearchBelt => 'Pretraži pojas';

  @override
  String get sceneThreeChoiceInspectWire => 'Pregledaj savijenu žicu';

  @override
  String get sceneThreeChoiceInspectBottle => 'Pregledaj bočicu';

  @override
  String get sceneThreeChoiceDrinkPotion => 'Popij napitak';

  @override
  String get sceneThreeChoiceSavePotion => 'Sačuvaj napitak';

  @override
  String get sceneThreeChoiceSpillPotion => 'Prospi napitak';

  @override
  String get sceneThreeChoiceCraftBobbyPin => 'Napravi paklc';

  @override
  String get sceneThreeChoiceLeaveBody => 'Ostavi telo';

  @override
  String get sceneThreeOpenHandOutput =>
      'Prsti su mu ukočeni oko nečega.\nPokušaš prvo lagano, ali mrtvo telo ne popušta. Moraš da mu saviješ prste jedan po jedan. Koža je hladna. Suva.\nKada mu konačno otvoriš šaku, nešto metalno sklizne na kamen.\nKljučevi.\nNekoliko je običnih, gvozdenih, potamnjenih od vlage. Jedan je manji, tanak, sa tragom voska pri vrhu. Drugi ima komadić plavog konca vezan oko glave.\nNe znaš koji otvara vrata.';

  @override
  String get sceneThreeSearchBeltOutput =>
      'Oko pojasa ima tanku kožnu torbicu, vezanu sa unutrašnje strane. Kao da nije želeo da je neko lako nađe.\nUnutra pronalaziš nekoliko sitnih novčića, savijenu žicu, komadić tamnog voska i malu staklenu bočicu.\nBočica je zatvorena. Nema oznaku.\nTečnost unutra je gusta i skoro crna. Kada je podigneš prema slabom svetlu, ne presijava se kao voda. Pre se pomera kao nešto živo što spava.';

  @override
  String get sceneThreeInspectWireOutput =>
      'Žica je tanka, ali čvrsta. Jedan kraj je savijen pod skoro savršenim uglom.\nNe liči na nešto što se slučajno iskrivilo u torbi.';

  @override
  String get sceneThreeInspectBottleOutput =>
      'Bočica je mala, taman za nekoliko gutljaja. Oko čepa je vosak - previše grubo nanet. Kao da ju je neko zatvorio u žurbi.\nPribližiš je nosu. Miris je gorak. Biljni. Ispod toga osećaš nešto metalno.\nNe znaš šta je.\nAli tvoje telo kao da ga prepoznaje.';

  @override
  String get sceneThreeDrinkPotionOutput =>
      'Skidaš vosak noktom. Miris postaje jači čim se čep pomeri.\nNa trenutak ti se stomak stegne toliko jako da pomisliš da ćeš povratiti pre nego što uopšte progutaš.\nAli ruka se ne zaustavlja.\nPiješ.\nUkus je gori nego miris. Gorak, metalan, gust - kao da si progutao zemlju natopljenu krvlju. Zatvaraš oči.\nNekoliko trenutaka ništa.\nOnda se soba promeni.\nNe ozdravljaš. Ne nestane slabost. Ne vrati ti se ime. Ali zidovi prestanu da plivaju. Senke se razdvoje. Kamen dobije ivice. Vazduh postane hladan umesto samo težak.\nI prvi put od buđenja imaš osećaj da svet stoji mirno dovoljno dugo da ga pogledaš.';

  @override
  String get sceneThreeSavePotionOutput =>
      'Ne piješ. Još uvek ne.\nZatvaraš bočicu i stavljaš je kod sebe. Čovek pored tebe imao je ključeve i nije izašao. Možda je imao i razlog zašto ovo nije popio.\nBočica ti ostaje teška u šaci još nekoliko trenutaka nakon što je skloniš.';

  @override
  String get sceneThreeSpillPotionOutput =>
      'Nećeš piti nepoznatu tečnost nađenu kod mrtvog čoveka.\nProsipaš je na kamen. Crna tečnost se razlije sporo, gušće nego što bi trebalo. Gorak, biljni, metalan miris odmah ispuni prostoriju.\nOsećaš kao da si upravo bacio nešto što ti je pripadalo.\nTa misao ti se ne sviđa.';

  @override
  String get sceneThreeCraftBobbyPinOutput =>
      'Prisloniš kratak nož uz savijenu žicu i radiš pažljivo, grejući vosak među prstima dok ne uhvati tamo gde metal hoće da sklizne.\nNož ostaje kod tebe. Vosak još može da se koristi. Žica više nije žica.\nGrubo je, ali poslužiće kao paklc.';

  @override
  String get sceneFourTitle => 'Scena 4 - Telo ispod stola';

  @override
  String get sceneFourBody =>
      'Prilaziš prevrnutom stolu. Nije pao sam od sebe. Drvo je izgrebano, a ugao pod kojim stoji govori ti da ga je neko očajnički povukao - pokušavajući da napravi barikadu, ili štit. Grubo platno prebačeno preko tela ispod stola nije namešteno iz pijeteta. Bačeno je u žurbi. U panici.\nKada ga povučeš, otkrivaš ženu. Njene bujne grudi i obline su u oštrom, gotovo mučnom kontrastu sa smrću koja ispunjava sobu. Kroz glavu ti prolazi cinična misao - ne možeš da veruješ da su ti trebala izoštrena čula od napitka da bi je primetio. Starija je od druge dvojice, u kasnim tridesetim ili ranim četrdesetim, mada ova bolest ima brutalnu naviku da krade godine pre nego što ukrade dah.\nNe nosi odoru časne sestre, ali ni dronjke obične seljanke. Oko pojasa joj je čvrsto vezana platnena torbica. Ruke su joj umrljane žutim i zelenim sokovima - poslednje što je dodirivala bio je život iz biljaka, a ne sklopljene ruke u molitvi. Na vratu nema verski lanac, ali na zglobu nosi grubi konac sa tri specifična čvora. Nešto ti govori da to nije običan ukras. To je obeležje.';

  @override
  String get sceneFourChoiceInspectFace => 'Pregledaj lice';

  @override
  String get sceneFourChoiceInspectHands => 'Pregledaj ruke';

  @override
  String get sceneFourChoiceTakeCloth => 'Uzmi komad tkanine iz njene ruke';

  @override
  String get sceneFourChoiceSearchPouch => 'Pregledaj pojas i torbicu';

  @override
  String get sceneFourChoiceInspectPlainKey =>
      'Pregledaj običan gvozdeni ključ';

  @override
  String get sceneFourChoiceInspectStrangeKey => 'Pregledaj čudan tanki ključ';

  @override
  String get sceneFourChoiceApplyBandage => 'Stavi zavoj';

  @override
  String get sceneFourChoiceInspectClayBox => 'Pregledaj glinenu kutijicu';

  @override
  String get sceneFourChoiceLeaveBody => 'Ostavi telo';

  @override
  String get sceneFourInspectFaceOutput =>
      'Oči su joj poluotvorene, isušene i staklaste. Ne gledaju prema vratima. Ne gledaju ni u tebe. Njen mrtvi, fiksirani pogled zabijen je u dno prevrnutog stola, kao da je do poslednjeg daha pokušavala da se sakrije od nečega što je već bilo u sobi.\nUsne su joj blede, ali čiste. Nema krvave pene kao kod nesrećnika pored zida. Nema ni crnog, mrtvačkog plavila oko noktiju kao kod onog kod vrata. Njena smrt je bila drugačija. Možda sporija. Možda se samo duže borila pre nego što je srce popustilo.';

  @override
  String get sceneFourInspectHandsOutput =>
      'Dodiruješ joj šake. Meso je jezivo hladno i kruto, ali njene ruke pričaju priču. Pod noktima nema obične prljavštine. Vidiš izmrvljenu koru drveta, sasušeno lišće i nešto tamno, smolasto, što ispušta opor, biljni miris kada prineseš prste licu.\nNa jagodicama primećuješ sitne, precizne posekotine. Nisu nastale u borbi. Nastale su od dugog, pažljivog rada sitnim sečivom - seckanja bilja i korenja. A onda primećuješ: kažiprst i palac desne ruke grčevito su ukrućeni u samrtnom ropcu oko malog komada tkanine.';

  @override
  String get sceneFourTakeClothOutput =>
      'Mrtvački grč je neumoljiv. Moraš na silu da joj lomiš prste, jedan po jedan, uz tiho krckanje zglobova. Za razliku od čoveka kod vrata koji je grčevito čuvao nešto samo za sebe, njen stisak deluje drugačije. Kao da je poslednjim atomima snage želela da ostavi trag nekome ko će doći posle nje. Nekome ko će zakasniti.\nIzvlačiš zgužvani komad platna. Na njemu su reči, ispisane nagorelim komadom uglja. Drhtave, isprekidane, ali kristalno jasne:\n\n„Nije bunar. Nije vazduh. Počinje tamo gde ljudi dolaze čisti. -E.”\n\nŽmarci ti prolaze niz kičmu. Bolest... možda se ne širi sama od sebe.';

  @override
  String get sceneFourSearchPouchOutput =>
      'Torbica od grubog platna vezana je oko njenog struka. Čvor je zategnut toliko jako da se platno urezalo samo u sebe. Vadiš sečivo i sečeš vrpcu.\nIstresaš sadržaj na dlan. Suvo bilje. Komadići nepoznate kore. Zarđala igla i konac. Mala drvena kašika. Teška, glinena kutijica povezana koncem.\nA onda ti pod prste pada nešto meko. Uredno smotana rola iskuvanog, belog platna. Zavoj. Pogled ti odmah skreće ka tvom krvavom boku. Ovo je dovoljno dugačko i čisto da se rasekotina divljački stegne, zaustavi krvarenje i vrati pokretljivost telu pre nego što se mišići potpuno ohlade i ukoče.\nNa samom dnu torbice, zveckajući muklim tonom, leže i dva ključa. Jedan je grub i izgreban. Drugi je tanak, zagasito crn i neprirodno lak za svoju veličinu.';

  @override
  String get sceneFourInspectPlainKeyOutput =>
      'Uzimaš obično gvožđe. Ključ je težak, sirovo iskovan, sa tragovima rđe i buđi po žlebovima. Ovo je radni ključ. Korišćen hiljadu puta, verovatno za podrum, ostavu ili pomoćne crkvene odaje.\nKada ga stegneš u šaci, osetiš samo hladan, mrtav metal. Ništa više. U sobi ispunjenoj ludilom i nepoznatim otrovima, ta običnost hladnog gvožđa deluje skoro utešno.';

  @override
  String get sceneFourInspectStrangeKeyOutput =>
      'Dodiruješ tamni ključ. Ne deluje kao čelik. Nema rđe. Nema vlage. Površina mu je zagasito crna, matirana, kao da je sam metal rođen u mraku.\nNa glavi ključa jedva se nazire urezan simbol. Toliko je plitak da bi ga propustio da ti palac nije tačno skliznuo preko njega. Tri kratke linije oko praznog prostora. Ili prekinute karike. Ili nedovršeno oko. Ne znaš šta je.\nAli dok prelaziš prstom preko znaka, vilica ti se nesvesno steže do bola. Krv ti udara u uši. Na jedan stravičan, nestvaran trenutak, čini ti se da čuješ glas. Nisu to reči. To je ritam. Pulsiranje drevne zakletve, nečega što tvoje telo instinktivno pamti sa nekog davnog mesta, iako tvoj um ne sme da se seti.\nA onda pritisak pukne. Nestane. Ostaješ sam. U ruci držiš samo ključ i ubrzano dišeš.';

  @override
  String get sceneFourApplyBandageOutput =>
      'Razmotavaš čisto platno i pritiskaš ga preko rasekotine. Bol ti na trenutak izbije vazduh iz pluća, ali ne popuštaš. Stežeš zavoj koliko možeš, grubo, gotovo divljački, dok krv ne prestane da klizi niz bok.\nNije izlečenje. Nije ni blizu. Ali telo ti se manje raspada pri svakom pokretu. Možeš da dišeš dublje. Možeš da se uspraviš malo više.';

  @override
  String get sceneFourInspectClayBoxOutput =>
      'Kutijica je mala, gruba, napravljena od pečene gline. Poklopac nije pravi poklopac, već komad platna stegnut koncem. Kada ga skineš, unutra vidiš tamnu mast. Nije crna. Ne potpuno. Više zeleno-smeđa, sa žutim tragovima pri ivici, kao zemlja pomešana sa izgnječenim biljem. Miris je jak. Gorak. Oštar. Nije isti kao napitak kod čoveka pored vrata.';

  @override
  String get sceneFourChoiceTakeThreeKnotThread => 'Uzmi konac sa tri čvora';

  @override
  String get sceneFourTakeThreeKnotThreadOutput =>
      'Pažljivo skidaš grubi konac sa njenog zgloba. Tri čvora su zategnuta neravnomerno, kao da ih je neko vezao rukama koje su znale šta obećavaju. Ne znaš kome je pripadao taj znak, ali ga ne ostavljaš u sobi mrtvih.';

  @override
  String get sceneFiveTitle => 'Scena 5 - Stražar i dete';

  @override
  String get sceneFiveForcedBody =>
      'Cika drveta koje puca pod tvojim ramenom još uvek odzvanja u hodniku. Napravio si previše buke.\nHladniji vazduh te dočeka van donje sobe, ali ne donosi olakšanje. Miriše na vlažan kamen, staru slamu i onaj oštri, kiseli znoj čoveka koji danima nije spavao. Penješ se stepenik više.\n„Ne prilazi.”\nGlas je hrapav, muški, napet kao struna pred pucanje. Ne govori tebi. Pomeraš se u senku i vidiš ih. Devojčica sedi uz zid, kolena privučenih na grudi. Ima jedva deset godina, sitna, smanjena od užasa. Ispred nje stoji čovek u kožnom prsluku sa izbledelim znakom seoske straže. U ruci drži nož. Sečivo je mirno. Ali čovek drhti.\nNa devojčicinim prstima vidiš mrlje. Žute, zelene, tamne kod noktiju. Stražar te primećuje. Oči mu se rašire, a nož se trzne prema tebi.\n„Ko si ti?”';

  @override
  String get sceneFiveQuietBody =>
      'Vrata ostaju iza tebe tiša nego što bi trebalo. Hladniji vazduh te dočeka van donje sobe, ali ne donosi olakšanje. Miriše na vlažan kamen, staru slamu i onaj oštri, kiseli znoj čoveka koji danima nije spavao. Penješ se stepenik više.\n„Ne prilazi.”\nGlas je hrapav, muški, napet kao struna pred pucanje. Ne govori tebi. Iz senke vidiš devojčicu uz zid, kolena privučenih na grudi. Ispred nje stoji čovek u kožnom prsluku sa izbledelim znakom seoske straže. U ruci drži nož. Sečivo je mirno. Ali čovek drhti.\nNa devojčicinim prstima vidiš mrlje. Žute, zelene, tamne kod noktiju. Još te nije sasvim razumeo u mraku. Imaš jedan trenutak pre nego što postaneš deo prizora.\nStražar te najzad vidi. Nož se trzne ka tvojim grudima.\n„Ko si ti?”';

  @override
  String get sceneFiveChoiceDontKnow => '„Ne znam.”';

  @override
  String get sceneFiveChoiceWokeBelow => '„Probudio sam se dole.”';

  @override
  String get sceneFiveChoiceAskChildAction => '„Šta je dete uradilo?”';

  @override
  String get sceneFiveChoiceDropKnife => '„Spusti nož.”';

  @override
  String get sceneFiveChoiceObserve => 'Ćuti i osmotri situaciju';

  @override
  String get sceneFiveChoiceAskWhatHappened => '„Šta se desilo?”';

  @override
  String get sceneFiveChoiceInspectChildHand => 'Pogledaj detetovu ruku';

  @override
  String get sceneFiveChoiceProveOintment => '„To nije bolest. To je mast.”';

  @override
  String get sceneFiveChoiceUncertainDisease => '„Nije sigurno da je bolest.”';

  @override
  String get sceneFiveChoiceShowHealerMessage => 'Pokaži poruku vidarice';

  @override
  String get sceneFiveChoiceAskLine => '„Jesi li bila u redu?”';

  @override
  String get sceneFiveChoiceAskLineContents => 'Pitaj šta se delilo u redu';

  @override
  String get sceneFiveChoiceMentionEleanor => 'Pomeni Eleanor';

  @override
  String get sceneFiveChoiceShowThread => 'Pokaži konac sa tri čvora';

  @override
  String get sceneFiveChoiceDrawKnife => 'Izvuci nož';

  @override
  String get sceneFiveChoiceLowerKnife => 'Spusti nož i nastavi razgovor';

  @override
  String get sceneFiveChoiceThreatenGuard => 'Zapreti stražaru';

  @override
  String get sceneFiveChoiceAttackGuard => 'Napadni stražara';

  @override
  String get sceneFiveChoiceSpareGuard => 'Poštedi stražara';

  @override
  String get sceneFiveChoiceKillGuard => 'Ubij stražara';

  @override
  String get sceneFiveChoiceTakeWeapon => 'Uzmi mu oružje i ostavi ga';

  @override
  String get sceneFiveChoiceGivePotion => 'Daj Uni tamni napitak';

  @override
  String get sceneFiveChoiceLetGuardKillChild => 'Pusti stražara da ubije dete';

  @override
  String get sceneFiveChoiceHelpGuard => 'Pomogni stražaru';

  @override
  String get sceneFiveChoiceTakeChildAndRun => 'Uzmi dete i beži';

  @override
  String get sceneFiveChoiceCalmGuard => 'Pokušaj da ga smiriš';

  @override
  String get sceneFiveChoiceDuelGuard => 'Uđi u duel sa stražarom';

  @override
  String get sceneFiveChoiceManipulateGuard =>
      'Ubedi ga da je bolest već u njemu';

  @override
  String get sceneFiveChoiceTradeLoot => 'Trampi plen za život';

  @override
  String get sceneFiveChoiceAskUnaWhereToGo => 'Pitaj Unu za okolne puteve';

  @override
  String get sceneFiveChoiceTravelWithUna => 'Povedi Unu sa sobom';

  @override
  String get sceneFiveChoiceLeaveUnaBehind => 'Ostavi Unu';

  @override
  String get sceneFiveChoiceAskGuardWhereToGo => 'Pitaj šta je izvan sela';

  @override
  String get sceneFiveChoiceLeaveUnaWithGuard => 'Ostavi Unu sa stražarom';

  @override
  String get sceneFiveChoiceLeaveAlone => 'Otiđi';

  @override
  String get sceneFiveChoiceLeave => 'Otiđi';

  @override
  String get sceneFiveDontKnowOutput =>
      'Reči zvuče gluplje kada ih izgovoriš naglas. Stražar te gleda nekoliko trenutaka. Onda se nasmeje kroz nos, kratko i mrtvo.\n„Ne znaš?”\nNož se ne pomera od deteta.\n„Blago tebi.”\nDevojčica te pogleda prvi put. Ne kao spas. Više kao poslednju stvar koja se pojavila pre kraja.';

  @override
  String get sceneFiveWokeBelowOutput =>
      'Stražarovo lice se promeni pre nego što uspe da ga zadrži mirnim.\n„U donjoj sobi?”\nOn pogleda tvoju odeću. Tvoje ruke. Krv ispod noktiju, ako je još vidi.\n„Dole nisu ostavljali žive.”\nDevojčica šapne:\n„Eleanor je išla dole.”\nStražar joj dobaci pogled:\n„Ćuti.”';

  @override
  String get sceneFiveAskChildActionOutput =>
      '„Šta je dete uradilo?”\nStražar pogleda devojčicu.\n„Još ništa.”\nNa trenutak ti se učini da će tu stati.\nOnda kaže:\n„To je problem.”\nDevojčica odmahne glavom.\n„Nisam bolesna.”\nOn: „Pokazala si ruku.”\nOna: „To je od masti.”\nOn: „Od bolesti.”\nOna: „Eleanor je stavila-”\nOn: „Eleanor je mrtva.”\nDete zaćuti kao da ju je udario.\n„Jedno dete ovde, ili celo selo tamo. Tako se bira kad više nema dobrih ljudi.”';

  @override
  String get sceneFiveDropKnifeOutput =>
      '„Spusti nož.”\nStražar se nasmeje. Ne zato što mu je smešno.\n„Naredbe bolje zvuče iz usta čoveka koji ne izgleda kao da se upravo izvukao iz groba.”\nNož se malo podigne.\nNe prema tebi.\nPrema detetu.\n„Stani! Ni korak dalje.”';

  @override
  String get sceneFiveObserveOutput =>
      'Ne kažeš ništa.\nGledaš.\nStražar je bliže detetu nego tebi. Ako potrčiš, stići ćeš kasno - osim ako on okleva.\nA okleva.\nVidi se po ramenu. Po tome što nož drži spremno, ali ga još nije upotrebio.\nDevojčica drži levu ruku uz stomak. Tamne mrlje nisu svuda. Najviše ih ima oko ogrebotine na zglobu.\nTo nije način na koji su izgledali mrtvi dole. Ili se bar nadaš da nije.';

  @override
  String get sceneFiveAskWhatHappenedOutput =>
      '„Šta se desilo?”\nStražar kratko pogleda prema stepenicama, kao da iza njih još uvek stoji celo selo.\n„Isto što se dešava svuda kad ljudi shvate da im niko neće doći.”\nGlas mu je ravan, ali ruka mu ne miruje.\n„Prvo su kašljali. Onda su lagali da nije ništa. Onda su počeli da padaju.”';

  @override
  String get sceneFiveInspectChildHandOutput =>
      'Gledaš joj ruku.\nUna pokušava da je sakrije, ali nema gde.\nNa zglobu ima ogrebotinu. Plitku, ali ružnu. Oko nje su tamne mrlje. Žućkaste pri ivicama, zeleno-smeđe kod prstiju.\nStražar vidi bolest.\nTi vidiš mogućnost.\nAko si video Eleanorinu mast, mogućnost postaje nešto oštrije. Sećanje na glinenu kutijicu. Gorak miris. Mrlja na tvojoj jagodici. Eleanorine ruke.\nIste boje.';

  @override
  String get sceneFiveProveOintmentHealerOutput =>
      '„To nije bolest.”\nStražar te pogleda kao da si ga uvredio.\n„Ne pravi se pametan. Video sam šta bolest radi.”\n„Znam kako izgleda.”\nPokazuješ na devojčicinu ruku.\n„Video sam iste mrlje na ženi dole. Na vidarici. Na njenim prstima. U njenoj torbici ima glinena kutijica sa gorkom, zeleno-smeđom mašću. Mast se stavlja na rane. Zato su joj prsti takvi.”\nStražar ne spušta nož. Ali prvi put ne gleda dete. Gleda ruku.\nUna polako okrene zglob. Ispod tamne mrlje vidi se ogrebotina.\nNe osip.\nRana.\n„Rekla sam ti...”, šapne ona.\nStražar zatvori oči. Nije olakšanje ono što mu pređe preko lica. Više liči na čoveka kome je neko upravo oduzeo opravdanje.';

  @override
  String get sceneFiveProveOintmentEleanorOutput =>
      '„To nije bolest.”\nStražar te pogleda kao da si ga uvredio.\n„Ne pravi se pametan. Video sam šta bolest radi.”\n„Znam kako izgleda.”\nPokazuješ na devojčicinu ruku.\n„Video sam iste mrlje na Eleanor. Na njenim prstima. U njenoj torbici ima glinena kutijica sa gorkom, zeleno-smeđom mašću. Mast se stavlja na rane. Zato su joj prsti takvi.”\nStražar ne spušta nož. Ali prvi put ne gleda dete. Gleda ruku.\nUna polako okrene zglob. Ispod tamne mrlje vidi se ogrebotina.\nNe osip.\nRana.\n„Rekla sam ti...”, šapne ona.\nStražar zatvori oči. Nije olakšanje ono što mu pređe preko lica. Više liči na čoveka kome je neko upravo oduzeo opravdanje.';

  @override
  String get sceneFiveUncertainDiseaseOutput =>
      'Stražar se okrene ka tebi.\n„Nije sigurno?”\nGlas mu pukne.\n„Ništa nije sigurno. Bunar nije bio siguran. Crkva nije bila sigurna. Ljudi koji su juče jeli za mojim stolom jutros su imali crna usta.”\nUna se skuplja još više.\nStražar nastavi tiše:\n„Ja ne mogu čekati sigurnost.”';

  @override
  String get sceneFiveShowHealerMessageOutput =>
      'Vadiš komad platna iz torbe.\n„Ovo je bilo kod žene dole. Kod vidarice.”\nStražar se trgne, ali ne prilazi.\nČitaš naglas:\n„Nije bunar. Nije vazduh. Počinje tamo gde ljudi dolaze čisti.”\nReči ostanu u hodniku duže nego što bi trebalo.\nStražar proguta knedlu.\n„Pisala je svašta pred kraj.”\nAli nož se spusti za prst. Samo za prst. Dovoljno da znaš da je čuo.';

  @override
  String get sceneFiveShowHealerMessageEleanorOutput =>
      'Vadiš komad platna iz torbe.\n„Ovo je bilo kod Eleanor.”\nStražar se trgne, ali ne prilazi.\nČitaš naglas:\n„Nije bunar. Nije vazduh. Počinje tamo gde ljudi dolaze čisti.”\nReči ostanu u hodniku duže nego što bi trebalo.\nStražar proguta knedlu.\n„Pisala je svašta pred kraj.”\nAli nož se spusti za prst. Samo za prst. Dovoljno da znaš da je čuo.';

  @override
  String get sceneFiveAskLineOutput =>
      '„Jesi li bila u redu?”\nUna te pogleda.\n„Kom redu?”\nNe znaš zašto ti je ta rečenica poznata.\nNe dolazi ako si bio u redu.\n„U crkvi. Na trgu. Gde su ljudi čekali.”\nStražar se ukoči.\nUna odmahne glavom.\n„Eleanor me nije pustila. Rekla je da deca ne treba da stoje tamo.”\nStražar šapne:\n„Laže.”\nAli ne zvuči sigurno.';

  @override
  String get sceneFiveAskLineContentsOutput =>
      '„Šta se delilo u redu?”\nStražar te gleda predugo.\n„Voda. Hleb. Blagoslov. Laži. Šta god ti je lakše da progutaš.”\n„Ko je bio tamo?”\n„Svi.”\nZatim pogleda dete.\n„Skoro svi.”\nUna tiho kaže:\n„Eleanor je rekla da ne idem.”\nStražarovo lice se iskrivi.\nNe od besa.\nOd sećanja.';

  @override
  String get sceneFiveMentionEleanorOutput =>
      '„Eleanor je bila dole.”\nStražar ne odgovori odmah.\nAli Una podigne glavu.\n„Videli ste je?”\nNe znaš da li je bolje reći istinu.\n„Jesam.”\nUna proguta suze koje nisu stigle da izađu.\n„Da li je...”\nNe završi pitanje.\nStražar završi umesto nje.\n„Mrtva je.”\nUna se skupi kao da je udarac stigao kasno.\nStražar ne gleda u nju dok govori.\n„Rekao sam joj da ne silazi. Rekao sam joj da više nema koga da leči dole.”\nZastane.\n„Nije slušala.”\nPrvi put, dok to kaže, ne zvuči besno. Zvuči kao čovek koji je već izgubio tu raspravu.\nUna šapne:\n„Pomagala mi je.”\nStražar pogleda njenu ruku, pa nož u svojoj.\n„Pomagala je svima.”\nOnda tiše:\n„I zato je i završila dole.”';

  @override
  String get sceneFiveShowThreadOutput =>
      'Vadiš konac sa tri čvora.\nUna ga odmah vidi.\n„Gde si to našao?”\nNe pita kao neko ko želi predmet. Pita kao neko ko se boji odgovora.\n„Bio je kod vidarice.”\nStražar pogleda konac i prvi put u njegovim očima vidiš nešto što nije strah.\nKrivicu.\n„Nosila ga je kad bi nekome obećala da neće odustati.”';

  @override
  String get sceneFiveShowThreadEleanorOutput =>
      'Vadiš konac sa tri čvora.\nUna ga odmah vidi.\n„Gde si to našao?”\nNe pita kao neko ko želi predmet. Pita kao neko ko se boji odgovora.\n„Bio je kod Eleanor.”\nStražar pogleda konac i prvi put u njegovim očima vidiš nešto što nije strah.\nKrivicu.\n„Nosila ga je kad bi nekome obećala da neće odustati.”';

  @override
  String get sceneFiveDrawKnifeOutput =>
      'Ruka ti ode ka nožu.\nNe potpuno tvoja odluka.\nStražar to vidi.\nNaravno da vidi. Ljudi koji su preživeli dovoljno dugo da nose oružje uvek vide ruke.\n„Nemoj”, kaže.\nNije molba.\nUpozorenje.\nUna prestaje da plače.';

  @override
  String get sceneFiveLowerKnifeOutput =>
      'Polako spuštaš nož. Ne dovoljno da ga zaboravi. Dovoljno da dete ponovo udahne.\nStražar ne spušta svoje sečivo, ali oči mu se pomere sa tvoje ruke na tvoje lice.\nRazgovor još nije mrtav.';

  @override
  String get sceneFiveThreatenGuardOutput =>
      '„Pomeri se od nje.”\nStražar pogleda tvoj nož.\nZatim tvoje lice.\nMožda u njemu vidi bolest. Možda vidi čoveka koji ne zna ko je.\nMožda vidi nešto gore - čoveka kome nedostaje razlog da stane.\n„Ubićeš me zbog deteta koje može ubiti selo?”\n„Možda.”\nReč izađe lakše nego što bi trebalo.\nStražar se pomeri pola koraka.\nNe zato što si ga ubedio. Zato što veruje da si dovoljno prazan da to uradiš.';

  @override
  String get sceneFiveAttackGuardOutput =>
      'Ne čekaš više.\nKreneš na njega.\nStražar reaguje brzo, ali umorno. Njegov prvi pokret je vojnički. Drugi je bolesnički.\nTu je razlika.\nHvataš ga za ruku sa nožem. Obojica udarate o zid. Bol ti preseče rame. On je slabiji nego što izgleda, ali ti nisi jak koliko želiš.\nUna vrišti.\nNa kraju stražar leži na podu, razoružan.\nŽiv.\nZa sada.';

  @override
  String get sceneFiveSpareGuardOutput =>
      'Mogao bi da ga dokrajčiš.\nOn to zna.\nUna to zna.\nUmesto toga, odgurneš nož dalje od njegove ruke.\n„Ne ustaj.”\nStražar ostaje na podu, dišući kroz zube.\nNa trenutak pomisliš da će se raspravljati. Onda pogleda Unu, nož, krv na svom rukavu, i nešto u njemu najzad izabere sramotu umesto dužnosti.\nOdvuče se unazad, podigne na noge i pobegne u hodnik bez oružja.\nOnda ostajete samo ti i Una.';

  @override
  String get sceneFiveKillGuardOutput =>
      'Ne trošiš reči na raspravu. Kreneš napred.\nSečivo ulazi glatko, uz onaj mučni, topli otpor koji podseća koliko je ljudsko telo zapravo mekano. Stražar ispusti kratak, prekinut uzdah, kao da je hteo nešto da te pita, a onda se sruši u slamu. Tvoja ruka je topla od njegove krvi.\nDok brišeš nož o košulju, shvataš da Una ne vrišti. Ne plače. To je ono što ti ledi krv. Sedi u uglu i gleda te sa potpunom prazninom u očima. Upravo je shvatila najgoru lekciju ovog mesta: spasitelj i dželat ovde imaju potpuno isto lice.';

  @override
  String get sceneFiveTakeWeaponOutput =>
      'Udarom noge odgurneš njegovo oružje od njega, zatim ga podigneš. Stražar ostaje na podu, savijen oko sopstvenog daha.\nNe ubijaš ga.\nNe pomažeš mu.\nOstavljaš ga sa dovoljno života da pamti da si mogao drugačije.\nRazume oblik tvoje milosti. Bez noža, bez vlasti, bez deteta kome može da preti.\nPodigne se nespretno i pobegne pre nego što se predomisliš.\nOnda ostajete samo ti i Una.';

  @override
  String get sceneFiveGivePotionOutput =>
      'Izvlačiš tamnu bočicu. Tečnost unutra je teška, neprozirna. Stražar istog momenta podiže sečivo, spreman na skok.\n„Šta je to? Šta joj to daješ?!”\n„Ne znam”, odgovaraš iskreno, dok ti prsti stežu hladno staklo.\nTo je najiskreniji odgovor koji imaš.\n„Možda lek. Možda otrov.”\nUna gleda u bočicu. U njenim očima nema straha od smrti, samo onaj bolesni, grozničavi sjaj dece koja su prerano videla kraj sveta. Nada. Naginje se napred i guta nekoliko kapi.\nPrve sekunde su tišina. Ništa. Onda dete počne hitno, duboko da kašlje. Stražar opsuje, zakorači da te probode, ali Una podiže ruku, boreći se za vazduh.\n„Čekaj... čekaj...”, kaže ona.\nKašalj se lomi, menja ton. Postaje plići. Manje oštar. Devojčica udahne jednom, pa drugi put, čistije nego ranije. Drhtavica koja joj je tresla ramena polako prestaje.\nGledaš u bočicu u svojoj ruci. Ono što je unutra očigledno ima moć nad ovim telom. Ali ta spoznaja ti ne donosi mir.';

  @override
  String get sceneFiveLetGuardKillChildOutput =>
      'Ne pomeraš se.\nTo je takođe izbor.\nSamo ne pravi zvuk dok se dešava.\nStražar čeka još jedan trenutak. Možda ti daje poslednju šansu da ga zaustaviš. Možda sebi daje poslednju šansu da odustane.\nOnda se nagne ka detetu.\nNe gledaš.\nAli čuješ dovoljno.\nKada se ispravi, lice mu je prazno.\n„Jedno dete”, kaže.\nNe znaš da li govori tebi, sebi ili Bogu.\n„Jedno dete ili celo selo tamo.”';

  @override
  String get sceneFiveHelpGuardOutput =>
      '„U pravu si.”\nReči izađu mirnije nego što si očekivao.\nStražar te pogleda kao da si mu upravo skinuo deo tereta sa ramena.\nUna odmah počne da odmahuje glavom.\n„Nisam bolesna.”\nNe gledaš je dugo.\nAko je pogledaš dovoljno dugo, možda će postati teže.\nStražar kaže:\n„Drži je.”\nI tada saznaš nešto o sebi: možeš.\nPosle toga stojite u tišini koja deluje skoro svečano.\n„To je bila milost”, kaže on.\nObojica znate da mu treba da se složiš.\n„To je bilo preživljavanje”, odgovaraš umesto toga.\nTo mu pomaže više. Milost traži čistu dušu. Preživljavanje traži samo da neko drugi još diše.\nKlimne jednom, i između vas prođe neko užasno bratstvo.';

  @override
  String get sceneFiveTakeChildAndRunOutput =>
      'Ne pokušavaš da ga ubediš.\nNe pokušavaš da pobediš.\nSamo biraš trenutak kada pogleda njenu ruku umesto tvoje.\nKreneš.\nHvataš Unu za rame i povlačiš je ka sebi. Stražar zamahne, ali kasni za pola daha.\nTo je sve što imaš.\nPola daha.\nDovoljno da prođeš pored njega.\nDovoljno da Una vrisne.\nDovoljno da oboje potrčite u hodnik bez plana.\nIza tebe stražar viče:\n„Vrati je! Ako pređe put, mrtvi će ići za njom!”';

  @override
  String get sceneFiveCalmGuardOutput =>
      'Stražar polako spušta nož.\nNe potpuno.\nAli dovoljno da Una prvi put udahne do kraja.\n„Ne mogu da je pustim”, kaže.\n„Možeš da je održiš živom”, odgovaraš.\nTo nije isto što i sloboda. Večeras je dovoljno.\nOn gleda Eleanorinu mast u tvojoj ruci. Zatim Uninu ogrebotinu. Zatim vrata donje sobe iz kojih si došao.\n„Ti si bio dole”, kaže.\n„Jesam.”\n„I izašao si.”\nDugo gleda Unu, kao da ponovo vidi dete, a ne presudu.\n„Odvešću je u zadnje skladište”, kaže. „Bez gomile. Bez reda. Bez sveštenika sa čistim rukama. Ako joj bude gore, znaću. Ako ne bude... pamtiću ovaj minut do kraja života.”\nUna mu ne oprašta. Ne još. Ali prestaje da se skuplja od noža.';

  @override
  String get sceneFiveGuardKillsYouOutput =>
      'Kreneš prerano.\nStražar je danima u strahu. Strah je brži od milosti.\nNjegov nož pronalazi slabo mesto ispod tvojih rebara pre nego što tvoja ruka dovrši obećanje. Hodnik se savija prema unutra. Una vrisne jednom, veoma daleko.\nKamen ti poleti u susret. Hladan vazduh. Miris slame. Onda nestane i to.';

  @override
  String get sceneFiveTakeChildAndRunFailedOutput =>
      'Zgrabiš Unu i potrčiš.\nTri koraka gotovo uspeva.\nOnda ti se ranjeni bok otvori vrelinom, a noga izda pod tobom. Stražar te stiže pre nego što hodnik postane bekstvo. Njegovo sečivo pada jednom, tvrdo i sigurno.\nMrak se zatvara pre nego što Unin vrisak uspe da postane ime. Više se ne otvara.';

  @override
  String get sceneFiveDuelGuardOutput =>
      'Ovog puta telo te sluša.\nNapitak drži zidove mirnim. Zavoj drži bok zatvorenim. Nož u tvojoj ruci je ružan, kratak, dovoljan.\nStražar napada kao čovek koji je već uradio neoprostivo i ne može da podnese svedoka. Srećete se u uskom prolazu. Čelik hvata čelik. Rame udara u kamen. Bol se otvara belo i vrelo, ali ostaješ na nogama.\nKada se završi, on je na podu i ne ustaje. Dete je već mrtvo. Pobeda nema čisto mesto na koje bi stala.';

  @override
  String get sceneFiveCalmGuardFailedOutput =>
      'Pokušavaš rečima da usporiš sobu.\n„Slušaj me. Razmisli. Ona je dete.”\nJedan otkucaj srca stražar zaista sluša. Zato je gore. Vidiš čoveka u njemu kako pruža ruku ka svetu kakav je nekada bio.\nOnda Una zakašlje.\nSamo jednom.\nStražar puca.\nDok ti kreneš, odluka je već prešla prostor između njih. Kada se okrene ka tebi, nož je crven, a lice mu je uništeno.\n„Trebalo je da me zaustaviš”, kaže.\nOnda mu se oči izoštre.\n„Sada moram i tebe.”';

  @override
  String get sceneFiveManipulateGuardOutput =>
      'Pogledaš krv na njegovom rukavu, zatim drhtaj u vilici.\n„Već je u tebi”, kažeš.\nStražar se ukoči.\n„Dodirnuo si je. Disao si pored nje. Stajao si u redu sa ostalima, zar ne?”\nNe kaže ništa. To je dovoljno.\nSpuštaš glas dok skoro ne zvuči blago.\n„Ako izađeš napolje, nosiš je sa sobom. Ako živiš, postaješ ono zbog čega si je ubio.”\nStražar gleda sopstvene ruke. Ono što ga je držalo uspravno popušta. Okreće nož ka sebi pre nego što ga hrabrost napusti.\nPreživljavaš jer si razumeo koji je strah veći.';

  @override
  String get sceneFiveTradeLootOutput =>
      'Otvoriš šaku i ponudiš ono malo što su mrtvi ostavili.\n„Uzmi. Pusti me da izađem. Reci sebi da nikada nisam bio ovde.”\nStražar gleda u platu sa gađenjem, pa glađu, pa umorom.\n„Idi”, kaže. „Pre nego što se setim kakav čovek treba da budem.”\nIza njega hodnik je previše tih. Neke trampe te ostave živim, ali ipak koštaju previše.';

  @override
  String get sceneFiveAskUnaWhereToGoOutput =>
      '„Gde ti je Eleanor rekla da ideš?”\nUna obriše lice nadlanicom. Primeti mrlje i opet sakrije ruku.\n„Ka staroj vodenici”, kaže. „Prati suvi potok dok se kamen ne razdvoji, pa desno. Eleanor je rekla da tamo još ima ljudi koji pitaju pre nego što ubiju. Iza vodenice put ide naniže, ka Dolini.”\nTo nije uteha. To je pravac.';

  @override
  String get sceneFiveTravelWithUnaOutput =>
      '„Pođi sa mnom.”\nUna te proučava kao vrata koja se mogu zaključati sa obe strane.\n„Ti ne znaš gde ideš”, kaže.\n„Ne.”\nPosle trenutka ipak ustaje.\nSitni prsti hvataju ivicu tvog rukava, ne tvoju ruku. Poverenje, ali još ne toplina. Zajedno napuštate donji hodnik.';

  @override
  String get sceneFiveLeaveUnaBehindOutput =>
      'Čučneš da ne mora da gleda gore u još jednu naoružanu odraslu osobu.\n„Idi ka suvom potoku. Ne izlazi na put. Ako te neko pita, Eleanor te poslala.”\nUna čeka nastavak. Nastavka nema.\n„Ostavljaš me?”\nOdgovor je pretežak da bi se obukao u dobrotu.\n„Da.”\nKlimne jednom, sa užasnom dečijom vežbom prihvatanja onoga što ne bi smelo da se prihvati, i sklizne u mrak sama.';

  @override
  String get sceneFiveAskGuardWhereToGoOutput =>
      '„Šta je napolju?”\nStražar pređe drhtavom rukom preko usta.\n„Put se nadgleda. Trg je gori. Ako ti je ostalo pameti, idi suvim potokom iza kožare. Kad se kamen razdvoji, drži se desno. Stara vodenica je sigurnija. Ne sigurna. Sigurnija. Iza nje se zemlja spušta ka Dolini.”\nIzvuče mali kožni znak sa pojasa.\n„Pokaži ovo pre nego što progovoriš. Možda ti kupi tri udaha.”';

  @override
  String get sceneFiveAskGuardWhereToGoChildDeadOutput =>
      '„Šta je napolju?”\nStražar pogleda ka telu i odgovori jer je lakše govoriti nego gledati.\n„Put se nadgleda. Trg je gori. Idi suvim potokom iza kožare. Kod razdvajanja desno. Stara vodenica ako hoćeš ljude koji se još pretvaraju da pravila nešto znače. Iza nje počinje put ka Dolini.”\nBaci ti seoski znak.\n„Uzmi. Ne želim da me išta iz ovog mesta dodiruje.”';

  @override
  String get sceneFiveLeaveUnaWithGuardOutput =>
      'Ostavljaš Unu sa jedinim čovekom ovde koji još želi da bude odgovoran za ono što sledi.\nStražar pomera ruku sa nožem daleko od nje pre nego što klekne.\n„Neću te dirati”, kaže joj. „Ne osim ako sama tražiš.”\nUna ne odgovara.\nZakoračiš u hladniji hodnik sam, noseći pravac, sumnju i zvuk deteta koje odlučuje da li preživljavanje sme da ima svedoke.';

  @override
  String get sceneFiveLeaveAloneOutput =>
      'Ovde više nema ničega što se može popraviti stajanjem u mestu.\nKrećeš putem koji su živi pomenuli, a mrtvi nisu mogli. Iza tebe donja soba, stražar i dete postaju jedna ista težina u mraku.\nNapred čeka suvi potok.';

  @override
  String get mpTravelTitle => 'Putovanje - Odlazak iz sela';

  @override
  String get mpTravelBody =>
      'Selo se iza tebe raspada u delovima: linija krovova, mrtav fenjer, poslednji kiseli miris dima i bolesne slame.\nPrvi put otkad si se probudio, nijedna vrata te ne drže u mestu.\nTo ne znači da je svet otvoren. Samo je veći.\nSuvi potok daje ti jedan koristan pravac: prvo stara vodenica. Iza nje čeka Dolina, a iza Doline, ako put izdrži, veća varoš sa pravim ulicama.';

  @override
  String get mpTravelChoiceMainRoad => 'Kreni glavnim putem';

  @override
  String get mpTravelChoiceDryCreek => 'Kreni suvim potokom';

  @override
  String get mpTravelChoiceOldMill => 'Idi ka staroj vodenici';

  @override
  String get mpTravelChoiceValley => 'Idi ka Dolini';

  @override
  String get mpTravelMainRoadOutput =>
      'Biraš put jer putevi obećavaju smisao: tragove točkova, stare međaše, ideju da su ljudi nekada očekivali da negde stignu.\nTo je i najlakše mesto za nadgledanje.\nSvaki korak deluje vidljivo.';

  @override
  String get mpTravelDryCreekOutput =>
      'Silaziš sa puta i pratiš korito suvog potoka. Kamenje se pomera pod čizmama. Koreni trnja grebu ti članke.\nNijedna kola ne bi prošla ovuda. Nijedna gomila ne bi izabrala ovaj pravac.\nTo je prva milost koju ti je ovo mesto ponudilo.';

  @override
  String get mpTravelOldMillOutput =>
      'Skrećeš ka staroj vodenici jer više nema smisla da se put rasipa na možda. Ako su stražar ili Una rekli istinu, tamo još ima ljudi koji postavljaju pitanja pre nego što ubiju strance.\nNije mnogo.\nVečeras je skoro civilizacija.\nPosle vodenice staza se sužava ka Dolini. Iza Doline bi trebalo da postoji veća varoš, skoro mali grad, sa zidovima, trgovinom i dovoljno buke da jedan stranac nestane.';

  @override
  String get mpTravelValleyOutput =>
      'Krećeš putem koji se spušta ka Dolini.\nMožda je opasnost sa imenom bolja od opasnosti bez njega.\nA možda si samo umoran od slušanja ljudi koji su preživeli tako što su se plašili svega.';

  @override
  String get sceneSixTitle => 'Scena 6 - Stara vodenica';

  @override
  String get sceneSixBodyWithUna =>
      'Suvi potok vodi te iz sela kao stari ožiljak.\nVode više nema. Samo bledo kamenje, ispucalo blato i tanke trave koje su naučile da žive bez milosti. Što dalje hodaš, selo iza tebe postaje tiše. Ne bezbednije. Samo dalje.\nOnda vidiš vodenicu.\nStoji nakrivljena na ivici korita, napola utonula u zemlju, sa velikim drvenim točkom zaleđenim u mestu. Mahovina raste između dasaka. Jedno krilo se otkinulo i visi kao pocepano krilo ptice. Cela građevina naginje se ka vodi koje više nema, kao da još sluša zvuk koji je zaboravila.\nIz unutrašnjosti dolazi miris.\nNe trulež.\nBrašno.\nStaro žito. Vlažno drvo. Gorke trave koje se suše negde u mraku.\nUna zastaje pored tebe. Ruka joj je vrela kada ti okrzne rukav.\n„Ne sviđa mi se ovo mesto”, šapuće.\nPre nego što odgovoriš, glas se javi sa vrata vodenice.\n„I ne treba.”\nStarica stoji na pragu sa kratkim lukom u ruci. Još ga ne uperi u tebe. To ga čini gotovo gorim. Kosa joj je seda i vezana crnim koncem. Oko vrata joj visi mala koštana amajlija, uglačana godinama nervoznih prstiju. Oči joj prelaze sa tvog lica na tvoje ruke, pa na dete.\nZatim nazad na tvoje lice.\nStarica se ukoči.\n„Ne”, kaže tiho.\nLuk se spusti za prst.\nČekaš.\nGleda te kao da joj je tvoje lice otvorilo staru ranu.\n„Ti si mrtav.”';

  @override
  String get sceneSixBodyAlone =>
      'Suvi potok vodi te iz sela kao stari ožiljak.\nVode više nema. Samo bledo kamenje, ispucalo blato i tanke trave koje su naučile da žive bez milosti. Što dalje hodaš, selo iza tebe postaje tiše. Ne bezbednije. Samo dalje.\nOnda vidiš vodenicu.\nStoji nakrivljena na ivici korita, napola utonula u zemlju, sa velikim drvenim točkom zaleđenim u mestu. Mahovina raste između dasaka. Jedno krilo se otkinulo i visi kao pocepano krilo ptice. Cela građevina naginje se ka vodi koje više nema, kao da još sluša zvuk koji je zaboravila.\nIz unutrašnjosti dolazi miris.\nNe trulež.\nBrašno.\nStaro žito. Vlažno drvo. Gorke trave koje se suše negde u mraku.\nVodenica posmatra prazno korito kao strpljivi grabljivac.\nPrilaziš sam.\nPre nego što stigneš do vrata, glas preseče tišinu.\n„I ne treba.”\nStarica stoji na pragu sa kratkim lukom u ruci. Još ga ne uperi u tebe. To ga čini gotovo gorim. Kosa joj je seda i vezana crnim koncem. Oko vrata joj visi mala koštana amajlija, uglačana godinama nervoznih prstiju.\nOči joj pažljivo prelaze preko tebe.\nTvoje lice.\nTvoje ruke.\nPut iza tebe.\nZatim nazad na tvoje lice.\nStarica se ukoči.\n„Ne”, kaže tiho.\nLuk se spusti za prst.\nČekaš.\nGleda te kao da joj je tvoje lice otvorilo staru ranu.\n„Ti si mrtav.”';

  @override
  String get sceneSixChoiceReassureUna => 'Umiri Unu';

  @override
  String get sceneSixChoiceHeardThatToday => '„To sam već čuo danas.”';

  @override
  String get sceneSixChoiceAskFearMemory =>
      '„Čega se tačno plašiš da ću se setiti?”';

  @override
  String get sceneSixChoiceWhoAreYou => '„Ko si ti?”';

  @override
  String get sceneSixChoiceKnewEleanor => '„Poznavala si Eleanor?”';

  @override
  String get sceneSixChoiceShowThread => 'Pokaži Mari konac sa tri čvora';

  @override
  String get sceneSixChoiceAskAboutSelf => '„Šta znaš o meni?”';

  @override
  String get sceneSixChoiceWhySaveMe => '„Zašto bi to uradila?”';

  @override
  String get sceneSixChoiceAskSickness => 'Pitaj za bolest';

  @override
  String get sceneSixChoiceSheChoseAnotherPath => '„Izabrala je drugi put.”';

  @override
  String get sceneSixChoiceHelpMeHelpHer =>
      '„Pomozi meni, i možda još mogu pomoći njoj.”';

  @override
  String get sceneSixChoiceEnterMill => 'Uđi u vodenicu';

  @override
  String get sceneSixChoiceExitMill => 'Vrati se napolje';

  @override
  String get sceneSixChoiceKillRatWithKnife => 'Ubij ogromnog pacova nožem';

  @override
  String get sceneSixChoiceKillRatUnarmed =>
      'Ubij ogromnog pacova golim rukama';

  @override
  String get sceneSixChoiceAskSoundBelow => 'Pitaj za zvuk ispod poda';

  @override
  String get sceneSixChoiceAskForestWarning => 'Pitaj šta čeka iza vodenice';

  @override
  String get sceneSixChoiceTakeFeverbark => 'Odseci groznokoru ispod točka';

  @override
  String get sceneSixChoiceTakeSilverYarrow =>
      'Sakupi srebrni stolisnik kod ustave';

  @override
  String get sceneSixChoiceBoilCleanCloth =>
      'Prokuvaj čistu tkaninu u gorkoj vodi';

  @override
  String get sceneSixChoicePrepareRemedy => 'Pripremi lek od gorke vode';

  @override
  String get sceneSixChoiceFollowForestPath =>
      'Prati Eleanorin put iza vodenice';

  @override
  String get sceneSixChoiceBackAwayFromBear => 'Polako se udalji od medveda';

  @override
  String get sceneSixChoiceDriveOffBear => 'Izvuci nož i oteraj medveda';

  @override
  String get sceneSixChoiceInspectCaveMouth =>
      'Pregledaj skriveni otvor pećine';

  @override
  String get sceneSixChoiceEnterCave => 'Uđi u pećinu';

  @override
  String get sceneSixChoiceOpenCaveCache => 'Otvori nabrekli sanduk';

  @override
  String get sceneSixChoiceLeaveForValley => 'Nastavi iz pećine ka Dolini';

  @override
  String get sceneSixReassureUnaOutput =>
      'Spuštaš glas pre nego što starica preuzme trenutak.\n„Ostani blizu. Neću te ostaviti ovde.”\nUna ne odgovara, ali opet pronalazi tvoj rukav i drži ga sa više namere nego straha.';

  @override
  String get sceneSixHeardThatTodayOutput =>
      'Žena se ne nasmeši.\n„Onda su ljudi postali hrabriji sa istinom.”\nOči joj se suze.\n„Ne sećaš me se.”\nTo nije pitanje.\nNe kažeš ništa.\nPljune u stranu, ali ne od besa. Od straha.\n„Naravno da se ne sećaš.”';

  @override
  String get sceneSixFearMemoryUnlockedOutput =>
      'Nešto u njenoj reakciji ne valja.\nNe plaši se onoga što jesi.\nPlaši se onoga čega bi mogao da se setiš.';

  @override
  String get sceneSixAskFearMemoryOutput =>
      'Marina vilica se stegne.\n„Istog onog zbog čega te je Eleanor dovukla ovde polumrtvog i molila me da te sakrijem. Istog onog zbog čega su ljudi sa crkvenim oznakama tri noći pretraživali potok.”\nPogleda ka vodenici.\n„Sećanje nije milost. Ne tvoje.”';

  @override
  String get sceneSixWhoAreYouOutput =>
      '„Mara”, kaže. „Udovica vodenice. Čuvar vrata za koja niko ne priznaje da postoje.”\nPonovo podiže luk, ali ruka joj je izgubila deo sigurnosti.\n„A tebe su već jednom doveli ovde. Noću. Umotanog u plašt. Krvario si kroz njega.”\nNešto ti se stegne iza očiju.\nNe sećanje.\nOblik sećanja.\n„Ko me je doveo?”\nMarina usta otvrdnu.\n„Eleanor.”';

  @override
  String get sceneSixMaraAsksWhereUnaOutput =>
      'Tek tada Mara pogleda praznu stazu iza tebe. Ne kao neko ko očekuje društvo. Kao neko ko broji ko nedostaje.\n„A gde je Una?”\nIme deteta u njenim ustima zaustavi tvoje sledeće pitanje.\n„Eleanor joj je rekla da dođe do vodenice ako počne groznica. Trebalo je da bude sa tobom.”\nLuk se ne podigne, ali joj se prsti stegnu oko njega.\n„Gde je dete?”';

  @override
  String get sceneSixKnewEleanorOutput =>
      'Na to ime Marino lice se promeni.\nNa trenutak nije žena sa lukom. Samo je stara.\n„Poznavala?” kaže Mara. „Ta žena mi je dvaput u jednoj zimi nogom otvorila vrata, ukrala poslednji čist zavoj, nazvala moju supu odvratnom, pa se tri dana kasnije vratila sa solju jer je rekla da krivica ima bolji ukus kad je začinjena.”\nMara ponovo pogleda tvoju odeću.\n„Ako te je Eleanor poslala ovde, imala je razlog.”\n„Mrtva je”, kažeš.\nMara zatvori oči.\nSamo jednom.\nKada ih otvori, tvrđe su.\n„Onda je imala razlog i nije imala vremena.”';

  @override
  String get sceneSixUnaFeverOutput =>
      'Una se zaljulja.\nPrvo pomisliš da se samo spotakla o labav kamen. Onda joj kolena popuste.\nHvataš je pre nego što udari o zemlju. Koža joj gori.\nMara iskorači tako brzo da joj luk skoro ispadne iz ruke.\n„Spusti je. Polako.”\nUna pokuša da progovori, ali umesto toga zakašlje. Zvuk je sitan i mokar. Prestar za dete.\nMara joj zasuče rukav, prouči umrljani zglob, pa palcem pritisne kožu ispod donje usne.\n„Usne joj još nisu pocrnele”, kaže. „To znači da još imamo vremena. Ne mnogo.”\n„Možeš li da joj pomogneš?”\nMara pogleda ka vodenici, pa ka suvom potoku.\n„Mogu da oborim groznicu večeras. Za ostalo će trebati dani.”\nPokazuje iza vodenice.\n„Groznokora ispod starog točka. Srebrni stolisnik kod slomljene ustave. Čista tkanina kuvana u gorkoj vodi. Ako imaš Eleanorin konac, drži ga blizu.”';

  @override
  String get sceneSixShowThreadOutput =>
      'Izvadiš konac.\nMara zadrži dah pre nego što uspe to da sakrije.\n„Gde si to našao?”\n„Eleanor ga je imala.”\nMara ga ne uzima. Samo gleda.\n„Tri čvora”, kaže. „Jedan za telo. Jedan za krv. Jedan za ime.”\nPogledaš je.\n„Koje ime?”\nMara podigne oči ka tvojima.\n„Ono koje su ti uzeli.”\nTišina posle toga teža je od vodenice.';

  @override
  String get sceneSixAskAboutSelfOutput =>
      'Mara se jednom nasmeje.\nNije to blag zvuk.\n„Znam dovoljno da se plašim.”\n„To nije odgovor.”\n„Ne. To je jedini odgovor koji me je održao u životu.”\nNagne se bliže.\n„Slušaj me pažljivo. Eleanor nije vukla strance kroz zimsko blato. Nije krila umiruće ljude u mojoj vodenici. I nije molila.”\nNešto hladno ti prođe kroz grudi.\n„Molila je za tebe.”';

  @override
  String get sceneSixFragmentedMemoryOutput =>
      'Primoraš sebe da se uhvatiš za taj osećaj.\nNa delić sekunde:\nKrv.\nSneg.\nFenjer.\nŽena koja viče tvoje ime.\nOnda nestane.\nDobijeno: fragmentirano sećanje.';

  @override
  String get sceneSixWhySaveMeOutput =>
      'Mara pogleda ka Uni, ili ka praznom putu gde je dete trebalo da bude.\n„Zato što su neki ljudi dovoljno glupi da veruju da se duša može spasiti nakon što ju je svet već potrošio.”\nZatim tiše:\n„I zato što si znao gde je bolest počela.”';

  @override
  String get sceneSixAskSicknessOutput =>
      'Mara pokaže kroz otvorena vrata. Na dalekom zidu vodenice neko je ugrebao reči u drvo.\nNE PIJ ONO ŠTO JE BLAGOSLOVLJENO.\n„Selo je mislilo da će ih crkvena voda zaštititi”, kaže. „Ljudi su donosili boce. Zdele. Deca su je hvatala šakama.”\nSećaš se tkanine odozdo.\nNije bunar.\nNije vazduh.\nPočinje tamo gde ljudi dolaze čisti.';

  @override
  String get sceneSixSicknessHighAwarenessOutput =>
      'Primećuješ novije ogrebotine ispod upozorenja.\nNeko je pokušao da izbriše ime.\nOstalo je samo nekoliko slova.\n„...REN”\nMara primeti da zuriš.\nIzraz joj potamni.\n„Eleanor je došla do istog zaključka.”\n„I onda?”\n„Onda se vratila.”\n„Po šta?”\nMara te pogleda.\n„Po tebe.”';

  @override
  String get sceneSixSheChoseAnotherPathOutput =>
      '„Izabrala je drugi put.”\nMarina vilica se stegne.\n„Deca ne biraju puteve”, kaže. „Odrasli ne uspeju da ih sačuvaju.”\nReči padnu teže nego što bi trebalo. Luk joj se spusti, ali ne sasvim.\n„Ako si došao da saznaš šta lovi ljude na ovim putevima, pitaj. Ali nemoj ono što se desilo tom detetu nazivati izborom.”';

  @override
  String get sceneSixMissingUnaGuiltUnlockedOutput =>
      'Ovog puta pustiš krivicu da dobije ime.\n„Trebalo je da ostanem sa njom.”\nMara posle dugog trenutka spusti luk, ali lice joj ne omekša.\n„Ako još diše, groznica će je naći do mraka. Seti se toga pre nego što te put nauči koliko je lako postati praktičan.”';

  @override
  String get sceneSixHelpMeHelpHerOutput =>
      '„Pomozi meni, možda još mogu pomoći njoj.”\nMarine oči se izoštre.\n„Eto. To je zvučalo kao neko koga bi Eleanor mrzela.”\nOdmeri tebe, pa praznu stazu.\n„Ali Eleanor ti je ipak pomogla. Ako Una još diše, možda i dalje vredi saznati šta je razbolelo ovo mesto. Pitaj ono zbog čega si došao.”';

  @override
  String get sceneSixEnterMillOutput =>
      'Mara zastane na pragu i okrene se da nadgleda put. Ulaziš sam.\nVodenica je iznutra veća nego što je izgledala spolja. Grede nestaju u senci sivoj od brašna. Mlinski kamen stoji rascepljen nasred poda, okružen krugom pepela.\nDžak pored starog točka se pomeri.\nNešto ga pocepa iznutra i padne na daske: pacov gotovo velik kao mladi pas, bez dlake duž kičme, žutih zuba mokrih od kaše od žita. Ne beži. Ovo mesto ga je previše dobro hranilo da bi poznavao strah.';

  @override
  String get sceneSixEnterMillWithUnaOutput =>
      'Mara klekne pored Une napolju i rukom ti pokaže da uđeš.\n„Nađi ono što nam treba. Ja ću je održati da diše.”\nUlaziš sam.\nVodenica je iznutra veća nego što je izgledala sa puta. Grede nestaju u senci sivoj od brašna. Mlinski kamen stoji rascepljen nasred poda, okružen krugom pepela.\nDžak pored starog točka se pomeri.\nNešto ga pocepa iznutra i padne na daske: pacov gotovo velik kao mladi pas, bez dlake duž kičme, žutih zuba mokrih od kaše od žita. Ne beži. Ovo mesto ga je previše dobro hranilo da bi poznavao strah.';

  @override
  String get sceneSixReenterMillOutput =>
      'Ponovo zakoračiš u mrak gust od brašna. Mara ostaje napolju. Vodenica se nije promenila dok te nije bilo, ali daske odgovaraju na tvoju težinu kao da te pamte.';

  @override
  String get sceneSixKillRatWithKnifeOutput =>
      'Pacov se baci na tebe pre nego što izvučeš nož do kraja. Težinom ti udari u cevanicu, a zubi zagrebu kožu čizme. Prikucaš ga uz slomljeni kamen i zariješ sečivo jednom, pa opet.\nUmire nevoljno. Krv i mokro brašno pretvaraju se u bledu kašu ispod njega. Ujed je plitak, ali peče.';

  @override
  String get sceneSixKillRatUnarmedOutput =>
      'Pacov te udari nisko i brzo. Bez sečiva, hvataš ga iza lobanje dok ti kandže paraju podlaktice. Zubi prolaze kroz rukav i ulaze u meso.\nRazbijaš ga o mlinski kamen dok ne prestane da se pomera. Do tada su ti šake klizave, ruke iskidane, a svaki otkucaj srca gura vatru kroz ujed.';

  @override
  String get sceneSixExitMillOutput =>
      'Povučeš se kroz vrata na hladan vazduh. Mara pogleda krv na tebi, pa tamu iza tebe. Ne postavlja pitanje. Ako je pacov još živ, čuješ ga kako se kreće među džakovima.';

  @override
  String get sceneSixAskSoundBelowOutput =>
      'Lice starice postane nečitljivo.\n„Vodenica je šezdeset godina mlela žito”, kaže. „Onda je selo promenilo šta želi da melje.”\n„Šta to znači?”\n„Znači da su ljudi gladni na više načina.”\nStruganje se ponovi.\nBliže.';

  @override
  String get sceneSixSoundHighAwarenessOutput =>
      'Shvataš da zvuk prati tvoje disanje.\nTačno.\nMara primeti tvoj izraz.\nPrvi put izgleda uplašeno.\nGurne ti ključ u ruku.\n„Idi. I ako točak počne da se okreće, trči pre nego što shvatiš zašto.”';

  @override
  String get sceneSixAskForestWarningOutput =>
      '„Šta čeka iza vodenice?”\nMara sasluša pitanje kao da ono ima korake.\n„Šuma koja pamti da je nekad bila veća”, kaže. „Kamen stariji od puta. Mala pećina u kojoj su krijumčari prvo krili brašno, posle ljude, a na kraju stvari koje poštena ruka nije htela blizu ognjišta.”\nStegne konac oko zgloba.\n„Ako se šiblje utiša, nemoj biti hrabar. Budi negde drugde.”';

  @override
  String get sceneSixTakeFeverbarkOutput =>
      'Stari točak se ne pomeri kada staneš ispod njega.\nTo te skoro razočara.\nGroznokora raste u mokrom rascepu između točka i kamena, bleda pod korom i topla tamo gde je nož otvori. Miris je dovoljno oštar da ti natera suze na oči.\nIspod dasaka nešto jednom zastruže.\nNije blizu.\nNije dovoljno daleko.\nSečeš samo onoliko koliko je Mara tražila.';

  @override
  String get sceneSixTakeSilverYarrowOutput =>
      'Slomljena ustava leži iza vodenice, napola zatrpana trskom i crnim blatom.\nSrebrni stolisnik raste tamo gde se voda nekad razdvajala. Listovi su tanki kao riblje kosti, svetli čak i pod prljavštinom. Kada ga izvučeš, korenje izađe crveno.\nPogledaš ka suvom koritu.\nNa trenutak skoro čuješ vodu kako se pomera.\nOnda je to samo vetar.';

  @override
  String get sceneSixBoilCleanClothOutput =>
      'U fioci koju je Mara opisala nalaziš traku platna i pocrneli gvozdeni lonac. Gorka voda potamni dok ključa. Ne smeđa. Ne crna. Nešto između, kao stara modrica ispod kože.\nDržiš tkaninu ispod površine dok ti para ne natera suze na oči. Kada je podigneš, čista je na način koji ne deluje nevino.';

  @override
  String get sceneSixPrepareRemedyOutput =>
      'Napolju Mara drobi groznokoru poleđinom kašike, stolisnik cepa prstima, pa oboje uvija u prokuvanu tkaninu.\nSpušta zavežljaj u gorku vodu. Para miriše na koru, metal i kišu zarobljenu u zatvorenoj sobi.\nUna otvori oči kada joj činija priđe ustima. Pomažeš joj da pije. Zakašlje dvaput, a onda joj disanje nađe sporiji ritam. Groznica se povlači.\n„Lek deluje”, kaže Mara. „Još nije sasvim ozdravila, ali hoće. Trebaju mi tri dana da izvučem ostatak bolesti iz njene krvi.”\nMara joj navuče ćebe preko ramena, pa te pogleda pravo u oči.\n„Ja ću se starati o njoj. Izlečiću je do kraja, makar mi to bilo poslednje što ću učiniti. Ti si je doveo dovde. Pusti mene da je vodim ostatak puta.”\nČučneš pored Une. Njeni prsti poslednji put pronađu tvoj rukav.\n„Ti odlaziš?”\n„Moram.”\nProguta knedlu, pa klimne s više hrabrosti nego što bi ijednom detetu smelo da zatreba.\n„Onda zbogom.”\n„Zbogom, Una.”\nPrsti joj puste tvoj rukav. Mara je privuče pod ćebe. Kada ustaneš, znaš da Una neće nastaviti putem sa tobom. Znaš i da više nije sama i da je, ostavljajući je ovde, nisi napustio.';

  @override
  String get sceneSixFollowForestPathOutput =>
      'Iza vodenice pronalaziš stazu koju je Mara opisala. Čim se mokro šiblje zatvori za tobom, njen glas i vodenica nestanu zajedno.\nŠuma je gusta na pogrešan način. Grane vise prenisko. Korenje se pruža kroz blato kao vene. Onda ptice utihnu.\nMedved izađe iza oborene jove. Star, širok, bez jednog uha. Blato mu je potamnelo njušku. Podigne se tek toliko da ti pokaže šta bi trčanje izazvalo, pa se spusti na sve četiri i zakrči stazu.';

  @override
  String get sceneSixBackAwayFromBearOutput =>
      'Spuštaš pogled i prepuštaš medvedu stazu, jedan pažljiv korak za drugim. Prati te nekoliko koraka, dišući dovoljno teško da pomera mokro lišće.\nNe trčiš. Na kraju skrene ka potoku, a šuma ponovo počne da proizvodi sitne zvuke. Kada zaobiđeš mesto, uspravan kamen te čeka iza jove.';

  @override
  String get sceneSixDriveOffBearOutput =>
      'Izvučeš nož i udariš njegovom kičmom o uspravan kamen. Metal zazvoni kroz drveće.\nMedved ipak jurne. Ostaješ dok mu dah ne stigne do tvog lica, zatim zasečeš meki vrh njuške i bacaš se u stranu. Šapa ti zakači rame kao grana u padu.\nMedved rikne, više iznenađen nego ranjen, i protutnji kroz šiblje. Ostaješ na nogama. Jedva. Iza pokidanih grana čeka uspravan kamen.';

  @override
  String get sceneSixInspectCaveMouthOutput =>
      'Iza uspravnog kamena korenje pravi senku preduboku za popodne.\nSagneš se i pronađeš otvor.\nNe pećinu za pesme.\nUsko grlo zemlje, mokrog kamena i hladnog vazduha koji diše napolje.\nPocepana traka sive tkanine visi sa korena. Na njoj, izbledelem ugljenom: krug presečen linijom.\nIsti oblik. Ili dovoljno sličan da ti se stomak stegne.\nUzimaš tkaninu, jer je ostaviti deluje opasnije.';

  @override
  String get sceneSixEnterCaveOutput =>
      'Pećina ti grebe ramena dok ulaziš.\nUnutra ima dovoljno mesta da se saviješ, ne dovoljno da zaboraviš težinu zemlje iznad glave. Čađ mrlja jedan zid. Neko je nekad ovde palio vatru, ne zbog toplote. Zbog čekanja.\nU uglu stoji nabrekli drveni sanduk. Metalne ivice pozelenile su od starosti. Na poklopcu je isti znak kruga i linije.\nGlava te zaboli pre nego što se setiš da ga prepoznaješ.';

  @override
  String get sceneSixOpenCaveCacheCleanOutput =>
      'Žica pronađe staru bravu kao da je već bila ovde.\nKlik je sitan.\nU pećini zvuči konačno.\nUnutra nema blaga. Samo stvari ostavljene za dan kada nema boljih izbora: kratak zarđali mač, ružan kožno-gvozdeni oklop i novčić bez kraljevog lica.\nSamo presečeni krug.\nKada ga uzmeš, hladnoća predugo ostaje u dlanu.';

  @override
  String get sceneSixOpenCaveCacheForcedOutput =>
      'Brava te odbija, pa nateraš drvo da odgovori umesto nje.\nPukne dovoljno glasno da pećina zadrži dah.\nUnutra nema blaga. Samo stvari ostavljene za dan kada nema boljih izbora: kratak zarđali mač, ružan kožno-gvozdeni oklop i novčić bez kraljevog lica.\nSamo presečeni krug.\nMožda si polomio sanduk. Nisi polomio ono što je čekalo unutra.';

  @override
  String get sceneSixLeaveForValleyOutput =>
      'Iza pećine, šumska staza se odvaja od vodenice i spaja sa putem koji se spušta ka Dolini. Drveće se proređuje. Pod čizmama se ponovo pojavljuju tragovi točkova. Ispred tebe, tamo gde put ponovo počinje da pamti ljude, u sumraku čekaju svetla drumske krčme.';

  @override
  String get sceneSevenTitle => 'Scena 7 - Krčma kraj puta';

  @override
  String get sceneSevenBody =>
      'Krčma te čeka tamo gde put od vodenice ponovo počinje da pamti ljude.\nNije velika. Nizak krov, grede potamnele od dima, kapci nabrekli od kiše. Napolju se dvoja kola krive u blatu. Unutra te toplota pritisne pre nego dobrodošlica.\nNiko ne prestaje da priča kada uđeš.\nTo je skoro olakšanje.\nKod šanka, trojica muškaraca u prljavim putnim kaputima zarobila su krčmaricu između smeha i posla. Jedan joj stalno pomera čaše tik izvan domašaja. Drugi baca bakarne novčiće u prosuto pivo i govori joj da klekne ako hoće platu. Treći posmatra sobu i smeši se samo kada neko skrene pogled.\nKrčmaričino lice mirno je onako kako je pesnica mirna kada je stegnuta.\nIza ognjišta, žena u crvenom šalu sedi sama. Našminkane oči. Umorne ruke. Ona vrata posmatra pažljivije nego što iko posmatra tebe.';

  @override
  String get sceneSevenChoiceDefendTavernkeeper => 'Stani u odbranu krčmarice';

  @override
  String get sceneSevenChoiceStayNeutral => 'Ne mešaj se i posmatraj';

  @override
  String get sceneSevenChoiceJoinBullies => 'Pridruži se muškarcima za šankom';

  @override
  String get sceneSevenChoiceSpeakWithJana =>
      'Razgovaraj sa ženom u crvenom šalu';

  @override
  String get sceneSevenChoiceAcceptChildQuest => '„Pronaći ću je.”';

  @override
  String get sceneSevenChoiceAskReward => '„Koliko plaćaš?”';

  @override
  String get sceneSevenChoiceRefuseChildQuest => '„Ne mogu da ti pomognem.”';

  @override
  String get sceneSevenChoiceSearchTavernYard => 'Pretraži dvorište krčme';

  @override
  String get sceneSevenChoiceAskBulliesAboutChild =>
      'Pitaj muškarce za nestalo dete';

  @override
  String get sceneSevenChoiceConfrontBullies =>
      'Suoči se sa muškarcima kod ugljare';

  @override
  String get sceneSevenChoiceRescueChild => 'Izvuci dete napolje';

  @override
  String get sceneSevenChoiceBetrayBullies => 'Izdaj muškarce i uzmi dete';

  @override
  String get sceneSevenChoiceStayWithBullies => 'Ostani uz muškarce';

  @override
  String get sceneSevenChoiceReturnChildRefuseReward =>
      'Vrati dete i odbij novac';

  @override
  String get sceneSevenChoiceReturnChildTakeReward => 'Vrati dete i uzmi novac';

  @override
  String get sceneSevenChoiceDemandSexualPayment => 'Traži više od novca';

  @override
  String get sceneSevenChoiceBringMilaToJana => 'Odvedi Milu nazad Jani';

  @override
  String get sceneSevenChoiceSellMilaAfterRescue =>
      'Prodaj Milu nazad Malom Radojici';

  @override
  String get sceneSevenChoiceKillMila => 'Postaraj se da Mila nikome ne kaže';

  @override
  String get sceneSevenDefendTavernkeeperOutput =>
      'Staješ između muškaraca i šanka pre nego što odlučiš da li je to pametno.\nSoba se istanji oko tog pokreta.\n„Platite joj”, kažeš.\nČovek sa novčićima te odmeri. Vidi put na tebi. Možda vodenicu. Možda nešto gore.\nPrvo njemu osmeh popusti.\nKrčmarica ti se ne zahvali. Ne još. Samo uzme novčiće dok se muškarci pretvaraju da su ionako hteli da odu.\nDok prolaze, jedan ti okrzne rame.\n„Put je napolju uzak”, promrmlja.\nObećanje. Ili poziv.';

  @override
  String get sceneSevenStayNeutralOutput =>
      'Pustiš da soba zadrži svoj oblik.\nMuškarci se smeju. Krčmarica se sagne, pokupi novčiće sa mokrog poda i ispravi se ne gledajući nikoga.\nTo nije hrabrost.\nTo je praksa.\nOd ognjišta, žena u crvenom šalu posmatra kako ti posmatraš. Izraz joj kaže da je naučila cenu neutralnih ljudi.';

  @override
  String get sceneSevenJoinBulliesOutput =>
      'Nasmeješ se sa njima.\nLakše je nego što bi trebalo.\nČovek sa novčićima pravi ti mesto za šankom. Krčmarica podigne oči ka tvojima, pa ih spusti. Ne strah. Procena.\n„Novi drumski prijatelj”, kaže jedan. „Pij sa nama, onda. Volimo ljude koji razumeju kako soba funkcioniše.”\nIza ognjišta, žena u crvenom šalu potpuno se ukoči.';

  @override
  String get sceneSevenSpeakWithJanaOutput =>
      'Žena u crvenom šalu dozvoli ti da priđeš, ali ruka joj ostaje blizu malog noža sakrivenog pod stolom.\n„Zovem se Jana”, kaže. „Ako hoćeš toplinu, plati krčmarici. Ako hoćeš laži, pitaj muškarce za šankom. Ako hoćeš mene, vrati se kada mi ćerka bude kod kuće.”\nPoslednje reči skoro puknu.\nSkoro.\n„Zove se Mila. Sedam godina. Smeđa kosa. Fali joj jedan prednji zub. Igrala se iza štale pre sumraka. Onda je nestala.”\nJana spusti tri srebrnjaka na sto.\n„To imam. Nađi je ako još može da se nađe.”';

  @override
  String get sceneSevenAcceptChildQuestOutput =>
      '„Pronaći ću je.”\nJana te gleda kao da je dobrota još jedna vrsta prevare.\nOnda sklopi prste oko srebra i povuče ga nazad.\n„Dovedi je da diše”, kaže. „O dugu ćemo se svađati posle.”';

  @override
  String get sceneSevenAskRewardOutput =>
      '„Koliko plaćaš?”\nJani se usta stegnu, ali ponovo gurne tri srebrnjaka napred.\n„Sve što imam, a da se troši. Imam i druge stvari za koje muškarci misle da mogu da im odrede cenu. Nemoj me terati da ih nabrajam.”\nStid u njenom glasu nije njen. Pripada svima koji su je naučili da očekuje to pitanje.';

  @override
  String get sceneSevenRefuseChildQuestOutput =>
      '„Ne mogu da ti pomognem.”\nJana klimne jednom, kao da ništa drugo nije ni očekivala i mrzi sebe što je uopšte pitala.\n„Onda nemoj izgledati tužno zbog toga”, kaže. „Tužna lica su za ljude koji hoće zaslugu bez tereta.”';

  @override
  String get sceneSevenSearchTavernYardOutput =>
      'Dvorište iza krčme je blato, slama i stari tragovi točkova.\nKod vrata štale nalaziš dečji otisak napola ispunjen kišom. Pored njega: pepeo jeftinog duvana za lulu i plava traka zakačena za ekser.\nNiska šupa stoji iza kola, tamo gde drže ugalj na suvom.\nIznutra dolazi sitan zvuk.\nNe plač.\nNapor da se ne plače.';

  @override
  String get sceneSevenAskBulliesAboutChildOutput =>
      'Piješ sa muškarcima dok im oprez ne omekša.\nJedan se požali na devojčicu pre nego što se seti da ona ne bi trebalo da postoji.\n„Mala gamad je videla obeležene boce”, promrmlja. „Videla koja kola su ih odnela. Mali Radojica kaže da drumski kupci više plaćaju tiho dete nego mrtvog svedoka.”\nOstali zaćute.\nOnda pogledaju u tebe.\nČekaju da vide kakvog su čoveka pozvali među sebe.';

  @override
  String get sceneSevenConfrontBulliesOutput =>
      'Ugljara miriše na vlažne džakove i stari dim.\nMila je unutra, vezana konopcem prevelikim za njene zglobove. Prvo te pronađu njene oči. Ne doziva. Pametno dete.\nMuškarci ti zatvore vrata iza leđa.\n„Nije tvoja”, kaže jedan.\nDrugi čizmom kucne bočnu stranu sanduka. Na drvetu je bleda crkvena oznaka.\nSada je motiv dovoljno jasan: devojčica je videla njihovu trgovinu. Blagoslovljenu vodu, ukradene boce, imena vučena kroz blato. Svedok dovoljno mali da se proda i dovoljno siromašan da nestane.';

  @override
  String get sceneSevenRescueChildOutput =>
      'Pokreneš se pre nego što odluče ko će prvi da zamahne.\nNije čisto. Stolica pukne. Nečiji zub udari u zid. Mila se zavuče pod džakove kada joj kažeš da se zavuče, a kada poslednji muškarac padne na jedno koleno, staneš između njega i deteta.\n„Trči ka ognjištu”, kažeš joj.\nOvog puta trči.';

  @override
  String get sceneSevenBetrayBulliesOutput =>
      'Nasmeješ se kao da si još jedan od njih.\nOnda presečeš Milin konopac.\nJedan dah niko ne razume sobu.\nTo je dovoljno.\nNajbliži muškarac posegne ka tebi; njegovom sopstvenom čašom mu razbiješ usta. Drugi se oklizne u ugljenu prašinu. Treći zaključi da je lojalnost manje korisna od disanja i pobegne kroz bočna vrata.\nMila zuri u tebe, tresući se.\n„Jesi li i ti loš?” pita.\nNemaš čist odgovor.\n„Ne večeras”, kažeš.';

  @override
  String get sceneSevenStayWithBulliesOutput =>
      'Ne pomeraš se ka konopcu.\nDete shvati pre muškaraca.\nTo je najgori deo.\nJedan od njih te pljesne po ramenu.\n„Znao sam da imaš pameti.”\nNapolju, krčma nastavlja da govori. Unutra, Mila prestaje da gleda u tebe.\nNešto u tebi postaje lakše za nošenje zato što je postalo manje.';

  @override
  String get sceneSevenReturnChildRefuseRewardOutput =>
      'Jana vidi Milu pre nego što dete stigne do sobe.\nZvuk koji ispusti nije reč.\nMila se zakuca u nju, a Jana se savije oko nje toliko čvrsto da deluje bolno.\nKada se srebro pojavi u Janinoj drhtavoj ruci, zatvoriš joj prste oko njega.\n„Zadrži.”\nPogleda gore, sumnjičava prema milosti čak i sada.\n„Šta onda hoćeš?”\nJednom te odgovor ne košta ništa.\n„Da spava negde gde vrata mogu da se zaključaju.”';

  @override
  String get sceneSevenReturnChildTakeRewardOutput =>
      'Jana jednom rukom drži Milu, a drugom ti plaća.\nTri srebrnjaka. Topla od njenog dlana.\n„Rekla sam da ću platiti”, kaže.\nUzimaš ih jer su obećanja jedna od retkih valuta koje ovo mesto još razume.\nMila gleda kako novčići nestaju u tvojoj ruci i ne kaže ništa.';

  @override
  String get sceneSevenBringMilaToJanaOutput =>
      'Mila drži jednu ruku na tvom rukavu celim putem nazad do krčme. Na pragu zastane, ne zato što želi da pobegne, nego zato što je nada postala još jedna stvar koja može da zaboli.\nNa drugom kraju sobe Jana ustane pre nego što iko izgovori njeno ime.\nJoš uvek ima vremena da odlučiš kakav će ovo dug postati.';

  @override
  String get sceneSevenBringMilaToHideoutOutput =>
      'Ne vodiš Milu kroz glavnu sobu.\n„Reci majci da je kupac stigao ranije”, šapneš. „Reci joj da će Mali Radojica prvo pretražiti krčmu. Mora odmah da beži.”\nMila razume oblik opasnosti brže nego što bi ijedno dete smelo.\nJana te sačeka iza štale, sa zavežljajem već vezanim ispod šala. Ne troši dah pitajući da li će laž izdržati.\n„Ovuda.”\nNjeno skrovište je podrum ispod izgorele bačvarske šupe, toliko nizak da svako mora da klekne pre nego što uđe. Tek tamo, dok je Mila umotana u ćebe, a kapak iznad vas zabravljen, Jana spusti srebro na prevrnutu gajbu.\n„Prvo dug”, kaže. „Onda odlučujemo da li nas jutro sme naći.”';

  @override
  String get sceneSevenSellMilaAfterRescueOutput =>
      'Ne vodiš Milu kroz glavnu sobu.\nMali Radojica čeka kod bočnih vrata kao da je znao da će svaki put u tebi na kraju skrenuti ka ceni.\n„Predomislio si se?” pita.\n„Promenio sam cenu.”\nNovac koji ti daje teži je od Janinog srebra i hladniji od kiše. Mila razume pre nego što joj iko objasni. To je deo koji će poći za tobom.\nKasnije, Jana pita da li si išta našao.\nKažeš joj da je dvorište bilo prazno, tragovi isprani, noć previše puna laži.\nPoveruje u poslednji deo.';

  @override
  String get sceneSevenKillMilaOutput =>
      'Odvodiš Milu dalje od svetla.\nPostoje izbori koje svet ne može pogrešno da razume, čak i kada ih niko ne vidi. Ovo je jedan od njih.\nKada se vratiš, ruke su ti dovoljno čiste za sobu koja ne želi da zna stvari.\nJana stane pred tebe pre nego što stigneš do ognjišta.\n„Jesi li je našao?”\nPustiš da tišina uradi deo posla, pa odmahneš glavom.\n„Ne.”\nNa sledeća dva puta svaka glasina o nestalom detetu naći će tvoje lice pre nego što nađe tvoje ime.';

  @override
  String get sceneSevenDemandSexualPaymentOutput =>
      'Pustiš da srebro ostane između vas.\n„Više od novca”, kažeš.\nJana se ukoči.\nNije iznenađena. To je gore.\nNa trenutak vidiš koliko čovek može da bude umoran pre nego što prestane da svaku uvredu zove njenim imenom.\n„Kad ona zaspi”, kaže Jana.\nU tome nema nežnosti. Nema želje. Samo računica i vrata koja se negde u njoj zatvaraju.\nKasnije, kada je soba mračna i stvar se završi bez nežnosti, vidiš znak visoko na njenoj butini: krug presečen tankom linijom.\nStomak ti se okrene.\nFragment sećanja se otvori.\nCrveni šal na podu. Ženski glas koji govori: „Ne odgovaraj kada šapuće.”\nTvoja ruka, mlađa ili samo čistija, crta isti presečeni krug u pepelu.\nOnda se sećanje sklopi.\nJana ne pita šta si video.\nVeć je platila previše.';

  @override
  String get chapterSelectTitle => 'Izbor Poglavlja';

  @override
  String get backToMenuButton => 'Nazad u Meni';

  @override
  String get chapterMpCh1Title => 'Ko sam ja?';

  @override
  String get chapterFpCh1Title => 'Zlatni kavez';

  @override
  String get tutorialTitle => 'Kratak Tutorijal za Valerijinu kampanju';

  @override
  String get tutorialDialogContent =>
      'Da li biste želeli da pogledate kratak tutorijal kako biste razumeli um princeze Valerije i dvorske mehanike?';

  @override
  String get no => 'NE';

  @override
  String get yes => 'DA';

  @override
  String get captainOfTheGuard => 'Kapetan Dvorske Straže';

  @override
  String get captainValeriaComment =>
      'Ovo je kapetan garde. Strog čovek, potpuno vezan dužnošću i običajima... ipak, ima nečeg u tom krutom načinu na koji drži svoju liniju čemu se potajno divim. Moram paziti da to ne pokažem.';

  @override
  String get tutorialStep0 =>
      'Dobrodošli. Ja sam princeza Valerija. Ako želite da mi pomognete da navigiram opasnim vodama ovog dvora i završim svoju kampanju, morate prvo razumeti pravila po kojima sam primorana da igram.';

  @override
  String get tutorialStep1 =>
      'U mom svetu, svaki izbor koji napravite odjekuje kroz senke. Svaka odluka nosi posledice, neke će biti jasne i vidljive vašim očima, dok će druge ostati potpuno skrivene, pomerajući figure na tabli bez vašeg znanja.';

  @override
  String get tutorialStep2 =>
      'Pogledajte moje ključne atribute. Prvi je Držanje (POI), moja javna maska i dvorska smirenost. Čuvajte ga svojim životom. Ako moj POI padne prenisko, moja maska se ruši, dvor otkriva moju izdaju i to je apsolutni Game Over, što vas primorava da učitate poslednju sačuvanu poziciju.';

  @override
  String get tutorialStep3 =>
      'Zatim imamo Individualnost (IND), meru moje slobodne volje, i Lukavost (CUN), moje najoštrije oružje za stratešku obmanu. Održavanje IND i CUN visokim je od vitalnog značaja, jer će visok rezultat u ovim atributima otključati jedinstvene izbore i skrivene scene koje bi vam inače ostale zatvorene.';

  @override
  String get tutorialStep4 =>
      'Ali zapamtite nevidljivu pretnju: Sumnjičavost (SIG). To je tiha metrika nepoverenja na dvoru. Kako SIG raste, plemstvo šapuće, stražari pažljivije posmatraju, a određene prilike će nestati iz vašeg dometa. Ne dozvolite im da zavire iza moje maske.';

  @override
  String get tutorialStep5 =>
      'Ne mogu sama da pokidam ove lance. Da bih zapalila iskre nove zore i srušila ovaj stari, truli režim, moram da komuniciram sa više ključnih likova. Da bih stekla njihovu naklonost, njihova lojalnost mora preći određeni prag; u suprotnom, odbiće da stanu na moju stranu kada kucne poslednji čas naše pobune.';

  @override
  String get tutorialStep6 =>
      'Međutim, morate biti izuzetno oprezni. Šaputanje mojih radikalnih ideja na javnim ili nebezbednim mestima izložiće one koji slušaju, direktno menjajući sudbinu ovih ljudi i dovodeći njihove živote u ozbiljnu opasnost.';

  @override
  String get tutorialStep7 =>
      'Uzmite kapetana garde, na primer. Strog čovek, vezan dužnošću. Razotkrivanjem dvorske korupcije, njegova lojalnost se upravo pomerila sa 15% na 45%. Hajde da zajedno ispitamo ovu promenu.';

  @override
  String get tutorialStep8 =>
      'Pogledajte sada u gornji desni ugao ekrana. Pratite narandžastu strelicu i dodirnite ikonicu Dnevnika da biste pregledali moje trenutne statove. Kliknite na bilo koji atribut u dnevniku da biste dobili više informacija.';

  @override
  String get princessValeria => 'Princeza Valerija';

  @override
  String get openJournalTooltip => 'Otvori dnevnik';

  @override
  String get continueButton => 'NASTAVI';

  @override
  String get finishTutorialButton => 'ZAVRŠI TUTORIJAL';

  @override
  String get tapJournalToContinue => 'DODIRNITE DNEVNIK ZA NASTAVAK';

  @override
  String get backButton => 'NAZAD';

  @override
  String get openHere => 'OTVORI OVDE';

  @override
  String get closeButton => 'ZATVORI';

  @override
  String get valeriasJournalTitle => 'Valerijin dnevnik';

  @override
  String get coreStatsTitle => 'Ključni statovi (Dodirnite za pregled)';

  @override
  String get courtRelationshipsTitle => 'Ključni Ljudi';

  @override
  String get captainTitle => 'Kapetan garde';

  @override
  String get captainFaction => 'Frakcija: Rojalisti (Sumnjičav)';

  @override
  String get captainLoyaltyLabel => 'Kapetan garde (Lojalnost)';

  @override
  String get attributeSubtitle => 'Atribut';

  @override
  String get statPoiName => 'Držanje';

  @override
  String get statPoiDesc => 'Vaša javna maska i dvorska smirenost.';

  @override
  String get statIndName => 'Individualnost';

  @override
  String get statIndDesc => 'Mera vaše slobodne volje i ličnog identiteta.';

  @override
  String get statCunName => 'Lukavost';

  @override
  String get statCunDesc =>
      'Vaše najoštrije oružje za stratešku obmanu. Neophodno za manipulaciju.';

  @override
  String get statSigName => 'Sumnjičavost';

  @override
  String get statSigDesc => 'Tiha metrika nepoverenja na dvoru.';

  @override
  String get unknownCharacterDesc =>
      'Još uvek nisam stupila u kontakt sa ovom osobom.';

  @override
  String get prologueTitle => 'Prolog';

  @override
  String get prologueNarrative =>
      'Dvadeset i dve godine. Toliko dugo živim unutar krute strukture koju su izgradili moji preci, sistema kojim sada vlada moj otac, kralj Roderik.\nZa mog brata, Baldrika, ovo kraljevstvo je pravo stečeno rođenjem, koje treba naslediti i čuvati. Za mog oca, ono je šahovska tabla. A danas sam saznala tačno koje polje treba da zauzmem.\nTaktički brak. Savez zapečaćen mojom krvlju i omeđen prstenom, dizajniran da umiri severne lordove.\n\nOni misle da je moje obrazovanje bilo oruđe koje će me učiniti duhovitim ukrasom za stolom nekog lorda. Ne shvataju da poznavanje rada mehanizma samo čini da shvatiš koliko ga je lako smrviti.\nI dalje se sećam reči lorda Terona, brata mog dede, pre nego što su ga senke odvele kada mi je bilo šesnaest godina. Za razliku od ostatka moje porodice, on je verovao da su ljudi stvoreni da sami biraju svoje puteve, a ne da im ih biraju kraljevi, sveštenici i drevne tradicije.\n\n\"Ništa nije istinski istinito, Valerija. Oni žele da svoje lance nosimo s ponosom. Da ne propitujemo. Da ne razmišljamo. Samo da slušamo, živimo i umremo za njihovu viziju mira.\nNe klanjaj se nikome, Valerija. Kuj svoj sopstveni put, i pusti druge da kuju svoj.\"\n\nDvor ga je nazivao ludakom. Moj otac ga je nazvao pretnjom. Ja sam ga nazvala jedinim čovekom koji je imao hrabrosti da kaže istinu.';

  @override
  String get prologueChoiceBegin => 'Započni putovanje';

  @override
  String get charCaptainName => 'Kapetan straže';

  @override
  String get charCaptainDesc =>
      'Mladi kapetan skromnog porekla koji je svoje mesto zaslužio zaslugama, a ne krvlju. Iskren, sposoban i frustrirajuće težak za pročitati, on je jedan od retkih ljudi na dvoru koji nikada ne deluje impresionirano plemstvom.';

  @override
  String get charBlacksmithName => 'Kovačev sin';

  @override
  String get charBlacksmithDesc =>
      'Revolucionar koji se krije naočigled svih u gradskim kovačnicama. Njegov čekić udara za drugačiju vrstu pravde.';

  @override
  String get charDoctorName => 'Kraljevski lekar';

  @override
  String get charDoctorDesc =>
      'Kraljev lični lekar. Ispod njegovih lekovitih eliksira krije se alhemijska laboratorija posvećena višem cilju.';

  @override
  String get menuSupportDevs => 'Podrži developere';

  @override
  String get menuSupportDesc =>
      'Zdravo! \n\nMi smo dva hobi developera koji ulažu svoje slobodno vreme u razvoj Scripte. Igra je potpuno besplatna, ali ukoliko želiš da nas podržiš i pomogneš nam da platimo servere (ili makar kafu dok kodiramo do kasno u noć), možeš to učiniti gledanjem jedne kratke reklame.\n\nTvoja podrška nam znači svet!';

  @override
  String get menuSupportTitle => 'Podrži nas!';

  @override
  String get menuSupportLater => 'Možda kasnije';

  @override
  String get menuSupportWatchAd => 'Pogledaj reklamu';

  @override
  String get menuSupportLoading => 'Učitavanje reklame...';

  @override
  String get sceneSixSecondBearEncounterOutput =>
      'Vraćaš se iz pećine sa tuđim gvožđem na sebi i tuđim znakom hladnim u džepu.\n\nŠuma te pusti deset koraka.\n\nOnda prestane.\n\nPtice utihnu istim redosledom kao prvi put. Prvo one daleko. Zatim one bliže. Zatim lišće, kao da i ono zna da ne treba da se pomera.\n\nMedved izlazi iz trske bez žurbe.\n\nStari, široki, bez jednog uha. Blato na njušci mu se osušilo u tamnu masku. Pogled mu nije besan. To je gore. Gleda te kao stvar koja je već jednom trebalo da razume granicu.\n\nOvog puta ne stoji između tebe i pećine.\n\nStoji između tebe i povratka.';

  @override
  String get sceneSixChoiceKillBear => 'Pokušaj da ubiješ medveda.';

  @override
  String get sceneSixKillBearSuccessOutput =>
      'Ne misliš da si jači od njega.\n\nTo bi bila smrt.\n\nMisliš samo da si ovog jednog dana manje slomljen nego što bi trebalo da budeš.\n\nNapitak još drži svet mirnim. Zavoj drži bok zatvorenim. Oklop iz pećine smrdi na vlagu i staru krv, ali prima prvi udarac umesto tvoje kože. Kratak mač u desnoj ruci nije lep. Nož u levoj nije pošten. Ništa ovde ne traži poštenje.\n\nMedved jurne.\n\nNe dočekuješ ga kao ratnik. Dočekuješ ga kao čovek koji je već naučio da vrata ne pucaju tamo gde su najtvrđa.\n\nPrvi udarac te baci na kolena. Oklop se ulubi. Rebra ti za trenutak zaborave kako se šire. Ali ne pukneš.\n\nKada se podigne iznad tebe, vidiš staru ranu ispod vrata, mesto gde dlaka više ne raste. Tu ne udaraš jako.\n\nTu udaraš tačno.\n\nMač ulazi kratko, preplitko. Nož završava ono što mač nije mogao.\n\nMedved rikne tako da šuma za trenutak postane samo taj zvuk. Šapa ti prođe pored lica i zaseče kamen iza tebe. Drugi put ne promaši potpuno. Krv ti ispuni usta.\n\nAli ostaješ unutra, ispod njega, tamo gde njegova snaga nema prostora.\n\nKada se sruši, zemlja se pomeri.\n\nLežiš pored njega dugo.\n\nNe zato što si pobedio.\n\nNego zato što telo pokušava da odluči da li sme da preživi pobedu.\n\nKada najzad ustaneš, šuma ponovo počne da diše.';

  @override
  String get sceneSixKillBearFailInjuredOutput =>
      'Kreneš kao da je hrabrost isto što i snaga.\n\nMedved te nauči razliku pre nego što stigneš do drugog koraka.\n\nPrvi udarac ne izgleda brzo. Samo se odjednom desi. Oklop, ako ga imaš, ne stigne da postane zid. Nož, ako ga držiš, ne stigne da postane pretnja. Telo koje je već gubilo krv, već se slamalo, već se krpilo na silu, najzad naiđe na nešto što ne pregovara.\n\nLetiš kroz mokro šiblje i udaraš u koren. Svet ti izađe iz pluća.\n\nMedved ne mora da te pojede.\n\nDovoljno je da te ostavi ovakvog.\n\nČuješ ga kako odlazi, teško i ravnodušno. Tek tada shvataš da još dišeš.\n\nTo nije milost.\n\nTo je uvreda.';

  @override
  String get sceneSixKillBearDeathOutput =>
      'Odluka traje duže od borbe.\n\nMedved stigne do tebe kao pad drveta.\n\nPostoji trenutak u kome još veruješ da ćeš pronaći ugao, slabost, čudo. Onda šapa otvori tvoje rame i sve te misli postanu tuđe.\n\nKamen.\n\nLišće.\n\nTopla krv u hladnom blatu.\n\nPoslednje što čuješ nije rika.\n\nSamo šuma koja nastavlja bez tebe.';

  @override
  String get sceneSixUseArmorAsBaitOutput =>
      'Skidaš ružni oklop iz pećine polako, bez naglih pokreta.\n\nSvaki kaiš koji otpustiš zvuči preglasno.\n\nBacaš ga u stranu, u trsku gde blato još drži tragove životinjske masti i starog dima iz pećine. Metal udari o kamen. Medvedova glava se okrene.\n\nNe zato što ga je prevarilo.\n\nNego zato što mu je dalo razlog da te trenutno ne bira.\n\nPovlačiš se dok njuši tuđi gvožđe, tuđu krv, tuđi znak. Kada potrčiš, potrčiš tek onda kada znaš da te šuma opet čuje.';

  @override
  String get sceneSevenBandAmbushOutput =>
      'Ne zovu te napolje.\n\nTo bi bilo poštenije nego što zaslužuješ.\n\nSamo primetiš da se krčma iza tebe utišala za jedan sto. Vrata se zatvore. Blato iza zgrade proguta zvuk koraka dok ih ne bude tri.\n\nMali Radojica stoji ispred tebe. Kele levo. Radan desno, dovoljno blizu da ne mora da trči.\n\n„Put je uzak”, kaže Mali Radojica. „Sećaš se? Rekao sam ti.”\n\nKele se nasmeje i pokaže dlan.\n\n„Daj šta zvecka. Onda ćemo pričati o tome koliko si hrabar.”';

  @override
  String get sceneSevenTalkDownBandOutput =>
      '„Da vam je stalo samo do moje kese, Kele bi je već digao dok sam pio. Izveli ste me napolje jer hoćete da znate šta znam.”\n\nOči Malog Radojice se suze.\n\nNastaviš pre nego što Kele stigne da uživa u tišini.\n\n„Nestala devojčica. Obeležene boce. Mrtav čovek čiji nož šeta na mom pojasu. Opljačkajte me i nećete saznati ništa. Pustite me da odem i možda postanem koristan.”\n\nRadan premesti težinu. Kele pogleda Malog Radojicu, čekajući dozvolu da bude glup.\n\nMali Radojica mu je ne da.\n\n„Još jedno pitanje o devojčici”, kaže, „i korisnost prestaje.”\n\nPuste te zato što ih nisi uplašio. Samo si na trenutak postao vredniji čitav.';

  @override
  String get sceneSevenLetBandSearchYouOutput =>
      'Podigneš ruke.\n\nKele uživa u tome više nego što bi smeo. Prsti mu idu kroz tvoje džepove, pojas, košulju. Uzima novac ako ga ima. Dodirne čudan ključ i odmah ga pusti, kao da ga je metal ugrizao.\n\n„Šta je ovo?”\n\n„Ne znaš”, kaže Mali Radojica tiho.\n\nKele ga posluša. To zapamtiš.\n\nOnda nađe nož.\n\nOsmeh mu nestane.\n\nNe polako.\n\nOdjednom.\n\n„Mali Radojice.”\n\nMali Radojica mu ga uzme iz ruke. Okrene ga prema svetlu iz zadnjeg prozora krčme. Palcem pređe preko ogrebotine na dršci: tri zareza, pa jedan plići ispod njih.\n\n„Gde si ovo našao?” pita.\n\nRadan napravi korak bliže.\n\nKele više ne izgleda kao čovek koji hoće da te opljačka.\n\nIzgleda kao čovek koji je upravo našao grob.';

  @override
  String get sceneSevenKnifeTruthOutput =>
      '„Našao sam ga kod mrtvog čoveka.”\n\nKele te udari pre nego što Mali Radojica digne ruku.\n\nNije dovoljno jako da te obori. Dovoljno da ti usta ispune ukus gvožđa.\n\n„Ime”, kaže Mali Radojica.\n\nNe znaš ga.\n\nI to je najgori mogući odgovor.\n\nAko imaš polovinu prstena, vadiš je polako.\n\n„Imao je ovo.”\n\nlice Malog Radojice se ne promeni, ali prsti mu se stegnu oko noža.\n\n„M.”\n\nKele pljune u blato.\n\n„Miliša.”\n\nTako ime prvi put dobije telo.';

  @override
  String get sceneSevenShowLetterToBandOutput =>
      'Vadiš pismo.\n\n„Ovo je bilo kod njega.”\n\nKele posegne, ali Mali Radojica mu ga istrgne pre nego što ga ovaj izgužva. Čita sporo. Usne mu se pomeraju kod reči koje nisu za drumske ljude.\n\nNe dolazi ako si bio u redu.\n\n„Budala”, kaže Kele. Glas mu pukne na pola puta. „Rekao sam mu da ne ide za njom.”\n\nMali Radojica presavije pismo pažljivije nego što si očekivao.\n\n„Ako si ga ubio, večeras umireš.”\n\n„Da sam ga ubio, ne bih vam dao ovo.”\n\nTo nije dokaz.\n\nAli je dovoljno velika sumnja da odloži nož.';

  @override
  String get sceneSevenLieBoughtKnifeOutput =>
      '„Kupio sam ga.”\n\nKele se nasmeje.\n\n„Od koga?”\n\nTu bi trebalo da postoji ime.\n\nNe postoji.\n\nMali Radojica te posmatra bez treptanja.\n\n„Miliša nije prodavao noževe. Prodavao je tuđe ključeve, lažne priče i sebe kada zagusti. Nož nikad.”\n\nLaž ostane između vas kao prosuto ulje.\n\nJedna iskra biće dovoljna.';

  @override
  String get sceneSevenClaimKilledFriendOutput =>
      '„Ubio sam ga.”\n\nTo nije odgovor.\n\nTo je kamen bačen u bunar.\n\nKele prvi krene. Mali Radojica ga ne zaustavi. Radan zatvori prostor. Trojica ne napadaju kao stražar. Nema dužnosti u njima. Samo navika.\n\nAko si hteo da vidiš da li te se plaše, dobijaš odgovor.\n\nNe dovoljno.';

  @override
  String get sceneSevenShowStrangeKeyToBandOutput =>
      'Ne vadiš nož.\n\nVadiš tamni ključ.\n\nNa trenutak izgleda glupo. Ključ nije oružje.\n\nOnda Mali Radojica vidi znak.\n\nNe prepoznaje ga kao čovek koji zna. Prepoznaje ga kao pas koji oseti staru zamku pod lišćem.\n\n„Skloni to”, kaže.\n\nKele se nasmeje, pa prestane kada vidi lice Malog Radojice.\n\n„Šta je?”\n\nMali Radojica ne odgovara njemu.\n\nTebi kaže:\n\n„Neki dugovi se ne naplaćuju ljudima koji nose takve stvari.”';

  @override
  String get sceneSevenBandKillsYouOutput =>
      'Pokušaš da pronađeš rečenicu koja će te ostaviti živim.\n\nNađeš samo vazduh.\n\nMali Radojica uzdahne, skoro razočarano.\n\n„Vidiš”, kaže Keleu, „zato se prvo pita, pa onda seče. Nekad ljudi stvarno nemaju ništa korisno.”\n\nRadan te uhvati za rame.\n\nNož ne vidiš.\n\nSamo osetiš kako se svet iznenada suzi na jedno toplo mesto ispod rebara.\n\nKrčma je blizu. Svetlo je blizu.\n\nNiko ne izlazi.';

  @override
  String get sceneSevenStealBandBobbyPinOutput =>
      'Kele priča rukama.\n\nTo mu je slabost.\n\nSvaki put kada se nasmeje, kaput mu se otvori dovoljno da vidiš unutrašnji šav. Tamo, u uskoj kožnoj traci, stoji tanak komad metala savijen pod poznatim uglom.\n\nNe isti kao tvoj.\n\nBolji.\n\nČekaš da baci novčić na šank. Svi pogledaju gde pada.\n\nTvoja ruka ode tamo gde niko ne gleda.\n\nPaklc sklizne iz trake kao kost iz kuvane ribe.\n\nKele nastavi da se smeje još tri daha.\n\nOnda stane.\n\nNe zna zašto.\n\nTi znaš.';

  @override
  String get sceneSevenWinBobbyPinGamblingOutput =>
      'Kele nema dovoljno srebra da isprati opkladu.\n\nZato baci nešto drugo.\n\nTanak paklc, izgreban na vrhu, uvijen u prljavu traku kože.\n\n„Vredi više od novca ako si zaključan tamo gde ne treba da budeš”, kaže.\n\nMali Radojica ga pogleda kao da ga mrzi što je to rekao naglas.\n\nBacaš.\n\nKocke se zaustave.\n\nOvog puta soba ne vara tebe.';

  @override
  String get sceneSevenAskJanaLastSeenOutput =>
      '„Kada si je poslednji put videla?”\n\nJana odmah odgovori. Prebrzo. Kao da tu rečenicu ponavlja u sebi da ne bi pukla.\n\n„Iza štale. Pred sumrak. Nosila je plavu traku u kosi jer je rekla da je tako manje vide ljudi koji gledaju odozgo.”\n\n„Koji ljudi?”\n\nJana pogleda prema šanku.\n\n„Deca daju čudna imena onome čega se plaše.”';

  @override
  String get sceneSevenAskJanaHiddenTruthOutput =>
      '„Šta mi nisi rekla?”\n\nJana dugo ćuti.\n\nZatim skine pogled sa tvog lica i spusti ga na sto.\n\n„Videla je boce.”\n\n„Kakve boce?”\n\n„One koje niko ne pije pred drugima. Crkveni vosak na grlu. Znak čiste vode. A unutra...” Glas joj se istanji. „Nešto što su prevozili noću.”\n\nPogleda te ponovo.\n\n„Mila zna da čita samo tri slova. Ali zna da prepozna laž kada odrasli požure da je sakriju.”';

  @override
  String get sceneSevenTalkToTavernkeeperHelpedOutput =>
      'Krčmarica obriše isti deo šanka tri puta pre nego što progovori.\n\n„Nisi morao da staneš između njih i mene.”\n\n„Znam.”\n\n„To ne znači da ti verujem.”\n\nSpusti krpu. Ispod nje, urezana u drvo, vidi se mala mapa zadnjeg dvorišta: štala, ugljara, stari bunar, bočna kapija.\n\n„Ali znači da ću ti reći gde ne treba da stojiš ako želiš da ostaneš živ.”\n\nPrstom dodirne ugljaru.\n\n„Tamo se vrata zaključavaju spolja. Ako je dete unutra, nećeš ih otvoriti ramenom bez buke. Kele nosi paklc. Mali Radojica nosi ključ. Radan nosi dovoljno mesa da ključ možda nije potreban ako ga prvi oboriš.”\n\nPogleda ka pukotini ispod šanka.\n\n„A ako misliš da se ovo završava na jednom detetu, još si bolji nego što ova soba zaslužuje. Vodim knjižicu jer ljudi kao Mali Radojica uvek ostave brojeve pre nego što ostave tela. Imena, sobe, kola, dugovi. Dovoljno da pokaže da iza njih postoji put, a ne samo tri pijanca za šankom.”';

  @override
  String get sceneSevenTavernkeeperBiggerQuestIntroOutput =>
      '„Dete je jedno”, kaže krčmarica. „Ne kažem da je malo. Kažem da nije prvo.”\n\nKrčmarica izvadi tanku knjižicu iz pukotine ispod šanka. Stranice su masne od prstiju i piva.\n\n„Imena. Dugovi. Sobe koje su plaćene za ljude koji nikada nisu prespavali. Kola koja su stajala iza krčme bez robe ujutru.”\n\nGleda te preko knjižice.\n\n„Ako izvučeš malu, Mali Radojica će reći da je to nesporazum. Ako uzmeš ovo i boce iz ugljare, moraće da beži ili da ubija pred svima. To je jedini trenutak kada ovakvi ljudi naprave grešku.”';

  @override
  String get sceneSevenInspectBlueRibbonOutput =>
      'Plava traka je zakačena za ekser toliko visoko da dete nije moglo slučajno da je ostavi.\n\nNeko ju je skinuo iz kose.\n\nNežno ili grubo, to ne znaš.\n\nAli znaš da je ostavljena tamo gde bi majka mogla da je pronađe ako bude dovoljno očajna da traži u blatu.';

  @override
  String get sceneSevenInspectPipeAshOutput =>
      'Pepeo nije iz ognjišta.\n\nPreviše je sitan i siv. Duvan za lulu, jeftin, pomešan sa nečim slatkastim da prekrije vlagu.\n\nIsti miris ima Keleov rukav kada ti je prišao za šankom.';

  @override
  String get sceneSevenInspectCartTracksOutput =>
      'Tragovi kola nisu duboki kao kod punog tereta.\n\nTo znači da su došla teška, otišla lakša.\n\nIli su došla prazna, pa odvezla nešto što ne zauzima mnogo mesta.\n\nDete, recimo.\n\nIli sanduk pun boca.';

  @override
  String get sceneSevenSearchStableOutput =>
      'Štala miriše na mokru slamu i životinje koje su odavno odvedene ili pojedene.\n\nU uglu, iza polomljenog sedla, vidiš tri kratke ogrebotine u drvetu. Nisu duboke. Dete ih je moglo napraviti kopčom, noktom ili zubom nečega što je nosilo oko vrata.\n\nIspod ogrebotina je jedna reč, više pritisnuta nego napisana:\n\nMAMA\n\nSlova nisu ravna.\n\nAli su živa.';

  @override
  String get sceneSevenUnlockCoalShedWithBobbyPinOutput =>
      'Paklc uđe u bravu kao igla u staru ranu.\n\nBrava je jeftina, ali nervozna. Neko ju je skoro menjao. Ne da čuva ugalj. Ugalj ne beži.\n\nTreći pritisak na zubac donese tihi klik.\n\nIza vrata neko zadrži dah.';

  @override
  String get sceneSevenUnlockCoalShedWithTavernKeyOutput =>
      'Krčmaričin ključ ne ide glatko.\n\nTo ti odmah kaže da brava nije njena.\n\nIpak, stara vrata poznaju staru vlast bolje nego novi metal. Uz dovoljno pritiska, ključ uhvati ivicu mehanizma i otvori ono što nije trebalo da otvori.';

  @override
  String get sceneSevenForceCoalShedDoorOutput =>
      'Nasloniš rame na vrata.\n\nOdmah znaš da će biti buke.\n\nDrvo je suvo, ne kao crkvena vrata. Popustiće.\n\nAli sve u krčmi će čuti kako popušta.';

  @override
  String get sceneSevenFindMilaExtendedOutput =>
      'Mila sedi iza džakova uglja, vezana konopcem koji joj je prevelik za zglobove, ali dovoljno čvrst da joj kožu ostavi crvenom.\n\nNe plače.\n\nTo te pogodi više nego da plače.\n\nDeca prestanu da plaču onda kada shvate da zvuk ne menja odrasle.\n\nKada te vidi, ne pita da li si došao po nju.\n\nPita:\n\n„Da li mama zna da nisam pobegla?”\n\nTo je prvo što joj je važno.\n\nNe da li će živeti.\n\nNego da li je majka mislila da je ostavljena namerno.';

  @override
  String get sceneSevenAskMilaWhatSheSawOutput =>
      '„Šta si videla?”\n\nMila pogleda ka vratima.\n\nTek kada si siguran da neće odgovoriti, šapne:\n\n„Boce.”\n\n„Kakve boce?”\n\n„One za blagoslov. Ali nisu ih nosili sveštenici.”\n\nProguta knedlu.\n\n„Jedan čovek je imao čiste čizme. Svi ovde imaju blato. On nije.”\n\nRečenica ti ostane u glavi.\n\nLjudi sa čistim čizmama koriste glavno kamenje.\n\nMara je to rekla.\n\nIli će tek reći.\n\nNekako sećanje zna redosled bolje od tebe.';

  @override
  String get sceneSevenRescueMilaFightExtendedOutput =>
      'Ne čekaš da se vrata otvore do kraja.\n\nPrvi uđe Kele, sa osmehom već spremnim. Osmeh mu nestane kada mu čelo udari u ivicu police.\n\nRadan dolazi drugi. Za njega nema lepog rešenja. Samo ružno dovoljno brzo. Udarite u džakove, ugalj eksplodira u crn oblak, Mila nestane iza kašlja i prašine.\n\n„Dole!”, vikneš.\n\nOvog puta dete posluša pre nego što razume.\n\nMali Radojica ostaje na vratima.\n\nNaravno da vođa ostaje tamo gde se može odlučiti da li je borba vredna gubitka.\n\n„Zbog tuđeg deteta?” pita.\n\nNe odgovaraš.\n\nTo je odgovor koji ga najviše vređa.';

  @override
  String get sceneSevenRescueMilaStealthOutput =>
      'Vrata se otvore bez zvuka dovoljno velikog da postane događaj.\n\nMila te vidi i odmah stavi obe ruke preko usta.\n\nPametno dete.\n\nKonopac presečeš polako, vlakno po vlakno, da ne pukne naglo. Napolju Kele priča neku priču o čoveku koji je sam sebi prodao čizme. Svi se smeju.\n\nTaj smeh vas pokriva.\n\nVodiš Milu iza drva, ispod prozora, kroz prolaz koji ti je krčmarica pokazala prstom po šanku.\n\nTek kada krčma zatvori vrata za vama, Mila počne da drhti.';

  @override
  String get sceneSevenRescueMilaDeceptionOutput =>
      '„Kupac je stigao”, kažeš.\n\nMali Radojica te pogleda dovoljno dugo da shvatiš da će te ubiti ako trepneš pogrešno.\n\n„Koji kupac?”\n\n„Čiste čizme. Stojeći kamen. Rekao je da ne plaća robu koju su dirale pijane ruke.”\n\nKele opsuje.\n\nRadan pogleda u svoje čizme kao da su ga upravo optužile.\n\nMali Radojica ne veruje potpuno.\n\nAli dovoljno ljudi u sobi zna dovoljno delova priče da laž dobije noge.\n\n„Gde?”\n\nPokazuješ pogrešan izlaz.\n\nKada odu da provere, imaš manje od minuta.\n\nPresečeš Mili konopac i šapneš pre nego što potrči: „Ne idi ka ognjištu. Reci Jani da je krčma izgubljena. Mora da te uzme i beži.”';

  @override
  String get sceneSevenPayBandForMilaOutput =>
      '„Reci cenu”, kažeš.\n\nMali Radojica namerno kaže previše.\n\nZato iz sebe isprazniš sve što je put činilo podnošljivim: sitan novac, tanak prsten, čudan novčić bez kraljevog lica, rđavi mač, ružni oklop izvučen iz pećine kao loš znak.\n\nKele se smeje dok ne shvati da Mali Radojica broji.\n\n„Sve to za jedno dete?”\n\n„Sve to za jednog svedoka kog više ne morate da hranite, krijete ili prodate pre zore”, kažeš.\n\nMali Radojica odmeri gomilu, pa Milu.\n\n„Vodi je. Ako progovori, naplaćujem duplo.”\n\nSečeš konopac rukama koje odjednom deluju lagano i beskorisno.';

  @override
  String get sceneSevenSellMilaToBandOutput =>
      '„Dete je problem”, kažeš. „Svedok koji još može da postane leš.”\n\nMila prestane da diše na jedan mali trenutak.\n\nMali Radojica te pogleda kao da je konačno našao vrata u tvom licu.\n\n„Pretiš nam ili nudiš?”\n\n„Oboje. Plati me i ostaje korisna vama. Odbij, i niko neće posedovati ono što je videla.”\n\nKeleov osmeh izbledi. Čak i on razume oblik te rečenice.\n\nMali Radojica plati jer ljudi kao on više vole da kupe greh nego da dele kontrolu nad njim.\n\nKada te Jana kasnije pita da li si našao njenu ćerku, kažeš da su se tragovi završili u kiši.';

  @override
  String get sceneSevenBandQuestIntroOutput =>
      'Mali Radojica ne slavi kada shvati da ćeš pomoći detetu.\n\nTo ga čini opasnijim.\n\nLjudi koji uživaju u zlu često pogreše od uzbuđenja. Mali Radojica samo računa.\n\n„Dobro”, kaže. „Onda možda nisi sentimentalan. Možda samo hoćeš da znaš ko plaća bolje.”\n\nKele ti pruži čašu.\n\n„Imamo posao.”\n\nRadan zatvori vrata krčme ramenom.\n\nNe naglo.\n\nSamo dovoljno da znaš da je izbor već postao manji.\n\nMali Radojica nastavi:\n\n„Devojčica je videla tovar. Krčmarica ima knjižicu. Jana ima usta. Ti imaš lice čoveka koji je izašao iz sela gde ljudi više ne proveravaju grobove.”\n\nNagne se bliže.\n\n„Takva lica se plaćaju.”';

  @override
  String get sceneSevenBandQuestCommitOutput =>
      '„Šta dobijam?”\n\nMali Radojica se nasmeje prvi put otkako ga znaš.\n\n„Eto. To je pitanje odraslog čoveka.”\n\nIzvadi mali kožni smotuljak: dva srebrnjaka, paklc, komad voska sa crkvenim pečatom i drveni žeton sa urezanim znakom puta.\n\n„Novac za sada. Alat za večeras. I znak da te naši ljudi ne oderu pre nego što pitaju ko si.”\n\nKele digne čašu.\n\n„Za novog prijatelja.”\n\nKrčmarica na drugom kraju sobe okrene glavu.\n\nNe vidiš joj lice.\n\nMožda je bolje.';

  @override
  String get sceneSevenBandQuestDoubleAgentOutput =>
      'Uzimaš čašu.\n\nNe piješ odmah.\n\nMali Radojica to primeti, ali ne kaže ništa.\n\n„Dobro”, kažeš. „Pokažite mi tovar.”\n\nKele se nasmeje. Radan izgubi interesovanje. Mali Radojica ostane na tebi još jedan trenutak.\n\nMožda zna.\n\nMožda samo dovoljno dugo živi sa izdajnicima da mu svako lice liči na budući problem.\n\nAli vrata se otvore.\n\nA iza vrata je put do Mile.';

  @override
  String get sceneSevenDoubleAgentRescueMilaOutput =>
      'Dovedu te do Mile zato što misle da si već kupljen.\n\nSamo zato ovo uopšte može da uspe.\n\nMali Radojica se okrene ka sanducima. Kele gleda tvoje ruke, ne dete. Radan čuva vrata jer je čuvanje vrata onaj deo razmišljanja koji razume.\n\nIzdaju napraviš tako da liči na poslušnost: podigneš jednu obeleženu bocu, pustiš je da sklizne, i dok Kele psuje zbog prosutog, presečeš Mili konopac iza reda džakova.\n\n„Bočna kapija”, šapneš. „Ne ognjište. Ne glavna soba. Trči kad se pomerim.”\n\nOnda se pomeriš.\n\nNe herojski. Ne čisto. Samo dovoljno rano da njihov plan zakasni za jedan dah.';

  @override
  String get sceneSevenRobEveryoneOutput =>
      'U haosu je najlakše biti principijelan čovek.\n\nDrugi najlakši izbor je biti brži od svih.\n\nUzimaš bandin smotuljak. Uzimaš krčmaričinu knjižicu. Iz ugljare uzimaš ono što zvecka i ono što otvara brave.\n\nMilu ostavljaš tamo gde je još diše.\n\nJanu ostavljaš tamo gde još veruje da neko može da se vrati.\n\nMali Radojica će misliti da ga je izdala krčmarica. Krčmarica će misliti da je Jana progovorila. Jana će znati samo da se vrata nisu otvorila.\n\nDok izlaziš na zadnji put, shvataš da ti je torba teža.\n\nA ti lakši.\n\nTo je znak da si izgubio nešto što nije imalo težinu.';

  @override
  String get sceneSevenHandMilaToBuyerOutput =>
      'Kupac ne izgleda kao čudovište.\n\nTo je najgore.\n\nČizme su mu čiste. Nokti uredni. Kaput suv iako kiša još pada po krovu ugljare. Kada pogleda Milu, ne pogleda dete.\n\nPogleda problem koji menja vlasnika.\n\nMali Radojica primi novac.\n\nKele ne priča.\n\nRadan drži vrata.\n\nMila te gleda samo jednom.\n\nNe moli.\n\nVeć je naučila da molbe traže ljude, a u ovoj sobi ih nema dovoljno.\n\nKupac kaže:\n\n„Pametno. Svedoci su skupi dok su živi.”\n\nTada shvatiš da nikada nećeš znati da li je to bila pohvala ili pretnja.';

  @override
  String get sceneSevenTavernkeeperAfterHumiliationOutput =>
      'Krčmarica te pogleda tek kada muškarci odu dovoljno daleko da mogu da se prave da nisu slušali.\n\n„Treba ti soba?” pita.\n\nGlas joj je ravan.\n\n„Informacija.”\n\n„Onda si već platio pogrešnim ljudima.”\n\nOkrene se da ode, pa stane.\n\n„Ali možda si baš zato koristan.”\n\nPogleda Janu u crvenom šalu, zatim zadnja vrata.\n\n„Njeno dete je videlo nešto. Banda hoće da nestane. Ja hoću da znam šta je videlo pre nego što ga prodaju, zakopaju ili vrate dovoljno uplašeno da ćuti.”\n\n„Zašto bih ti pomogao?”\n\n„Ne bi meni.”\n\nNjene oči se najzad vrate na tvoje.\n\n„Pomogao bi sebi da saznaš zašto ljudi sa crkvenim voskom plaćaju drumskim psima.”';

  @override
  String get sceneSevenDemandIntimatePaymentExpandedOutput =>
      'Pustiš da srebro ostane između vas.\n\n„Više od novca.”\n\nJana se ukoči.\n\nNije iznenađena.\n\nTo je gore.\n\nIznenađenje bi značilo da svet još nije uspeo da joj objasni sve načine na koje pomoć postaje dug. Ovako samo spusti pogled na Milu, koja je zaspala sklupčana pored ognjišta, jednom rukom stežući Janin šal kao da je konopac nazad iz noćne more.\n\n„Kad ona zaspi dublje”, kaže Jana.\n\nU tome nema poziva.\n\nSamo zatvaranje unutrašnjih vrata.\n\nKasnije, soba iznad krčme miriše na dim, mokru vunu i jeftin sapun. Sveća gori nisko, pa se senke pomeraju preko zidova kao ljudi koji ne žele da budu viđeni. Jana skida crveni šal poslednji, ne zato što joj treba, nego zato što je jedini deo nje koji još liči na izbor.\n\nNe govori mnogo.\n\nNi ti.\n\nPostoje trenuci kada telo pokušava da bude glasnije od savesti. Toplina, blizina, dah koji se lomi o vrat, prsti koji traže oslonac u nečemu što nije nežnost. Sve je stvarno, i baš zato ne uspeva da postane uteha.\n\nNežnost ne dolazi. Ne na način na koji bi mogla da spase bilo šta. Dolazi samo ritam, sve brži i sve tvrđi, kao da oboje pokušavate da pobegnete iz sopstvene kože i nalazite samo tuđu.\n\nOnda, u trenutku kada telo hoće da potopi misao, vidiš znak.\n\nVisoko na njenom kuku, napola skriven starim ožiljkom i ivicom tkanine: krug presečen tankom linijom.\n\nNije ukras.\n\nNije slučajnost.\n\nSvet se izoštri tako naglo da ti se želudac okrene.\n\nFizički nadražaj i psihički udar sudare se u istoj milisekundi. Telo ti se zgrči u brutalnom spazmu, ali um ne ode za njim. Um ostane zakucan za znak.\n\nU tačno onom trenutku kada provaljena brana zaborava puca i hladna sećanja počinju nasilno da ti se ubrizgavaju u svest, tvoje telo odgovara sopstvenom provalom — slepom, životinjskom, ponižavajuće živom.\n\nDve erupcije u istom dahu – dok ti u glavi odzvanja jeziva zakletva tvog reda, ti se grčevito prazniš u njenom mesu, razapet između apsolutnog terora i sirove ekstaze.\n\nFlešbek ne dođe kao slika.\n\nDođe kao komanda.\n\nCrveni šal na podu.\n\nPepeo u plitkoj činiji.\n\nŽenski glas, mlađi od Janinog, ali sa istim umorom u kostima:\n\n„Ne odgovaraj kada šapuće.”\n\nTvoja ruka crta presečeni krug u pepelu. Ne kao neko ko uči znak. Kao neko ko ga ponavlja po hiljaditi put.\n\nDruga ruka - nije tvoja, ili jeste - zatvara ti šaku preko pepela.\n\n„Ako se setiš pre vremena, vratiće te nazad.”\n\nOnda sećanje pukne.\n\nSoba se vrati.\n\nJana te gleda bez pitanja. To je najgore od svega. Ne zato što ne vidi da si se promenio, nego zato što je naučila da muškarci često donesu svoje duhove u njen krevet i ostave ih njoj da ćuti pored njih.\n\nPosle svega, jasnoća dođe hladna.\n\nNe kao krivica. Krivica je previše ljudska.\n\nOvo je praznina u kojoj odjednom vidiš red stvari: znak na ključu, znak na tkanini kod pećine, znak na njenoj koži. Neko nije samo prolazio kroz ova mesta. Neko ih je obeležavao ljudima.\n\nA ti si možda bio jedan od njih.\n\nJana navuče šal nazad preko ramena.\n\n„Videla sam taj izraz i ranije”, kaže.\n\n„Gde?”\n\n„Na ljudima koji shvate da nisu prvi put uradili nešto što mrze.”';

  @override
  String get sceneSevenDemandIntimatePaymentHideoutOutput =>
      'Skrovište smanjuje svaki zvuk.\n\nMila spava iza naslaganih obruča za burad, sa Janinim šalom pod obrazom. Srebro čeka na gajbi između vas.\n\n„Više od novca”, kažeš.\n\nJana prvo pogleda ka kapku, pa ka ćerki, kao da meri koja opasnost još može da se preživi.\n\n„Ne ovde”, kaže. „Ne tamo gde može da se probudi i nauči još jednu cenu.”\n\nIza stare prese postoji zavesom zaklonjen ugao. Nema kreveta. Samo ćebad, prašina i nisko grebanje kiše iznad izgorele šupe.\n\nNišta u tome ne liči na pobedu. Kada se završi, Jana leži mirno dok ti se disanje ne promeni, pa dodirne znak visoko na kuku kao da je znala da će ga tvoje oči naći.\n\nKrug presečen linijom.\n\nFlešbek se otvori u tami ispod puta, mekši po obliku i gori po značenju: crveni šal, pepeo u plitkoj činiji, glas koji te upozorava da ne odgovaraš kada šapuće.\n\nJana ne pita čega si se setio.\n\nNa ovom mestu dugovi se razmiruju tiho, jer buka je način na koji put nalazi ljude.';

  @override
  String get sceneSevenJanaConsensualIntimacyOutput =>
      'Ne tražiš ništa.\n\nZato te Jana kasnije pronađe dok krčma spava.\n\n„Ne mogu da zaspim”, kaže.\n\n„Ni ja.”\n\n„Nisam pitala za pomoć.”\n\n„Znam.”\n\nStoji na vratima dovoljno dugo da oboje možete da promenite smisao trenutka. Kada uđe, ne zatvara vrata odmah. To uradi tek kada vidi da se ne pomeraš prema njoj kao čovek koji misli da mu se nešto duguje.\n\nBliskost koja dođe posle nije čista.\n\nNišta večeras nije čisto.\n\nAli nije računica. Nije nagrada. Nije cena za dete koje diše ispod ćebeta u susednoj sobi. To je dvoje odraslih ljudi koji na kratko pokušavaju da ne budu samo ono što im je svet uradio.\n\nKasnije, dok sveća pada niže, vidiš znak na njenom kuku.\n\nKrug presečen linijom.\n\nDah ti stane.\n\nJana to oseti.\n\n„Znaš ga”, kaže.\n\nNe pita.\n\nFlešbek se otvori mekše nego prošli put, ali dublje.\n\nCrveni šal. Pepeo. Glas koji govori da se na šapat ne odgovara. Tvoja ruka crta znak, pa ga briše pre nego što neko uđe.\n\nKada se vratiš u sobu, Jana sedi pored tebe i gleda u pod.\n\n„Nisam ga birala”, kaže.\n\n„Ko ti ga je dao?”\n\n„Ljudi koji su mislili da telo lakše pamti od jezika.”';

  @override
  String get sceneSevenJanaConsensualHideoutOutput =>
      'Ne tražiš ništa.\n\nZato te Jana kasnije pronađe u dalekom uglu podruma, nakon što Mila najzad prestane da se trza na svaki korak iznad vas.\n\n„Ne mogu da zaspim”, kaže Jana.\n\n„Ni ja.”\n\nSkrovište nema prostora za pretvaranje da je ovo čisto. Ima samo dovoljno prostora za iskrenost, ako oboje govorite tiho.\n\nKada priđe bliže, to nije plaćanje. Nije zahvalnost. Nije sigurnost. To su dvoje ljudi koji pozajmljuju toplinu na mestu napravljenom za bekstvo.\n\nKasnije, pod niskim gredama, vidiš znak na njenom kuku.\n\nKrug presečen linijom.\n\nJana oseti da si stao.\n\n„Znaš ga”, kaže.\n\nSećanje se otvori mirisom pepela i mokre vune. Crveni šal na podu. Ruka koja zatvara tvoju oko znaka pre nego što stigneš da ga obrišeš.\n\nKada se vratiš sebi, Jana je još pored tebe.\n\n„Ljudi se kriju u podrumima”, kaže. „Znakovi se kriju pod kožom. Ni jedno ni drugo ne znači da ih nema.”';

  @override
  String get sceneSevenBestMilaEndingOutput =>
      'Mila zaspi sa licem u Janinom krilu.\n\nJana ne spava.\n\nKrčmarica spusti činiju supe na sto bez reči, zatim još jednu ispred tebe. To je prva stvar u ovoj krčmi koju ti niko nije naplatio.\n\n„Mali Radojica neće zaboraviti”, kaže ona.\n\n„Ni ja.”\n\n„Dobro. Onda ste isti u jednoj korisnoj stvari.”\n\nJana pogleda knjižicu dugova, plavu traku i dete koje diše.\n\n„Šta sad?”\n\nKrčmarica zaključa vrata.\n\n„Sad čekamo da ljudi koji misle da poseduju put shvate da put ima i drugu stranu.”';

  @override
  String get sceneSevenMilaSavedBandSurvivesOutput =>
      'Mila je živa.\n\nTo je dovoljno za Janu.\n\nNije dovoljno za sobu.\n\nMali Radojica više nije za šankom. Keleov smeh je nestao iz krčme. Radanova stolica ostala je prevrnuta, kao obećanje da će se neko vratiti da je ispravi tuđom glavom.\n\nKrčmarica ne kaže da si uradio pravu stvar.\n\nKaže:\n\n„Zaključaj vrata kad spavaš.”\n\nU ovakvom mestu to je skoro isto.';

  @override
  String get sceneSevenMilaReturnedCorruptRewardOutput =>
      'Mila spava.\n\nJana ne.\n\nNovac je i dalje na stolu, netaknut. Izgleda sitno u poređenju sa onim što si tražio umesto njega.\n\n„Ljudi vole da misle da se zlo prepoznaje”, kaže Jana tiho. „Rogovi. Smrad. Crne oči.”\n\nPogleda te.\n\n„Lakše bi bilo da je tako.”\n\nNe odgovaraš.\n\nNema odgovora koji ne traži da budeš bolji nego što si bio.';

  @override
  String get sceneSevenBandEndingOutput =>
      'Krčma ostane iza tebe osvetljena i mala.\n\nU torbi imaš novac. U rukavu paklc. U džepu žeton puta.\n\nIza jednog zida Jana uči kako zvuči tišina posle poslednje nade.\n\nIza drugog, krčmarica broji šta joj je ostalo od mesta koje je nekad bilo njeno.\n\nMali Radojica hoda pored tebe kao čovek koji ne žuri jer zna da će put čekati.\n\n„Prvo pravilo”, kaže. „Ne nosi tuđu krivicu ako možeš nekome da je prodaš.”\n\nKele se nasmeje.\n\nTi ne.\n\nJoš uvek.';

  @override
  String get sceneSixChoiceBackDownSecondBear =>
      'Stani mirno i pusti ga da prođe';

  @override
  String get sceneSixSecondBearBackDownOutput =>
      'Ne posežeš za oružjem. Medved te odmeri, zatim prođe toliko blizu da osetiš njegov dah. Šuma ga primi nazad, a tebe ostavi živog.';

  @override
  String get sceneSixChoiceUseArmorAsBait => 'Iskoristi oklop kao mamac';

  @override
  String get sceneSevenChoiceTalkToBert => 'Razgovaraj sa Malim Radojicom';

  @override
  String get sceneSevenTalkToBertOutput =>
      'Mali Radojica govori tiše od ostalih. Kele se smeje umesto njega, a Radan čuva vrata. Ne mora niko da ti objasni ko odlučuje kada čovek nestane.';

  @override
  String get sceneSevenChoiceAskBandAboutRoad => 'Pitaj bandu za put';

  @override
  String get sceneSevenAskBandAboutRoadOutput =>
      'Mali Radojica kaže da put kroz Dolinu još postoji, ali prećuti ko ga naplaćuje. Kele pomene ugljaru, pa se brzo vrati čaši. Poluistina je ipak trag.';

  @override
  String get sceneSevenChoiceDrinkWithBand => 'Pij sa njima';

  @override
  String get sceneSevenDrinkWithBandOutput =>
      'Piće olabavi Keleov jezik i njegove džepove. Priča o kocki, bravama i detetu koje je videlo pogrešna kola. Mali Radojica pamti koliko piješ.';

  @override
  String get sceneSevenChoiceAskBandAboutMila => 'Pitaj bandu direktno za Milu';

  @override
  String get sceneSevenAskBandAboutMilaDirectOutput =>
      'Keleov osmeh ostane predugo na licu. Mali Radojica kaže da ne poznaje dete, a Radan već gleda prema zadnjim vratima. Pitanje ti je dalo odgovor i napravilo metu.';

  @override
  String get sceneSevenChoiceTalkDownBand => 'Zadrži ih govorom';

  @override
  String get sceneSevenChoiceLetBandSearch => 'Pusti ih da te pretraže';

  @override
  String get sceneSevenChoiceHideKnife => 'Sakrij nož od njih';

  @override
  String get sceneSevenHideKnifeFromBandOutput =>
      'Spuštaš šaku preko drške pre nego što Kele priđe. Jedan korak, jedna laž i pravi ugao tela dovoljni su da njegov pogled sklizne dalje. Nož ostaje tvoj, a Milišino ime još nema telo.';

  @override
  String get sceneSevenChoiceKnifeTruth => '„Našao sam ga kod mrtvog čoveka.”';

  @override
  String get sceneSevenChoiceShowLetter => 'Pokaži ljubavno pismo';

  @override
  String get sceneSevenChoiceLieBoughtKnife => 'Slaži da si kupio nož';

  @override
  String get sceneSevenChoiceClaimKilledFriend => 'Reci da si ga ubio';

  @override
  String get sceneSevenChoiceShowStrangeKey => 'Pokaži tamni ključ';

  @override
  String get sceneSevenChoiceStealBobbyPin => 'Ukradi Keleov paklc';

  @override
  String get sceneSevenChoiceGambleBobbyPin => 'Osvoji paklc na kocki';

  @override
  String get useRoadBobbyPinOutput =>
      'Tuđ paklc radi čistije od tvog alata. To nije tvoj rad, ali brava ne zna razliku.';

  @override
  String get sceneSevenChoiceAskJanaLastSeen =>
      'Pitaj Janu kada je poslednji put videla Milu';

  @override
  String get sceneSevenChoiceAskJanaTruth => 'Pitaj šta ti nije rekla';

  @override
  String get sceneSevenChoiceTalkTavernkeeper => 'Razgovaraj sa krčmaricom';

  @override
  String get sceneSevenChoiceAcceptTavernkeeperQuest =>
      'Izvuci knjižicu dugova kao dokaz';

  @override
  String get sceneSevenChoiceInspectRibbon => 'Pregledaj plavu traku';

  @override
  String get sceneSevenChoiceInspectAsh => 'Pregledaj pepeo iz lule';

  @override
  String get sceneSevenChoiceInspectTracks => 'Pregledaj tragove kola';

  @override
  String get sceneSevenChoiceSearchStable => 'Pretraži štalu';

  @override
  String get sceneSevenChoiceUnlockShedBobbyPin => 'Otvori ugljaru paklcem';

  @override
  String get sceneSevenChoiceUnlockShedKey =>
      'Otvori ugljaru krčmaričinim ključem';

  @override
  String get sceneSevenChoiceForceShed => 'Razvali vrata ugljare';

  @override
  String get sceneSevenChoiceTellMilaMotherKnows => '„Zna. Traži te.”';

  @override
  String get sceneSevenTellMilaMotherKnowsOutput =>
      '„Zna. Traži te.” Mila tek tada dozvoli sebi jedan kratak jecaj. Veruje ti dovoljno da ustane.';

  @override
  String get sceneSevenChoiceWarnMila => '„Ćuti ako hoćeš da preživiš.”';

  @override
  String get sceneSevenWarnMilaOutput =>
      'Mila klimne bez pitanja. Poslušaće te, ali sada te se plaši skoro koliko i ljudi iza vrata.';

  @override
  String get sceneSevenChoiceAskMilaSaw => 'Pitaj Milu šta je videla';

  @override
  String get sceneSevenChoiceRescueFight => 'Izvuci Milu borbom';

  @override
  String get sceneSevenChoiceRescueStealth => 'Izvuci Milu neprimećeno';

  @override
  String get sceneSevenChoiceRescueDeception => 'Prevari bandu pričom o kupcu';

  @override
  String get sceneSevenChoicePayBandForMila => 'Plati bandi za Milu';

  @override
  String get sceneSevenChoiceSellMilaToBand => 'Prodaj Milu Malom Radojici';

  @override
  String get sceneSevenChoiceDoubleAgentRescueMila =>
      'Izdaj bandu i izvedi Milu';

  @override
  String get sceneSevenChoiceBandCommit => 'Stvarno stani uz bandu';

  @override
  String get sceneSevenChoiceBandDoubleAgent => 'Prihvati posao da ih izdaš';

  @override
  String get sceneSevenChoiceRobEveryone => 'Izdaj i Janu i bandu';

  @override
  String get sceneSevenChoiceHandMilaBuyer => 'Predaj Milu kupcu';

  @override
  String get sceneSevenChoiceConsensualIntimacy =>
      'Ostani sa Janom kada sama dođe';

  @override
  String get sceneSevenJanaExtendedIntroOutput =>
      'Jana ne liči na ženu koja čeka spas.\n\nLiči na ženu koja je već prebrojala sve ljude u sobi i zaključila da joj nijedan ne pripada.\n\nCrveni šal nosi nisko preko ramena. Nije ukras. Previše je pažljivo namešten, kao zastor na prozoru kroz koji ne želiš da neko gleda. Na licu ima boje, ali ne dovoljno da sakrije umor. Oči su joj našminkane tamno, ne da bi bile lepše, nego da bi ljudi teže videli koliko je dugo budna.\n\n„Ako si došao da pitaš koliko koštam, pitaj kad mi dete bude živo”, kaže.\n\nNe kaže to glasno.\n\nNe mora.\n\nU krčmi postoje rečenice koje svi čuju i kada se šapuću.';

  @override
  String get sceneSevenBandArrivesAtCoalShedOutput =>
      'Razgovor prekine škripanje mokrog šljunka ispred ugljare. Jedan par koraka stane kod vrata. Drugi se pomeri ispod prozora. Treći ostane dalje, tamo gde čovek može da motri oba izlaza. Keleov glas prođe kroz drvo: „Dug razgovor za nekoga ko je došao samo po ugalj.” Mali Radojica mu kaže da ćuti. Kvaka počne da se okreće. Došli su po Milu.';

  @override
  String get sceneEightTitle => 'Scena 8 - Pesma kod starog gaza';

  @override
  String get sceneEightBody =>
      'Put od krčme spušta se u Dolinu pre nego što ti Dolina pokaže ijednu kuću.\n\nNajpre dođe voda. Čuješ je iza vrba i visoke trske: spor, težak tok koji melje kamen bez žurbe. Blato se hvata za čizme, a vazduh miriše na rečne školjke, mokro drvo i nešto slatkasto što ne pripada vodi.\n\nOnda čuješ pesmu. Glas je dovoljno dobar da na trenutak zaboraviš koliko je put prazan. Iza krivine stoje prevrnuta trgovačka kola. Roba je razbacana, ali nije potpuno odnesena. Na osovini sedi mršav muškarac u nekada skupom zelenom kaputu. Na usni mu je krv, a u ruci tambura sa puknutom žicom.\n\n„Nešo”, kaže. „Ali Nešo je za majke, dugove i ljude koji hoće da me uhapse. Ti me zovi Šonelica.” Pogleda put iza tebe, pa iza sebe. „A sada, pošto smo prijatelji, pomozi mi da vratim sestru pre nego što počnem da izgledam očajno.”';

  @override
  String get sceneEightChoiceObserveShonelica =>
      'Osmotri čoveka i kola pre nego što priđeš';

  @override
  String get sceneEightObserveShonelicaOutput =>
      'Ne prilaziš odmah. Čovek peva glasno, ali stopalom ne prati ritam; pogled mu stalno odlazi ka vrbama. Na kolima su ostale dve kese bakra koje obični razbojnici ne bi prevideli. Uzeli su nekoga i jednu malu torbu. Ostalo su razbacali da napad izgleda jednostavnije nego što jeste.';

  @override
  String get sceneEightChoiceAskWhatHappened => '„Šta se dogodilo?”';

  @override
  String get sceneEightAskWhatHappenedOutput =>
      '„Četvorica”, kaže Nešo. „Dvojica su držala mene, četvrti Dunju. Moju sestru.” Ona ga je gurnula pod kola, pa su je vezali i odveli prema vodi. Osmeh mu ostane, ali glas više ne glumi. „Nisu uzeli srebro.”';

  @override
  String get sceneEightChoiceAskNickname => '„Zašto sebe zoveš Šonelica?”';

  @override
  String get sceneEightAskNicknameOutput =>
      '„Zato što Nešo zvuči kao čovek koji ti duguje dve pare i izvinjenje. Šonelica zvuči kao čovek kome ćeš oprostiti obe stvari.” Pogleda te od čizama do lica. „A ti izgledaš kao čovek kome bi dobro došlo ime koje je sam izabrao.” Rečenica te pogodi na mestu koje nije rana. Dovoljno je pametan da ne pita.';

  @override
  String get sceneEightChoiceRobShonelica => 'Opljačkaj ga i nastavi';

  @override
  String get sceneEightRobShonelicaOutput =>
      'Skidaš mu kesu sa pojasa i uzimaš bakar, srebrnu kopču i poslednju celu bočicu mirisa. Kada posegneš za tamburom, privuče je grudima. „Ovo ne vredi ništa.” — „Onda je nećeš žaliti.” Dok odlaziš, ne peva. Iza tebe ostanu čovek bez sestre i pesma bez glasa.';

  @override
  String get sceneEightChoiceRefuseQuest => '„Nemam vremena.”';

  @override
  String get sceneEightRefuseQuestOutput =>
      'Nešo klimne kao da si mu rekao koliko je sati. „Niko nema vremena dok ne nestane neko njihov.” Kada kreneš dalje, pesma se vrati iza tebe. Sada je lošija, ne zato što mu je glas slabiji, nego zato što zna da ga niko ne sluša.';

  @override
  String get sceneEightChoiceAcceptForPayment => '„Pomoći ću, ako platiš.”';

  @override
  String get sceneEightAcceptForPaymentOutput =>
      'Nešo ne pokušava da se uvredi. „Imam šest srebrnjaka, dve kopče koje mogu da prodam kao srebro ljudima koji ne grizu metal i dug jednog gostioničara u Donjoj Dolini.” Pruži ti ruku. „Vrati Dunju živu i možeš da biraš kojim delom moje budućnosti ćeš se naplatiti.”';

  @override
  String get sceneEightChoiceAcceptWithoutPayment =>
      '„Pomoći ću. Zadrži novac.”';

  @override
  String get sceneEightAcceptWithoutPaymentOutput =>
      'Nešo te prvi put gleda bez osmeha. „Nemoj čoveku poput mene da daš razlog da ti veruje. Posle postanemo naporni.” Uzme tamburu i ustane uprkos bolu. „Dobro. Onda plaćam time što idem s tobom.”';

  @override
  String get sceneEightChoiceAskKidnappers => 'Pitaj za napadače';

  @override
  String get sceneEightAskAboutKidnappersOutput =>
      'Jedan je bio krupan, jedan je kašljao, a jedan mirisao kao spaljen med. Četvrti je imao ožiljak preko leve obrve i sede vlasi samo na jednoj strani glave. Zvali su ga Vidan. Ime ne otvori sećanje, ali nešto u stomaku odgovori pre uma: prepoznavanje bez slike.';

  @override
  String get sceneEightChoiceAskDunjaBag => 'Pitaj šta je Dunja nosila';

  @override
  String get sceneEightAskAboutDunjaBagOutput =>
      'Uzeli su samo Dunjinu žutu torbu. U njoj su bili konac, igle, boje, ogledalo i modra so koju koristi za platno i protiv buđi. Srebro i mirisi su ostali. Uzeli su ženu i nešto što većina ljudi ne bi znala da proda. Napad sada ima oblik, ali još nema razlog.';

  @override
  String get sceneEightChoiceSearchCart => 'Pretraži kola i zemlju';

  @override
  String get sceneEightSearchCartOutput =>
      'U tragovima nalaziš bledo blato od drobljenih rečnih školjki, mokro seme trske i pocepan rukav sa crnom smolom koja miriše na slatkast dim. „To nije duvan”, kaže Nešo. „Znam kako ljudi izgledaju kada ga previše udahnu.”';

  @override
  String get sceneEightChoiceFollowTrail => 'Prati tragove kroz vrbe';

  @override
  String get sceneEightFollowPartialTrailOutput =>
      'Tragovi nestaju tamo gde je neko posuo pepeo po vlažnoj zemlji, ali tanke mrlje smole ostaju na granama. Iza poslednje vrbe ugledaš nakrivljenu šupu. Iza nje, skrivena pletenom ogradom, raste bašta: previše zelena i previše pažljivo sakrivena.';

  @override
  String get sceneEightChoiceApproachTomaHut => 'Priđi nakrivljenoj šupi';

  @override
  String get sceneEightApproachTomaHutOutput =>
      'Starac te dočeka pre vrata, sa motikom u jednoj i glinenom lulom u drugoj ruci. Dim miriše isto kao rukav kod kola. „Izgubili ste put.” Nešo pogleda uredne redove iza ograde. „A vi ste pronašli leto.” Starac gleda samo tebe. Motika mu se pomeri kao upozorenje.';

  @override
  String get sceneEightChoiceAskTomaGarden => 'Pitaj Tomu o bašti';

  @override
  String get sceneEightAskTomaGardenOutput =>
      'Toma tvrdi da gaji lek, ali krajnji redovi trule. „Treba mi modra so da zaustavim gljivu.” Nešo prestane da se osmehuje. „Dunja ju je nosila.” Starčeva ruka stegne motiku, ne zato što zna Dunju, nego zato što zna ko bi tražio ono što je nosila.';

  @override
  String get sceneEightChoiceInspectGarden => 'Pregledaj biljke';

  @override
  String get sceneEightInspectTomaGardenOutput =>
      'Spolja rastu nana, pelin i stolisnik, taman da pogled sa puta dobije očekivan odgovor. Iza njih su voštane stabljike zasečene pri dnu. Iz rana se skuplja tamna smola. Toma ih ne bere kao lek. Muze ih. Jedan kolač smole umotan je u istu masnu tkaninu kao rukav kod kola.';

  @override
  String get sceneEightChoiceSearchTomaHut => 'Pretraži šupu';

  @override
  String get sceneEightSearchTomaHutOutput =>
      'Ispod pogrešne podne daske nalaziš vagu, olovne tegove, voštane paketiće i mapu dve rascepljene vrbe pored vode. Na poleđini piše: „četiri kolača — stari gaz; dve kesice — čovek sa ožiljkom; modra so — dvostruka mera”. Toma stane na vrata. „Ne znaš šta gledaš.” — „Znam dovoljno.”';

  @override
  String get sceneEightChoiceConfrontTomaTrade => '„Kome prodaješ Sanovnik?”';

  @override
  String get sceneEightConfrontTomaTradeOutput =>
      'Toma priznaje da pravi smolu za ljude sa reke. Banditima je rekao da putujući farbari nose modru so i da bi za punu kesu dao dvostruku meru. „Nisam rekao da uzmu ženu.” Nešo mu priđe. „Samo si im opisao koju torbu da traže.” Toma nema odgovor koji ga oslobađa.';

  @override
  String get sceneEightChoiceThreatenTomaGarden =>
      'Zapreti da ćeš spaliti zasad';

  @override
  String get sceneEightThreatenTomaGardenOutput =>
      'Držiš ugašenu lampu iznad suvog platna. „Jedna varnica i sve što si sakrio vidi pola Doline.” Motika mu ispadne. „Stari skelski logor. Severna obala. Dve vrbe rascepljene gromom. Vidan vodi ljude.” Toma spusti pogled kada kažeš da Dunja nije roba. „Njemu jeste.”';

  @override
  String get sceneEightChoiceBargainToma => 'Obećaj modru so ako Dunja preživi';

  @override
  String get sceneEightBargainWithTomaOutput =>
      '„Ako je vratimo živu, razgovaraćeš sa njom. Ako ne, nećeš dobiti ni zrno.” Toma izračuna vrednost svog zasada i pokaže mapu starog gaza. Upozori vas na zvonce vezano za trsku. Napolju Nešo kaže: „Nisi obećao da ćeš mu dati so.” — „Obećao sam razgovor.”';

  @override
  String get sceneEightChoiceMakeTomaUnderstand =>
      '„Nisu uzeli torbu. Uzeli su ženu.”';

  @override
  String get sceneEightMakeTomaUnderstandOutput =>
      '„Nisam znao”, kaže Toma. „Sada znaš. To menja ono što uradiš sledeće.” Starac najzad daje lokaciju starog gaza i mali nož za kalemljenje. Kaže da kavez ima mekanu osovinu. Nešo ne zahvaljuje; Toma to nije zaslužio. Ali uzima nož.';

  @override
  String get sceneEightChoiceFindCamp => 'Pronađi stari gaz';

  @override
  String get sceneEightFindRiverCampOutput =>
      'Na severnoj obali dve vrbe rascepljene gromom kriju stari skelski logor: četiri čoveka, dve kolibe, ugašen čamac i kavez od delova trgovačkih kola. Dunja sedi unutra, vezana ali uspravna. Pored vatre stoji Vidan. Kada se okrene, nešto u tebi se pomeri pre nego što mu vidiš lice. Tvoje telo ga se seća.';

  @override
  String get sceneEightChoiceObserveCamp => 'Osmotri logor';

  @override
  String get sceneEightObserveBanditCampOutput =>
      'Iz trske učiš raspored četvorice, položaj čamca i trulo uže starog čekrka koje može pasti između vatre i kaveza. Brava je mala, osovina šarke meka. Dunja je već izvukla iglu iz poruba i seče konopac. Ne čeka spas. Pravi vreme.';

  @override
  String get sceneEightChoiceRecognizeVidan =>
      'Pogledaj bandita koji ti je poznat';

  @override
  String get sceneEightRecognizeVidanOutput =>
      'Vidan tri puta dodirne dršku noža i svet se preklopi: kiša, mokro uže, sanduci zapečaćeni crkvenim voskom. Tvoj stari glas naređuje da poslednji ne pređe. Ruka seče uže; tri sanduka i svetlucave boce nestaju u bujici. Neko viče tvoje ime, ali sećanje ga proguta. Vraćaš se u trsku sa nožem u ruci.';

  @override
  String get sceneEightChoiceAskVidanMemory => '„Odakle se poznajemo?”';

  @override
  String get sceneEightAskVidanMemoryOutput =>
      'Vidan te prepozna. „Sivi gaz. Sedam noći pre crkve. Držao sam skelu za tvoje ljude: čiste čizme, crkveni vosak, sanduci. Onda si presekao uže, spalio knjigu tovara i pustio pola njihovog blagoslova niz vodu.” Mislio je da si mrtav. Sada zna da će mnogi platiti vest da nisu u pravu.';

  @override
  String get sceneEightChoiceShowKeyVidan => 'Pokaži tamni ključ Vidanu';

  @override
  String get sceneEightShowKeyToVidanOutput =>
      'Vidanov osmeh nestane čim vidi tamni ključ. „Skloni ga.” Ostali se smeju dok ih ne ućutka. Ne zna šta ključ otvara, ali zna znak: „Ljudi koji ga nose ne otvaraju vrata. Oni odlučuju ko ostaje iza njih.” Dunja primećuje da vođa prvi put nije siguran.';

  @override
  String get sceneEightChoicePreparedFight => 'Napadni pripremljen';

  @override
  String get sceneEightPreparedFightSuccessOutput =>
      'Ne napadaš četvoricu. Napadaš raspored. Presečeš osigurač i čekrk padne kroz logor. Dunja zabode iglu čuvaru u šaku i napravi ti trenutak. Nešo puknutom tamburom odvlači poglede, a tvoje telo prepoznaje Vidanov lažni napad. Kada borba stane, dvojica su mrtva, treći ne može daleko, a Vidan kleči razoružan. Dunja sama otvara kavez. „Kasnite”, kaže Neši, pa ga zagrli.';

  @override
  String get sceneEightChoiceRecklessFight => 'Napadni bez pripreme';

  @override
  String get sceneEightRecklessFightDeathOutput =>
      'Kreneš pre nego što razumeš gde stoje. To je cela greška. Telo može da pamti borbu, ali ne može da izmisli krv, oklop ni ugao koji nisi pogledao. Padaš u plitku vodu. Iznad čuješ Nešu kako viče Dunjino ime. Vidan kaže: „Trebalo je da ostane mrtav.” Reka odnese ostatak.';

  @override
  String get sceneEightChoiceShonelicaDistract =>
      'Neka Šonelica odvuče pažnju pesmom';

  @override
  String get sceneEightShonelicaDistractionOutput =>
      'Nešo izlazi na stazu sa bezobrazno veselom pesmom. „Tražim četiri razbojnika, jednu sestru i publiku sa niskim kriterijumima!” Dvojica kreću ka njemu, Vidan se okreće, čuvar se smeje. Dunja ne. Čuje da brat peva pogrešan redosled stihova i spušta ruke ka šarki. Spremna je.';

  @override
  String get sceneEightChoiceUnlockCage => 'Otvori kavez paklcem';

  @override
  String get sceneEightUnlockCageOutput =>
      'Paklc uđe u bravu dok Nešo peva. Dunja uhvati vrata pre nego što zaškripe, provuče se kroz trsku i uzme svoju torbu. Vidan se okrene kada joj šal nestane iza vrbe. Prepozna te. Staviš prst na usne kao staru naredbu. Jedan njegov dah ne pozove ostale. To je dovoljno.';

  @override
  String get sceneEightChoiceCutCagePin => 'Preseci osovinu kaveza nožem';

  @override
  String get sceneEightCutCagePinOutput =>
      'Nož ulazi pod mekanu osovinu, a Dunja iglom pritisne sa druge strane. „Na tri.” Osovina pukne pre drugog broja. Dunja se izvuče kroz nemoguć otvor baš kada Nešo promaši ton toliko strašno da smeh bandita pokrije pad metala u blato.';

  @override
  String get sceneEightChoiceNegotiateBlueSalt => 'Pregovaraj preko modre soli';

  @override
  String get sceneEightNegotiateBlueSaltOutput =>
      'Kažeš da Toma bez Dunje neće znati da upotrebi so. „So ubija koren ako je stave pogrešno”, slaže Dunja bez oklevanja. Vidan pušta nju jer mu je živ čovek korisniji od mrtvog, ne zato što je razumeo da je čovek. Banditi i Tomin posao ostaju živi sa njom.';

  @override
  String get sceneEightChoiceRansomDunja => 'Otkupi Dunju';

  @override
  String get sceneEightRansomDunjaOutput =>
      'Stavljaš novac i vrednu opremu u blato između vas. Vidan prebroji sve dva puta i otključa kavez. „Ako progovori o nama—” — „Onda ćeš znati da si je prodao pogrešnom čoveku.” Na trenutak u tvom licu vidi staru uspomenu i pusti Dunju.';

  @override
  String get sceneEightChoiceTakeBanditCut => 'Prihvati Vidanov novac i otiđi';

  @override
  String get sceneEightTakeBanditCutOutput =>
      'Vidan ti baci tešku kesu. Toma dobija so, oni meru, a ti razlog da ne pamtiš obalu. Dunja te gleda kroz rešetke i ne moli. Uzimaš novac dok Nešova pesma iza vrba još veruje da odvlači pažnju za tebe. Ne zna da je trebalo da je odvuče od čoveka u tebi.';

  @override
  String get sceneEightChoiceSpareVidan => 'Poštedi Vidana';

  @override
  String get sceneEightSpareVidanOutput =>
      'Vidan kaže da će mreži javiti da si živ, ali ti daje ime čoveka sa čistim čizmama: Orven, sada u Donjoj Dolini. Skidaš mu nož i puštaš ga. „Još uvek praviš istu grešku”, kaže. „Ostavljaš svedoke.” Nestane pre nego što odlučiš da li je to pretnja ili savet.';

  @override
  String get sceneEightChoiceKillVidan => 'Ubij Vidana';

  @override
  String get sceneEightKillVidanOutput =>
      'Vidan zna odluku pre nego što je pokažeš. „Znao sam da ti nisu uzeli sve.” Ne moli. Završiš brzo. Dok brišeš nož, vrati se slika mlađeg Vidana kraj skele. Tada si ga ostavio živog. Sada ne. Ne znaš koja verzija tebe je bila greška.';

  @override
  String get sceneEightChoiceAskDunjaBlueSalt => 'Pitaj Dunju za modru so';

  @override
  String get sceneEightDunjaBlueSaltRevealOutput =>
      'Dunja istrese prazne kesice iz torbe, zatim raspara porub suknje i izvadi drugi paket modre soli. Lagala je da postoji još kako bi im ostala vrednija živa. „Ko je rekao tim ljudima šta nosim?” pita. Ti i Nešo razmenite pogled. Istina je sada teža od kesice u njenoj ruci.';

  @override
  String get sceneEightChoiceReturnBlueSalt => 'Vrati modru so Dunji';

  @override
  String get sceneEightReturnBlueSaltOutput =>
      'Kesicu pružaš Dunji. Toma će možda izgubiti zasad, a banditi pronaći drugog proizvođača. „Lepo je kada dobro delo reši sve”, dobaci Nešo. Dunja ga udari laktom. „Nije rešilo sve”, kaže, „ali mene jeste.” To je manje od pobede. Dovoljno je.';

  @override
  String get sceneEightChoiceGiveSaltToma => 'Predaj modru so Tomi';

  @override
  String get sceneEightGiveBlueSaltToTomaOutput =>
      'Toma uzme kesicu kao čovek kome si vratio dah. Nešo se više ne osmehuje. „Nije bio njen dogovor.” Toma donese srebro, smolu i znak rečnih kupaca. „Za put.” — „Za tuđu slabost”, odgovori Dunja. Bašta već izgleda zelenije zato što znaš šta će postati.';

  @override
  String get sceneEightChoiceDestroyOperation => 'Uništi so i Tominu baštu';

  @override
  String get sceneEightDestroyTomaOperationOutput =>
      'So prospeš u reku, a lampu baciš samo na skrivene redove, ne na šupu u kojoj su Tomine godine i hrana. Voštani listovi gore slatkim, crnim dimom. „Mogao sam da prestanem”, kaže Toma. „Nisi.” Možda si prekinuo jednu trgovinu, ne celu mrežu, ali ovaj zasad više neće trovati ničiju noć.';

  @override
  String get sceneEightChoiceTakeReward => 'Uzmi obećanu nagradu';

  @override
  String get sceneEightTakeShonelicaRewardOutput =>
      'Nešo položi šest srebrnjaka na sanduk. Ne pregovara i ne podmeće kopču. „Rekao sam šest.” Dunja ponovo zateže žicu tambure; ruke joj drhte, ali čvor drži. Uzimaš novac. „Ne navikavaj se”, kaže Nešo. „Šonelica ima reputaciju.”';

  @override
  String get sceneEightChoiceRefuseLateReward => 'Odbij nagradu na kraju';

  @override
  String get sceneEightRefuseLateRewardOutput =>
      'Srebro ostane na sanduku. Dunja pokušava da ga nazove cenom krvi i opreme, ali odbijaš. Najzad ga vraća u kesu. „Dobro. Onda ćemo ti dugovati uslugu”, kaže. „To je obično skuplje.”';

  @override
  String get sceneEightChoiceAcceptShonelicaContact =>
      'Prihvati Nešovu pesmu i kontakt';

  @override
  String get sceneEightShonelicaAllyOutput =>
      'Nešo ti daje drvenu pločicu sa tamburom. Na pijaci pod tri zvona treba da je pokažeš ženi koja prodaje prazne boce. Dunja popravlja žicu, a Nešo peva o čoveku bez imena koji je presekao reku pre nego što je reka presekla njega. Ne sviđa ti se koliko dobro zvuči, ni što telo prepoznaje melodiju.';

  @override
  String get sceneEightChoiceLeaveForValley => 'Nastavi u Dolinu';

  @override
  String get sceneEightLeaveForValleyOutput =>
      'Reka ostane iza tebe, ali ne i njen zvuk. Sivi gaz. Sedam noći pre crkve. Presekao si uže i neko je zbog toga pokušao da te izbriše. Ispred se kroz maglu pojavljuju krovovi, dimnjaci i tri puta kroz Dolinu. Negde tamo je Orven; negde ljudi možda već znaju da mrtav čovek hoda. Ulaziš bez imena, ali više ne bez traga.';
}
