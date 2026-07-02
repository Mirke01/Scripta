**MP priča**

*Sinhronizovana verzija prema app_sr.arb*

Radni narativni dokument / story bible za mušku kampanju

**Status dokumenta**

Ova verzija zamenjuje zastarele delove iz dokumenta „MP prica.docx” i kao izvor istine koristi MP narativne ključeve iz „app_sr.arb”. UI tekstovi, login ekran, Valerijina kampanja i ostali ne-MP lokalizacioni ključevi nisu ubačeni u glavni narativni tok.

| **Stavka**                  | **Vrednost**                                                                              |
|-----------------------------|-------------------------------------------------------------------------------------------|
| Izvor istine                | app_sr.arb                                                                                |
| Uključeni story opseg       | introScene + sceneOne–sceneSeven                                                          |
| Broj uključenih MP ključeva | 270                                                                                       |
| Stari dokument              | Korišćen kao kontekst za mehaniku, terminologiju i ton, ali je narativ prepisan po ARB-u. |
| Jezik/stil                  | Srpski, ekavica, tamna low-fantasy atmosfera, Tihi glas ostaje diskretan.                 |

# 1.0 Mehanika i narativna pravila

Ovaj deo je usklađen sa trenutnom strukturom priče u ARB-u i prethodnim pravilima projekta: igrač ne dobija klasičan “status ekran” za moral i psihološko stanje, nego kroz izbore i posledice gradi unutrašnji profil protagoniste.

| **Stat** | **Naziv**               | **Funkcija**                                                                                                               |
|----------|-------------------------|----------------------------------------------------------------------------------------------------------------------------|
| EMP      | Empatija                | Raste kada igrač štiti slabije, poštuje mrtve, pomaže deci i bolesnima, ili bira milost umesto koristi.                    |
| RUT      | Surovost / bezobzirnost | Raste kada igrač koristi mrtve i žive kao resurse, preti, manipuliše, ili bira nasilje i korist bez obzira na posledice.   |
| AWR      | Svesnost                | Raste kada igrač povezuje tragove o bolesti, crkvi, Tihom glasu, sopstvenom telu i fragmentima sećanja.                    |
| CNV      | Uverenost / odlučnost   | Raste kada igrač donosi teške odluke bez oklevanja, preuzima rizik i deluje pod pritiskom.                                 |
| INF      | Uticaj                  | Raste sporo, uglavnom kada igrač stekne poverenje, spasi nekoga ili dobije lokalni dokaz/status.                           |
| HP       | Skriveno stanje tela    | Ne prikazuje se numerički. Tekst opisuje slabost, groznicu, ranu, bandažiranje, dejstvo napitka i fizičke posledice borbe. |

**Pravila sinhronizovana sa trenutnim narativom**

- Treće telo u donjoj sobi ne vidi se odmah; otkriva se tek nakon pijenja napitka i ponovnog pretraživanja prostorije.

- Tihi glas se ne objašnjava direktno u početku: prisutan je kroz simbol, ključ, fizičku reakciju, ritam, fragment sećanja i tuđe strahove.

- Crafting ostaje jednostavan: kombinovanje predmeta otključava novu opciju, npr. nož + savijena žica + vosak → paklc.

- Nasilje mora imati cenu. Nenasilni put treba da bude najbolji samo ako je igrač prethodno pokupio i povezao prave tragove.

- ARB tekstovi su u dokumentu zadržani kao trenutna narativna istina; gde postoji više varijanti, dokument ih prikazuje kao odvojene ulazne ili uslovne ishode.

# 2.0 Sadržaj sinhronizovane MP kampanje

1.  Prolog

2.  Scena 1 - Buđenje u donjoj sobi

3.  Scena 2 - Leš kod zida

4.  Scena 3 - Leš kod vrata

5.  Scena 4 - Telo ispod stola

6.  Scena 5 - Stražar i dete

7.  Scena 6 - Stara vodenica

8.  Scena 7 - Krčma kraj puta

# Prolog

ARB naslov: introSceneTitle

**In-game text**

ARB telo: introSceneBody

Postoje mesta koja dugo ne priznaju da se nešto promenilo.

Jutro dođe. Dim se podigne. Zvono pozove.

I svet, na trenutak, izgleda kao da mu treba verovati.

Onda se pojave sitnice.

Kašalj koji traje duže nego što bi smeo.

Vrata koja se zatvore malo ranije.

Majka koja ne pusti dete napolje, ali ne kaže zašto.

Čovek koji se prekrsti dvaput umesto jednom.

Niko ne govori istinu.

Ne zato što je ne zna.

Već zato što bi, izgovorena naglas, postala stvarna.

Pa čekaju.

Čekaju da prođe.

Čekaju da neko drugi prvi prizna.

Ali neka jutra ne popravljaju ništa.

Samo donesu više tišine.

Negde ispod crkve, jedan čovek otvara oči.

Ne zna gde je.

Ne zna svoje ime.

Ne zna ko ga je tu ostavio - ni zašto ga je neko zaključao dole.

Samo oseća hladnoću pod obrazom.

Miris nečega što je predugo bilo zatvoreno.

I krv ispod noktiju koja možda nije njegova.

Neko je zaključao vrata.

Neko je imao razlog.

**Izbor: Nastavi**

ARB: introSceneContinue

UI tranzicija ka Sceni 1.

# Scena 1 - Buđenje u donjoj sobi

ARB naslov: sceneOneTitle

Otvaranje kampanje: protagonista se budi zaključan ispod crkve, bez identiteta, sa ranom i krvavim noktima. Prva soba služi kao tutorial za percepciju, loot, skrivene uslove i izlaz.

**In-game text**

ARB telo: sceneOneBody

Budiš se na kamenu.

Prvo pomisliš da si licem u vodi. Ali nije voda. Kamen je samo hladan i mokar - od vlage, daha, nečega što ne želiš da saznaš.

Pokušavaš da se pomeriš. Telo te jedva sluša.

Ime ti ne dolazi.

Nijedno mesto se ne javlja kad pretražiš pamćenje.

Ostaje samo jedno pitanje: kako si dospeo ovde?

## Mapa izbora i uslova

| **Izbor**                  | **Uslov / status**                                      | **Glavni output key**                                        | **Napomena**                               |
|----------------------------|---------------------------------------------------------|--------------------------------------------------------------|--------------------------------------------|
| Pogledaj sebe              | Dostupno od početka; posle prvog puta se sklanja.       | sceneOneLookAtSelfOutput                                     | +AWR; otvara sumnju da MP nije samo žrtva. |
| Pretraži prostoriju        | Prvi put otkriva dva tela; posle napitka otkriva treće. | sceneOneSearchRoomFirstOutput / Repeat / Potion              | Percepcija zavisi od stanja tela.          |
| Pregledaj leš kod zida     | Otključava se nakon pretrage sobe.                      | sceneOneWallCorpsePlaceholder                                | Tranzicija na Scenu 2.                     |
| Pregledaj leš kod vrata    | Otključava se nakon pretrage sobe.                      | sceneOneDoorCorpsePlaceholder                                | Tranzicija na Scenu 3.                     |
| Pokušaj da razvališ vrata  | Više faza; uspeh tek kada je telo dovoljno stabilno.    | sceneOneForceDoorFirst/Second/Repeat/Exhausted/SuccessOutput | Buka menja ulaz u Scenu 5.                 |
| Pokušaj da obiješ vrata    | Zahteva paklc.                                          | sceneOnePickLockOutput                                       | +AWR; tiši izlaz.                          |
| Pokušaj da otključaš vrata | Zahteva odgovarajući ključ.                             | sceneOneUnlockDoorOutput                                     | Čist izlaz iz sobe.                        |
| Pozovi pomoć               | Dostupno od početka; ponavljanje menja tekst.           | sceneOneCallForHelpFirst/RepeatOutput                        | Bez direktnog efekta, ali gradi tenziju.   |
| Pregledaj leš ispod stola  | Tek posle napitka i ponovne pretrage sobe.              | sceneOneThirdCorpsePlaceholder                               | Tranzicija na Scenu 4.                     |
| Izađi napolje              | Tek nakon otvaranja vrata.                              | sceneOneExitPlaceholder                                      | Tranzicija na Scenu 5.                     |

## Tekstovi izbora i ishoda

**Izbor: Pogledaj sebe**

ARB: sceneOneChoiceLookAtSelf → sceneOneLookAtSelfOutput

Spuštaš pogled.

Na sebi imaš grubu seljačku košulju. Rukavi su prekratki. Tkanina grebe na vratu – kao da nije tvoja. Na levom zglobu vidiš svetliji trag oko kože. Tanak, pravilan. Kao da je dugo stajalo nešto što sada nedostaje. Ispod noktiju imaš krv. Ne znaš da li je tvoja.

A onda osetiš tup, tinjajući bol u boku. Kada podigneš rub te tuđe košulje, nailaziš na rasekotinu. Nije duboka, utroba je bezbedna, ali polako i uporno krvari. Pokušavaš da napraviš brzi trzaj u stranu, čisto da proveriš reflekse, ali te oštar bol odmah preseče i natera da se poguriš.

**Izbor: Pretraži prostoriju**

ARB: sceneOneChoiceSearchRoom → sceneOneSearchRoomFirstOutput → sceneOneSearchRoomRepeatOutput → sceneOneSearchRoomPotionOutput

**Logika / efekat:** Prvi tekst otključava tela kod zida i vrata. Repeat varijanta govori da MP još nema dovoljno jasnu percepciju. Potion varijanta otkriva treće telo.

**Varijanta outputa: sceneOneSearchRoomFirstOutput**

Vid ti se polako bistri.

Ne dovoljno da svet postane normalan. Samo dovoljno da prestane da se raspada. Zidovi dobijaju ivice. Pod postaje pod. Vrata postaju vrata.

Sa jasnoćom dolazi i nešto gore.

Uz hladan zid leži telo. Nepomično. Iskrivljeno pod čudnim uglom, kao da ga je neko tu samo odbacio. Drugo sedi pored vrata, glava spuštena na grudi.

Dva tela. Dvoje mrtvih.

Ne izgledaju ti poznato. Tvoje ime i dalje nedostaje. Najgore od svega - ne razumeš zašto baš ti još dišeš.

**Varijanta outputa: sceneOneSearchRoomRepeatOutput**

Pokušavaš da pogledaš pažljivije.

Zvuči lakše nego što jeste. Svaki put kad pomeriš pogled, soba za trenutak krene za njim.

Ništa novo ne vidiš. Ili ne umeš još da gledaš kako treba.

**Varijanta outputa: sceneOneSearchRoomPotionOutput**

Sada vidiš bolje.

I zbog toga primetiš nešto što si pre propustio. Ispod stola, jedva vidljivo u ovoj senci, u ležećem položaju -

Treće telo.

**Izbor: Pokušaj da razvališ vrata**

ARB: sceneOneChoiceForceDoor → sceneOneForceDoorFirstOutput → sceneOneForceDoorSecondOutput → sceneOneForceDoorRepeatOutput → sceneOneForceDoorExhaustedOutput → sceneOneForceDoorSuccessOutput

**Logika / efekat:** Uspešno razvaljivanje vodi ka bučnom ulazu u Scenu 5. Neuspešni pokušaji treba da pojačaju osećaj da je telo trenutno veći problem od same brave.

**Varijanta outputa: sceneOneForceDoorFirstOutput**

Prilaziš vratima. Drvo je debelo, vlažno, ojačano gvozdenim trakama.

Povlačiš jednom. Ne pomera se. Povlačiš jače. Nešto ti se zamuti u stomaku i moraš da se nasloniš celim telom dok ne prođe.

Zaključana su. Sa druge strane.

**Varijanta outputa: sceneOneForceDoorSecondOutput**

Udariš ramenom. Bol ti se razlije niz ruku, tup i dubok. Bele tačke pred očima. Moraš da se uhvatiš za gvozdenu traku da ne padneš.

Vrata nisu jača samo od tebe. Trenutno su jača od tela koje imaš.

Neko nije hteo da izađeš.

**Varijanta outputa: sceneOneForceDoorRepeatOutput**

Znaš da ne možeš. Pokušavaš jer nemaš bolju ideju. Rame bi ti bilo zahvalno kad bi prestao.

**Varijanta outputa: sceneOneForceDoorExhaustedOutput**

Ponovo namestiš rame prema vratima, ali telo odbije pre nego što udarac uopšte počne.

Nemaš više snage za ovo. Ne ovakav. Ne dok se nešto ne promeni.

**Varijanta outputa: sceneOneForceDoorSuccessOutput**

Nasloniš rame na vrata.

Ovog puta svet ne beži od tebe. Noge su ti i dalje slabe, ali slušaju. Ruke ti se tresu, ali ne odustaju.

Udariš jednom. Drvo zastenji. Drugi put ciljaš niže, tamo gde je vlaga pojela ivicu. Ne znaš zašto baš tamo. Samo vidiš da je slabije. Treći udarac razbije nešto u okviru. Ne bravu. Drvo oko nje.

Hladan vazduh uđe kroz pukotinu.

Vrata se otvore dovoljno da se provučeš.

**Izbor: Pokušaj da obiješ vrata**

ARB: sceneOneChoicePickLock → sceneOnePickLockOutput

Guraš žicu u bravu.

Prvi pokret ne uradi ništa. Drugi zapne. Treći skoro slomi žicu.

Onda prestaneš da pokušavaš na silu. Samo slušaš. Metal grebe metal. Negde unutra mali zubac odbija da se pomeri.

Prsti ti se smire. Disanje ti se uspori.

To te uplaši. Čovek koji se probudio među mrtvima ne bi trebalo ovako mirno da obija vrata.

Pritisneš još jednom.

Klik.

Brava popusti. Istog trenutka grubi paklc pukne u njoj. Izvlačiš samo beskorisnu polovinu, ali vrata su otključana.

**Izbor: Pokušaj da otključaš vrata**

ARB: sceneOneChoiceUnlockDoor → sceneOneUnlockDoorOutput

Ključ je hladan i manji nego što si očekivao.

Ne izgleda kao ključ za teška vrata. Više kao ključ za nešto što ne želi da bude primećeno.

Stavljaš ga u bravu. Ulazi bez otpora. Okreneš ga jednom - zatim još malo, dublje nego što bi obična brava dozvolila.

Iza drveta se pomeri nešto teško. Ne samo jezičak brave. Neka unutrašnja prepreka.

Vrata se otključaju.

**Izbor: Pozovi pomoć**

ARB: sceneOneChoiceCallForHelp → sceneOneCallForHelpFirstOutput → sceneOneCallForHelpRepeatOutput

**Varijanta outputa: sceneOneCallForHelpFirstOutput**

Pokušaš da vičeš.

Iz grla izađe samo hrapav zvuk, suv i neprepoznatljiv. Kao da nije tvoj.

Drugi pokušaj je jači. "Heeej!"

Niko ne odgovara.

**Varijanta outputa: sceneOneCallForHelpRepeatOutput**

Zastaješ. Čini ti se da si nešto čuo. Napolju. Ili možda nisi. U ovakvoj tišini teško je znati razliku.

**Izbor: Pregledaj leš kod zida**

ARB: sceneOneChoiceInspectWallCorpse → sceneOneWallCorpsePlaceholder

Klečiš pored tela uz zid.

Ovo vodi ka sceni 2.

**Izbor: Pregledaj leš kod vrata**

ARB: sceneOneChoiceInspectDoorCorpse → sceneOneDoorCorpsePlaceholder

Prilaziš telu pored vrata.

Ovo vodi ka sceni 3.

**Izbor: Pregledaj leš ispod stola**

ARB: sceneOneChoiceInspectThirdCorpse → sceneOneThirdCorpsePlaceholder

Spuštaš se pored tela ispod stola.

Ovo vodi ka sceni 4.

**Izbor: Izađi napolje**

ARB: sceneOneChoiceExitRoom → sceneOneExitPlaceholder

Provlačiš se kroz otvor.

Ovo vodi ka sceni 5.

# Scena 2 - Leš kod zida

ARB naslov: sceneTwoTitle

Leš kod zida uvodi pismo, nož, polovinu prstena i prvi trag ka trgu, redu i Ravnici. Ovo je moralni test odnosa prema mrtvima: čovek ili resurs.

**In-game text**

ARB telo: sceneTwoBody

Čovek kod zida je umro mlad.

Ili je bolest bila dovoljno milostiva da mu ostavi lice.

Leži na boku, jedna ruka ispod kaputa, druga preko stomaka. Kao da čuva nešto što ni smrt nije uspela da mu uzme. Na usnama mu je osušena pena. Na prstima nema prsten. Ali koža na jednom mestu kaže da ga je nekad bilo.

## Mapa izbora i uslova

| **Izbor**               | **Uslov / status**       | **Glavni output key**               | **Napomena**                                    |
|-------------------------|--------------------------|-------------------------------------|-------------------------------------------------|
| Pretraži kaput          | Jednokratni loot.        | sceneTwoSearchCoatOutput            | Dobija se zgužvano ljubavno pismo.              |
| Pročitaj pismo          | Zahteva pismo.           | sceneTwoReadLetterOutput            | +AWR; tragovi: trg, suvi potok, Ravnica, red.   |
| Pretraži čizme          | Jednokratni loot/reveal. | sceneTwoSearchBootsOutput           | Otkriva skriveni nož.                           |
| Uzmi nož                | Zahteva otkriven nož.    | sceneTwoTakeKnifeOutput             | +RUT mali; otključava nasilne opcije kasnije.   |
| Pretraži leš pažljivije | Posle osnovne pretrage.  | sceneTwoSearchCorpseCarefullyOutput | +AWR; dobija se polovina tankog prstena.        |
| Pregledaj leš kod vrata | Dostupno kao prelaz.     | sceneTwoDoorCorpsePlaceholder       | Tranzicija na Scenu 3.                          |
| Ostavi telo             | Uvek dostupno.           | \-                                  | Povratak na Scenu 1; nema posebnog ARB outputa. |

## Tekstovi izbora i ishoda

**Izbor: Pretraži kaput**

ARB: sceneTwoChoiceSearchCoat → sceneTwoSearchCoatOutput

Zavlačiš ruku pod kaput. Tkanina je hladna i tvrda od osušene vlage.

Prsti ti nailaze na presavijen papir.

Pismo. Više puta otvarano.

**Izbor: Pročitaj pismo**

ARB: sceneTwoChoiceReadLetter → sceneTwoReadLetterOutput

Sadržaj pisma:

Ne čekaj me kod trga. Moj muž je zaključao zadnja vrata, a stari Portforio gleda kroz prozor i kad spava.

Ako si još živ kad ovo prođe, idi na suvi potok. Tamo gde se kamen račva, drži se desno do stare vodenice. Iza nje put pada ka Dolini.

Ne dolazi ako kašlješ.

Ne dolazi ako si bio u redu.

**Izbor: Pretraži čizme**

ARB: sceneTwoChoiceSearchBoots → sceneTwoSearchBootsOutput

Jedna čizma mu je labava.

Kada je povučeš, ispadne kratak nož. Nije vojnički. Nije ni kuhinjski. Previše je dobro sakriven da bi bio slučajan.

**Izbor: Uzmi nož**

ARB: sceneTwoChoiceTakeKnife → sceneTwoTakeKnifeOutput

Stavljaš ga kod sebe. Hladan je i lakši nego što izgleda.

**Izbor: Pretraži leš pažljivije**

ARB: sceneTwoChoiceSearchCorpseCarefully → sceneTwoSearchCorpseCarefullyOutput

Moraš da ga okreneš.

To zvuči jednostavno dok ne probaš. Kada ga pomeriš, miris koji izađe iz odeće skoro te obori. Čekaš dok ne prođe, pa nastaviš.

Nešto sklizne ispod njegovog vrata.

Podigneš to sa kamena. Polovina tankog prstena, prekinuta na sredini. Kao da je neko odlomio tačno polovinu i otišao s njom. Na unutrašnjoj strani urezano je samo jedno slovo.

M.

Ne znaš čije je. Ne znaš zašto je ovde.

Ali dok ga držiš, imaš osećaj da je važno.

**Izbor: Pregledaj leš kod vrata**

ARB: sceneTwoChoiceInspectDoorCorpse → sceneTwoDoorCorpsePlaceholder

Prilaziš telu pored vrata.

Ovo vodi ka sceni 3.

**Izbor: Ostavi telo**

ARB: sceneTwoChoiceLeaveBody

Nema posebnog output teksta u app_sr.arb; koristi se tranzicija, povratak ili state promena u kodu.

# Scena 3 - Leš kod vrata

ARB naslov: sceneThreeTitle

Leš kod vrata je čovek koji je skoro uspeo da pobegne. Uvodi ključeve, savijenu žicu, vosak, novac i tamni napitak. Ključni izbor: popiti, sačuvati ili prosuti napitak.

**In-game text**

ARB telo: sceneThreeBody

Drugo telo sedi pored vrata.

Na prvi pogled izgleda kao da se samo naslonio da odmori. Glava mu je pala na grudi, jedna ruka visi niz bok, druga ispružena ka bravi.

Tek kada priđeš bliže, vidiš koliko je očajnički morao da umre.

Nokti su mu polomljeni. Na drvetu ispred njega ostali su kratki, besni tragovi grebanja. U jednoj šaci nešto steže toliko jako da mu se koža oko prstiju osušila u istom položaju.

Bio je blizu vrata.

Previše blizu da bi to bila slučajnost.

## Mapa izbora i uslova

| **Izbor**               | **Uslov / status**                   | **Glavni output key**         | **Napomena**                                                     |
|-------------------------|--------------------------------------|-------------------------------|------------------------------------------------------------------|
| Otvori mu šaku          | Jednokratno.                         | sceneThreeOpenHandOutput      | +LOOT: ključevi; +AWR mali.                                      |
| Pretraži pojas          | Jednokratno.                         | sceneThreeSearchBeltOutput    | +LOOT: tamni napitak, savijena žica, vosak, novac.               |
| Pregledaj savijenu žicu | Posle pretrage pojasa.               | sceneThreeInspectWireOutput   | +AWR; žica sugeriše obijanje brava.                              |
| Pregledaj bočicu        | Posle pretrage pojasa.               | sceneThreeInspectBottleOutput | Otvara izbor popij/sačuvaj/prospi.                               |
| Popij napitak           | Zahteva bočicu.                      | sceneThreeDrinkPotionOutput   | Stabilizuje telo; otključava bolju percepciju i treće telo.      |
| Sačuvaj napitak         | Zahteva bočicu.                      | sceneThreeSavePotionOutput    | Napitak ostaje za kasnije: Una, drugi bolesnici, travarka/lekar. |
| Prospi napitak          | Zahteva bočicu.                      | sceneThreeSpillPotionOutput   | Trajno gubi opcije vezane za napitak.                            |
| Napravi paklc           | Zahteva nož + savijenu žicu + vosak. | sceneThreeCraftBobbyPinOutput | Dobija se paklc; otključava obijanje vrata.                      |
| Ostavi telo             | Uvek dostupno.                       | \-                            | Povratak na Scenu 1; nema posebnog ARB outputa.                  |

## Tekstovi izbora i ishoda

**Izbor: Otvori mu šaku**

ARB: sceneThreeChoiceOpenHand → sceneThreeOpenHandOutput

Prsti su mu ukočeni oko nečega.

Pokušaš prvo lagano, ali mrtvo telo ne popušta. Moraš da mu saviješ prste jedan po jedan. Koža je hladna. Suva.

Kada mu konačno otvoriš šaku, nešto metalno sklizne na kamen.

Ključevi.

Nekoliko je običnih, gvozdenih, potamnjenih od vlage. Jedan je manji, tanak, sa tragom voska pri vrhu. Drugi ima komadić plavog konca vezan oko glave.

Ne znaš koji otvara vrata.

**Izbor: Pretraži pojas**

ARB: sceneThreeChoiceSearchBelt → sceneThreeSearchBeltOutput

Oko pojasa ima tanku kožnu torbicu, vezanu sa unutrašnje strane. Kao da nije želeo da je neko lako nađe.

Unutra pronalaziš nekoliko sitnih novčića, savijenu žicu, komadić tamnog voska i malu staklenu bočicu.

Bočica je zatvorena. Nema oznaku.

Tečnost unutra je gusta i skoro crna. Kada je podigneš prema slabom svetlu, ne presijava se kao voda. Pre se pomera kao nešto živo što spava.

**Izbor: Pregledaj savijenu žicu**

ARB: sceneThreeChoiceInspectWire → sceneThreeInspectWireOutput

Žica je tanka, ali čvrsta. Jedan kraj je savijen pod skoro savršenim uglom.

Ne liči na nešto što se slučajno iskrivilo u torbi.

**Izbor: Pregledaj bočicu**

ARB: sceneThreeChoiceInspectBottle → sceneThreeInspectBottleOutput

Bočica je mala, taman za nekoliko gutljaja. Oko čepa je vosak - previše grubo nanet. Kao da ju je neko zatvorio u žurbi.

Približiš je nosu. Miris je gorak. Biljni. Ispod toga osećaš nešto metalno.

Ne znaš šta je.

Ali tvoje telo kao da ga prepoznaje.

**Izbor: Popij napitak**

ARB: sceneThreeChoiceDrinkPotion → sceneThreeDrinkPotionOutput

Skidaš vosak noktom. Miris postaje jači čim se čep pomeri.

Na trenutak ti se stomak stegne toliko jako da pomisliš da ćeš povratiti pre nego što uopšte progutaš.

Ali ruka se ne zaustavlja.

Piješ.

Ukus je gori nego miris. Gorak, metalan, gust - kao da si progutao zemlju natopljenu krvlju. Zatvaraš oči.

Nekoliko trenutaka ništa.

Onda se soba promeni.

Ne ozdravljaš. Ne nestane slabost. Ne vrati ti se ime. Ali zidovi prestanu da plivaju. Senke se razdvoje. Kamen dobije ivice. Vazduh postane hladan umesto samo težak.

I prvi put od buđenja imaš osećaj da svet stoji mirno dovoljno dugo da ga pogledaš.

**Izbor: Sačuvaj napitak**

ARB: sceneThreeChoiceSavePotion → sceneThreeSavePotionOutput

Ne piješ. Još uvek ne.

Zatvaraš bočicu i stavljaš je kod sebe. Čovek pored tebe imao je ključeve i nije izašao. Možda je imao i razlog zašto ovo nije popio.

Bočica ti ostaje teška u šaci još nekoliko trenutaka nakon što je skloniš.

**Izbor: Prospi napitak**

ARB: sceneThreeChoiceSpillPotion → sceneThreeSpillPotionOutput

Nećeš piti nepoznatu tečnost nađenu kod mrtvog čoveka.

Prosipaš je na kamen. Crna tečnost se razlije sporo, gušće nego što bi trebalo. Gorak, biljni, metalan miris odmah ispuni prostoriju.

Osećaš kao da si upravo bacio nešto što ti je pripadalo.

Ta misao ti se ne sviđa.

**Izbor: Napravi paklc**

ARB: sceneThreeChoiceCraftBobbyPin → sceneThreeCraftBobbyPinOutput

Prisloniš kratak nož uz savijenu žicu i radiš pažljivo, grejući vosak među prstima dok ne uhvati tamo gde metal hoće da sklizne.

Nož ostaje kod tebe. Vosak još može da se koristi. Žica više nije žica.

Grubo je, ali poslužiće kao paklc.

**Izbor: Ostavi telo**

ARB: sceneThreeChoiceLeaveBody

Nema posebnog output teksta u app_sr.arb; koristi se tranzicija, povratak ili state promena u kodu.

# Scena 4 - Telo ispod stola

ARB naslov: sceneFourTitle

Telo ispod stola je skriveno telo vidarice Eleanor. Scena uvodi dokaze o bolesti, običan ključ za izlaz, čudan tamni ključ povezan sa Tihim glasom, zavoj, mast i konac sa tri čvora.

**In-game text**

ARB telo: sceneFourBody

Prilaziš prevrnutom stolu. Nije pao sam od sebe. Drvo je izgrebano, a ugao pod kojim stoji govori ti da ga je neko očajnički povukao - pokušavajući da napravi barikadu, ili štit. Grubo platno prebačeno preko tela ispod stola nije namešteno iz pijeteta. Bačeno je u žurbi. U panici.

Kada ga povučeš, otkrivaš ženu. Njene bujne grudi i obline su u oštrom, gotovo mučnom kontrastu sa smrću koja ispunjava sobu. Kroz glavu ti prolazi cinična misao - ne možeš da veruješ da su ti trebala izoštrena čula od napitka da bi je primetio. Starija je od druge dvojice, u kasnim tridesetim ili ranim četrdesetim, mada ova bolest ima brutalnu naviku da krade godine pre nego što ukrade dah.

Ne nosi odoru časne sestre, ali ni dronjke obične seljanke. Oko pojasa joj je čvrsto vezana platnena torbica. Ruke su joj umrljane žutim i zelenim sokovima - poslednje što je dodirivala bio je život iz biljaka, a ne sklopljene ruke u molitvi. Na vratu nema verski lanac, ali na zglobu nosi grubi konac sa tri specifična čvora. Nešto ti govori da to nije običan ukras. To je obeležje.

## Mapa izbora i uslova

| **Izbor**                        | **Uslov / status**   | **Glavni output key**              | **Napomena**                                                     |
|----------------------------------|----------------------|------------------------------------|------------------------------------------------------------------|
| Pregledaj lice                   | Jednokratno.         | sceneFourInspectFaceOutput         | Razlikuje njen način smrti od ostalih.                           |
| Pregledaj ruke                   | Jednokratno.         | sceneFourInspectHandsOutput        | Otključava platno iz ruke.                                       |
| Uzmi komad tkanine iz njene ruke | Posle pregleda ruku. | sceneFourTakeClothOutput           | +LOOT: ugljem ispisano platno; +AWR.                             |
| Pregledaj pojas i torbicu        | Jednokratno.         | sceneFourSearchPouchOutput         | +LOOT: ključevi, zavoj, glinena kutijica i materijal za lečenje. |
| Pregledaj običan gvozdeni ključ  | Posle torbice.       | sceneFourInspectPlainKeyOutput     | Običan ključ = čist izlaz.                                       |
| Pregledaj čudan tanki ključ      | Posle torbice.       | sceneFourInspectStrangeKeyOutput   | +AWR; mini-fragment Tihog glasa.                                 |
| Stavi zavoj                      | Zahteva zavoj.       | sceneFourApplyBandageOutput        | Stabilizuje ranu; povećava šansu u fizičkim sukobima.            |
| Pregledaj glinenu kutijicu       | Posle torbice.       | sceneFourInspectClayBoxOutput      | +LOOT/trag: Eleanorina mast.                                     |
| Uzmi konac sa tri čvora          | Posle pregleda tela. | sceneFourTakeThreeKnotThreadOutput | +LOOT: konac sa tri čvora; kasnije dokaz pred Unom/Marom.        |
| Ostavi telo                      | Uvek dostupno.       | \-                                 | Povratak na Scenu 1; nema posebnog ARB outputa.                  |

## Tekstovi izbora i ishoda

**Izbor: Pregledaj lice**

ARB: sceneFourChoiceInspectFace → sceneFourInspectFaceOutput

Oči su joj poluotvorene, isušene i staklaste. Ne gledaju prema vratima. Ne gledaju ni u tebe. Njen mrtvi, fiksirani pogled zabijen je u dno prevrnutog stola, kao da je do poslednjeg daha pokušavala da se sakrije od nečega što je već bilo u sobi.

Usne su joj blede, ali čiste. Nema krvave pene kao kod nesrećnika pored zida. Nema ni crnog, mrtvačkog plavila oko noktiju kao kod onog kod vrata. Njena smrt je bila drugačija. Možda sporija. Možda se samo duže borila pre nego što je srce popustilo.

**Izbor: Pregledaj ruke**

ARB: sceneFourChoiceInspectHands → sceneFourInspectHandsOutput

Dodiruješ joj šake. Meso je jezivo hladno i kruto, ali njene ruke pričaju priču. Pod noktima nema obične prljavštine. Vidiš izmrvljenu koru drveta, sasušeno lišće i nešto tamno, smolasto, što ispušta opor, biljni miris kada prineseš prste licu.

Na jagodicama primećuješ sitne, precizne posekotine. Nisu nastale u borbi. Nastale su od dugog, pažljivog rada sitnim sečivom - seckanja bilja i korenja. A onda primećuješ: kažiprst i palac desne ruke grčevito su ukrućeni u samrtnom ropcu oko malog komada tkanine.

**Izbor: Uzmi komad tkanine iz njene ruke**

ARB: sceneFourChoiceTakeCloth → sceneFourTakeClothOutput

Mrtvački grč je neumoljiv. Moraš na silu da joj lomiš prste, jedan po jedan, uz tiho krckanje zglobova. Za razliku od čoveka kod vrata koji je grčevito čuvao nešto samo za sebe, njen stisak deluje drugačije. Kao da je poslednjim atomima snage želela da ostavi trag nekome ko će doći posle nje. Nekome ko će zakasniti.

Izvlačiš zgužvani komad platna. Na njemu su reči, ispisane nagorelim komadom uglja. Drhtave, isprekidane, ali kristalno jasne:

„Nije bunar. Nije vazduh. Počinje tamo gde ljudi dolaze čisti. -E.”

Žmarci ti prolaze niz kičmu. Bolest... možda se ne širi sama od sebe.

**Izbor: Pregledaj pojas i torbicu**

ARB: sceneFourChoiceSearchPouch → sceneFourSearchPouchOutput

Torbica od grubog platna vezana je oko njenog struka. Čvor je zategnut toliko jako da se platno urezalo samo u sebe. Vadiš sečivo i sečeš vrpcu.

Istresaš sadržaj na dlan. Suvo bilje. Komadići nepoznate kore. Zarđala igla i konac. Mala drvena kašika. Teška, glinena kutijica povezana koncem.

A onda ti pod prste pada nešto meko. Uredno smotana rola iskuvanog, belog platna. Zavoj. Pogled ti odmah skreće ka tvom krvavom boku. Ovo je dovoljno dugačko i čisto da se rasekotina divljački stegne, zaustavi krvarenje i vrati pokretljivost telu pre nego što se mišići potpuno ohlade i ukoče.

Na samom dnu torbice, zveckajući muklim tonom, leže i dva ključa. Jedan je grub i izgreban. Drugi je tanak, zagasito crn i neprirodno lak za svoju veličinu.

**Izbor: Pregledaj običan gvozdeni ključ**

ARB: sceneFourChoiceInspectPlainKey → sceneFourInspectPlainKeyOutput

Uzimaš obično gvožđe. Ključ je težak, sirovo iskovan, sa tragovima rđe i buđi po žlebovima. Ovo je radni ključ. Korišćen hiljadu puta, verovatno za podrum, ostavu ili pomoćne crkvene odaje.

Kada ga stegneš u šaci, osetiš samo hladan, mrtav metal. Ništa više. U sobi ispunjenoj ludilom i nepoznatim otrovima, ta običnost hladnog gvožđa deluje skoro utešno.

**Izbor: Pregledaj čudan tanki ključ**

ARB: sceneFourChoiceInspectStrangeKey → sceneFourInspectStrangeKeyOutput

Dodiruješ tamni ključ. Ne deluje kao čelik. Nema rđe. Nema vlage. Površina mu je zagasito crna, matirana, kao da je sam metal rođen u mraku.

Na glavi ključa jedva se nazire urezan simbol. Toliko je plitak da bi ga propustio da ti palac nije tačno skliznuo preko njega. Tri kratke linije oko praznog prostora. Ili prekinute karike. Ili nedovršeno oko. Ne znaš šta je.

Ali dok prelaziš prstom preko znaka, vilica ti se nesvesno steže do bola. Krv ti udara u uši. Na jedan stravičan, nestvaran trenutak, čini ti se da čuješ glas. Nisu to reči. To je ritam. Pulsiranje drevne zakletve, nečega što tvoje telo instinktivno pamti sa nekog davnog mesta, iako tvoj um ne sme da se seti.

A onda pritisak pukne. Nestane. Ostaješ sam. U ruci držiš samo ključ i ubrzano dišeš.

**Izbor: Stavi zavoj**

ARB: sceneFourChoiceApplyBandage → sceneFourApplyBandageOutput

Razmotavaš čisto platno i pritiskaš ga preko rasekotine. Bol ti na trenutak izbije vazduh iz pluća, ali ne popuštaš. Stežeš zavoj koliko možeš, grubo, gotovo divljački, dok krv ne prestane da klizi niz bok.

Nije izlečenje. Nije ni blizu. Ali telo ti se manje raspada pri svakom pokretu. Možeš da dišeš dublje. Možeš da se uspraviš malo više.

**Izbor: Pregledaj glinenu kutijicu**

ARB: sceneFourChoiceInspectClayBox → sceneFourInspectClayBoxOutput

Kutijica je mala, gruba, napravljena od pečene gline. Poklopac nije pravi poklopac, već komad platna stegnut koncem. Kada ga skineš, unutra vidiš tamnu mast. Nije crna. Ne potpuno. Više zeleno-smeđa, sa žutim tragovima pri ivici, kao zemlja pomešana sa izgnječenim biljem. Miris je jak. Gorak. Oštar. Nije isti kao napitak kod čoveka pored vrata.

**Izbor: Uzmi konac sa tri čvora**

ARB: sceneFourChoiceTakeThreeKnotThread → sceneFourTakeThreeKnotThreadOutput

Pažljivo skidaš grubi konac sa njenog zgloba. Tri čvora su zategnuta neravnomerno, kao da ih je neko vezao rukama koje su znale šta obećavaju. Ne znaš kome je pripadao taj znak, ali ga ne ostavljaš u sobi mrtvih.

**Izbor: Ostavi telo**

ARB: sceneFourChoiceLeaveBody

Nema posebnog output teksta u app_sr.arb; koristi se tranzicija, povratak ili state promena u kodu.

# Scena 5 - Stražar i dete

ARB naslov: sceneFiveTitle

Prvi moralni test pred živima. Stražar ne sme biti karikatura: on je uplašen čovek koji misli da sprečava veću katastrofu. Una nije samo pasivna žrtva: njen status zavisi od tragova koje je igrač ranije pokupio i povezao.

**Ulazna varijanta A - ako je igrač razvalio vrata**

ARB telo: sceneFiveForcedBody

Cika drveta koje puca pod tvojim ramenom još uvek odzvanja u hodniku. Napravio si previše buke.

Hladniji vazduh te dočeka van donje sobe, ali ne donosi olakšanje. Miriše na vlažan kamen, staru slamu i onaj oštri, kiseli znoj čoveka koji danima nije spavao. Penješ se stepenik više.

„Ne prilazi.”

Glas je hrapav, muški, napet kao struna pred pucanje. Ne govori tebi. Pomeraš se u senku i vidiš ih. Devojčica sedi uz zid, kolena privučenih na grudi. Ima jedva deset godina, sitna, smanjena od užasa. Ispred nje stoji čovek u kožnom prsluku sa izbledelim znakom seoske straže. U ruci drži nož. Sečivo je mirno. Ali čovek drhti.

Na devojčicinim prstima vidiš mrlje. Žute, zelene, tamne kod noktiju. Stražar te primećuje. Oči mu se rašire, a nož se trzne prema tebi.

„Ko si ti?”

**Ulazna varijanta B - ako je igrač izašao tiše**

ARB telo: sceneFiveQuietBody

Vrata ostaju iza tebe tiša nego što bi trebalo. Hladniji vazduh te dočeka van donje sobe, ali ne donosi olakšanje. Miriše na vlažan kamen, staru slamu i onaj oštri, kiseli znoj čoveka koji danima nije spavao. Penješ se stepenik više.

„Ne prilazi.”

Glas je hrapav, muški, napet kao struna pred pucanje. Ne govori tebi. Iz senke vidiš devojčicu uz zid, kolena privučenih na grudi. Ispred nje stoji čovek u kožnom prsluku sa izbledelim znakom seoske straže. U ruci drži nož. Sečivo je mirno. Ali čovek drhti.

Na devojčicinim prstima vidiš mrlje. Žute, zelene, tamne kod noktiju. Još te nije sasvim razumeo u mraku. Imaš jedan trenutak pre nego što postaneš deo prizora.

Stražar te najzad vidi. Nož se trzne ka tvojim grudima.

„Ko si ti?”

## Mapa izbora i uslova

| **Izbor**                     | **Uslov / status**                  | **Glavni output key**                              | **Napomena**                                                 |
|-------------------------------|-------------------------------------|----------------------------------------------------|--------------------------------------------------------------|
| „Ne znam.”                    | Početni dijalog.                    | sceneFiveDontKnowOutput                            | Stražar sumnja, ali ne napada odmah.                         |
| „Probudio sam se dole.”       | Početni dijalog.                    | sceneFiveWokeBelowOutput                           | Otvara Eleanor temu.                                         |
| „Šta je dete uradilo?”        | Početni dijalog.                    | sceneFiveAskChildActionOutput                      | +EMP; otvara ruku/Eleanor/ostale.                            |
| „Spusti nož.”                 | Početni pritisak.                   | sceneFiveDropKnifeOutput                           | +CNV; povećava agresiju stražara.                            |
| Ćuti i osmotri situaciju      | Tihi ulaz ili početno posmatranje.  | sceneFiveObserveOutput                             | +AWR; primećuje oklevanje i mrlje.                           |
| Pogledaj detetovu ruku        | Zahteva situaciju sa Uninom rukom.  | sceneFiveInspectChildHandOutput                    | Ako igrač ima mast, otvara najbolji dokaz.                   |
| „To nije bolest. To je mast.” | Zahteva Eleanorinu mast.            | sceneFiveProveOintmentHealer/EleanorOutput         | Najbolji nenasilni dokaz.                                    |
| Pokaži poruku vidarice        | Zahteva ugljem ispisano platno.     | sceneFiveShowHealerMessage/EleanorOutput           | Stvara sumnju kod stražara.                                  |
| Izvuci nož                    | Zahteva nož.                        | sceneFiveDrawKnifeOutput                           | +RUT/+CNV; eskalacija.                                       |
| Napadni stražara              | Nož ili dobro stanje; rizik smrti.  | sceneFiveAttackGuardOutput / GuardKillsYouOutput   | Fizički put; zavisi od pripreme.                             |
| Daj Uni tamni napitak         | Zahteva sačuvan napitak.            | sceneFiveGivePotionOutput                          | +EMP/+AWR; napitak stabilizuje Unu.                          |
| Uzmi dete i beži              | Rizičan bekstvo-put.                | sceneFiveTakeChildAndRunOutput / FailedOutput      | Uspeh zavisi od stanja i konteksta.                          |
| Pokušaj da ga smiriš          | Nenasilni put.                      | sceneFiveCalmGuardOutput / FailedOutput            | Najbolje radi uz dokaze.                                     |
| Pitaj Unu za okolne puteve    | Una preživljava i ima poverenje.    | sceneFiveAskUnaWhereToGoOutput                     | Vodi ka suvom potoku/vodenici.                               |
| Pitaj šta je izvan sela       | Stražar preživljava ili dete mrtvo. | sceneFiveAskGuardWhereToGoOutput / ChildDeadOutput | Dobija se lokalni pravac, uz moralnu cenu ako je dete mrtvo. |

## Tekstovi izbora i ishoda

**Izbor: „Ne znam.”**

ARB: sceneFiveChoiceDontKnow → sceneFiveDontKnowOutput

Reči zvuče gluplje kada ih izgovoriš naglas. Stražar te gleda nekoliko trenutaka. Onda se nasmeje kroz nos, kratko i mrtvo.

„Ne znaš?”

Nož se ne pomera od deteta.

„Blago tebi.”

Devojčica te pogleda prvi put. Ne kao spas. Više kao poslednju stvar koja se pojavila pre kraja.

**Izbor: „Probudio sam se dole.”**

ARB: sceneFiveChoiceWokeBelow → sceneFiveWokeBelowOutput

Stražarovo lice se promeni pre nego što uspe da ga zadrži mirnim.

„U donjoj sobi?”

On pogleda tvoju odeću. Tvoje ruke. Krv ispod noktiju, ako je još vidi.

„Dole nisu ostavljali žive.”

Devojčica šapne:

„Eleanor je išla dole.”

Stražar joj dobaci pogled:

„Ćuti.”

**Izbor: „Šta je dete uradilo?”**

ARB: sceneFiveChoiceAskChildAction → sceneFiveAskChildActionOutput

„Šta je dete uradilo?”

Stražar pogleda devojčicu.

„Još ništa.”

Na trenutak ti se učini da će tu stati.

Onda kaže:

„To je problem.”

Devojčica odmahne glavom.

„Nisam bolesna.”

On: „Pokazala si ruku.”

Ona: „To je od masti.”

On: „Od bolesti.”

Ona: „Eleanor je stavila-”

On: „Eleanor je mrtva.”

Dete zaćuti kao da ju je udario.

„Jedno dete ovde, ili celo selo tamo. Tako se bira kad više nema dobrih ljudi.”

**Izbor: „Spusti nož.”**

ARB: sceneFiveChoiceDropKnife → sceneFiveDropKnifeOutput

„Spusti nož.”

Stražar se nasmeje. Ne zato što mu je smešno.

„Naredbe bolje zvuče iz usta čoveka koji ne izgleda kao da se upravo izvukao iz groba.”

Nož se malo podigne.

Ne prema tebi.

Prema detetu.

„Stani! Ni korak dalje.”

**Izbor: Ćuti i osmotri situaciju**

ARB: sceneFiveChoiceObserve → sceneFiveObserveOutput

Ne kažeš ništa.

Gledaš.

Stražar je bliže detetu nego tebi. Ako potrčiš, stići ćeš kasno - osim ako on okleva.

A okleva.

Vidi se po ramenu. Po tome što nož drži spremno, ali ga još nije upotrebio.

Devojčica drži levu ruku uz stomak. Tamne mrlje nisu svuda. Najviše ih ima oko ogrebotine na zglobu.

To nije način na koji su izgledali mrtvi dole. Ili se bar nadaš da nije.

**Izbor: „Šta se desilo?”**

ARB: sceneFiveChoiceAskWhatHappened → sceneFiveAskWhatHappenedOutput

„Šta se desilo?”

Stražar kratko pogleda prema stepenicama, kao da iza njih još uvek stoji celo selo.

„Isto što se dešava svuda kad ljudi shvate da im niko neće doći.”

Glas mu je ravan, ali ruka mu ne miruje.

„Prvo su kašljali. Onda su lagali da nije ništa. Onda su počeli da padaju.”

**Izbor: Pogledaj detetovu ruku**

ARB: sceneFiveChoiceInspectChildHand → sceneFiveInspectChildHandOutput

Gledaš joj ruku.

Una pokušava da je sakrije, ali nema gde.

Na zglobu ima ogrebotinu. Plitku, ali ružnu. Oko nje su tamne mrlje. Žućkaste pri ivicama, zeleno-smeđe kod prstiju.

Stražar vidi bolest.

Ti vidiš mogućnost.

Ako si video Eleanorinu mast, mogućnost postaje nešto oštrije. Sećanje na glinenu kutijicu. Gorak miris. Mrlja na tvojoj jagodici. Eleanorine ruke.

Iste boje.

**Izbor: „To nije bolest. To je mast.”**

ARB: sceneFiveChoiceProveOintment → sceneFiveProveOintmentHealerOutput → sceneFiveProveOintmentEleanorOutput

**Varijanta outputa: sceneFiveProveOintmentHealerOutput**

„To nije bolest.”

Stražar te pogleda kao da si ga uvredio.

„Ne pravi se pametan. Video sam šta bolest radi.”

„Znam kako izgleda.”

Pokazuješ na devojčicinu ruku.

„Video sam iste mrlje na ženi dole. Na vidarici. Na njenim prstima. U njenoj torbici ima glinena kutijica sa gorkom, zeleno-smeđom mašću. Mast se stavlja na rane. Zato su joj prsti takvi.”

Stražar ne spušta nož. Ali prvi put ne gleda dete. Gleda ruku.

Una polako okrene zglob. Ispod tamne mrlje vidi se ogrebotina.

Ne osip.

Rana.

„Rekla sam ti...”, šapne ona.

Stražar zatvori oči. Nije olakšanje ono što mu pređe preko lica. Više liči na čoveka kome je neko upravo oduzeo opravdanje.

**Varijanta outputa: sceneFiveProveOintmentEleanorOutput**

„To nije bolest.”

Stražar te pogleda kao da si ga uvredio.

„Ne pravi se pametan. Video sam šta bolest radi.”

„Znam kako izgleda.”

Pokazuješ na devojčicinu ruku.

„Video sam iste mrlje na Eleanor. Na njenim prstima. U njenoj torbici ima glinena kutijica sa gorkom, zeleno-smeđom mašću. Mast se stavlja na rane. Zato su joj prsti takvi.”

Stražar ne spušta nož. Ali prvi put ne gleda dete. Gleda ruku.

Una polako okrene zglob. Ispod tamne mrlje vidi se ogrebotina.

Ne osip.

Rana.

„Rekla sam ti...”, šapne ona.

Stražar zatvori oči. Nije olakšanje ono što mu pređe preko lica. Više liči na čoveka kome je neko upravo oduzeo opravdanje.

**Izbor: „Nije sigurno da je bolest.”**

ARB: sceneFiveChoiceUncertainDisease → sceneFiveUncertainDiseaseOutput

Stražar se okrene ka tebi.

„Nije sigurno?”

Glas mu pukne.

„Ništa nije sigurno. Bunar nije bio siguran. Crkva nije bila sigurna. Ljudi koji su juče jeli za mojim stolom jutros su imali crna usta.”

Una se skuplja još više.

Stražar nastavi tiše:

„Ja ne mogu čekati sigurnost.”

**Izbor: Pokaži poruku vidarice**

ARB: sceneFiveChoiceShowHealerMessage → sceneFiveShowHealerMessageOutput → sceneFiveShowHealerMessageEleanorOutput

**Varijanta outputa: sceneFiveShowHealerMessageOutput**

Vadiš komad platna iz torbe.

„Ovo je bilo kod žene dole. Kod vidarice.”

Stražar se trgne, ali ne prilazi.

Čitaš naglas:

„Nije bunar. Nije vazduh. Počinje tamo gde ljudi dolaze čisti.”

Reči ostanu u hodniku duže nego što bi trebalo.

Stražar proguta knedlu.

„Pisala je svašta pred kraj.”

Ali nož se spusti za prst. Samo za prst. Dovoljno da znaš da je čuo.

**Varijanta outputa: sceneFiveShowHealerMessageEleanorOutput**

Vadiš komad platna iz torbe.

„Ovo je bilo kod Eleanor.”

Stražar se trgne, ali ne prilazi.

Čitaš naglas:

„Nije bunar. Nije vazduh. Počinje tamo gde ljudi dolaze čisti.”

Reči ostanu u hodniku duže nego što bi trebalo.

Stražar proguta knedlu.

„Pisala je svašta pred kraj.”

Ali nož se spusti za prst. Samo za prst. Dovoljno da znaš da je čuo.

**Izbor: „Jesi li bila u redu?”**

ARB: sceneFiveChoiceAskLine → sceneFiveAskLineOutput

„Jesi li bila u redu?”

Una te pogleda.

„Kom redu?”

Ne znaš zašto ti je ta rečenica poznata.

Ne dolazi ako si bio u redu.

„U crkvi. Na trgu. Gde su ljudi čekali.”

Stražar se ukoči.

Una odmahne glavom.

„Eleanor me nije pustila. Rekla je da deca ne treba da stoje tamo.”

Stražar šapne:

„Laže.”

Ali ne zvuči sigurno.

**Izbor: Pitaj šta se delilo u redu**

ARB: sceneFiveChoiceAskLineContents → sceneFiveAskLineContentsOutput

„Šta se delilo u redu?”

Stražar te gleda predugo.

„Voda. Hleb. Blagoslov. Laži. Šta god ti je lakše da progutaš.”

„Ko je bio tamo?”

„Svi.”

Zatim pogleda dete.

„Skoro svi.”

Una tiho kaže:

„Eleanor je rekla da ne idem.”

Stražarovo lice se iskrivi.

Ne od besa.

Od sećanja.

**Izbor: Pomeni Eleanor**

ARB: sceneFiveChoiceMentionEleanor → sceneFiveMentionEleanorOutput

„Eleanor je bila dole.”

Stražar ne odgovori odmah.

Ali Una podigne glavu.

„Videli ste je?”

Ne znaš da li je bolje reći istinu.

„Jesam.”

Una proguta suze koje nisu stigle da izađu.

„Da li je...”

Ne završi pitanje.

Stražar završi umesto nje.

„Mrtva je.”

Una se skupi kao da je udarac stigao kasno.

Stražar ne gleda u nju dok govori.

„Rekao sam joj da ne silazi. Rekao sam joj da više nema koga da leči dole.”

Zastane.

„Nije slušala.”

Prvi put, dok to kaže, ne zvuči besno. Zvuči kao čovek koji je već izgubio tu raspravu.

Una šapne:

„Pomagala mi je.”

Stražar pogleda njenu ruku, pa nož u svojoj.

„Pomagala je svima.”

Onda tiše:

„I zato je i završila dole.”

**Izbor: Pokaži konac sa tri čvora**

ARB: sceneFiveChoiceShowThread → sceneFiveShowThreadOutput → sceneFiveShowThreadEleanorOutput

**Varijanta outputa: sceneFiveShowThreadOutput**

Vadiš konac sa tri čvora.

Una ga odmah vidi.

„Gde si to našao?”

Ne pita kao neko ko želi predmet. Pita kao neko ko se boji odgovora.

„Bio je kod vidarice.”

Stražar pogleda konac i prvi put u njegovim očima vidiš nešto što nije strah.

Krivicu.

„Nosila ga je kad bi nekome obećala da neće odustati.”

**Varijanta outputa: sceneFiveShowThreadEleanorOutput**

Vadiš konac sa tri čvora.

Una ga odmah vidi.

„Gde si to našao?”

Ne pita kao neko ko želi predmet. Pita kao neko ko se boji odgovora.

„Bio je kod Eleanor.”

Stražar pogleda konac i prvi put u njegovim očima vidiš nešto što nije strah.

Krivicu.

„Nosila ga je kad bi nekome obećala da neće odustati.”

**Izbor: Izvuci nož**

ARB: sceneFiveChoiceDrawKnife → sceneFiveDrawKnifeOutput

Ruka ti ode ka nožu.

Ne potpuno tvoja odluka.

Stražar to vidi.

Naravno da vidi. Ljudi koji su preživeli dovoljno dugo da nose oružje uvek vide ruke.

„Nemoj”, kaže.

Nije molba.

Upozorenje.

Una prestaje da plače.

**Izbor: Spusti nož i nastavi razgovor**

ARB: sceneFiveChoiceLowerKnife → sceneFiveLowerKnifeOutput

Polako spuštaš nož. Ne dovoljno da ga zaboravi. Dovoljno da dete ponovo udahne.

Stražar ne spušta svoje sečivo, ali oči mu se pomere sa tvoje ruke na tvoje lice.

Razgovor još nije mrtav.

**Izbor: Zapreti stražaru**

ARB: sceneFiveChoiceThreatenGuard → sceneFiveThreatenGuardOutput

„Pomeri se od nje.”

Stražar pogleda tvoj nož.

Zatim tvoje lice.

Možda u njemu vidi bolest. Možda vidi čoveka koji ne zna ko je.

Možda vidi nešto gore - čoveka kome nedostaje razlog da stane.

„Ubićeš me zbog deteta koje može ubiti selo?”

„Možda.”

Reč izađe lakše nego što bi trebalo.

Stražar se pomeri pola koraka.

Ne zato što si ga ubedio. Zato što veruje da si dovoljno prazan da to uradiš.

**Izbor: Napadni stražara**

ARB: sceneFiveChoiceAttackGuard → sceneFiveAttackGuardOutput → sceneFiveGuardKillsYouOutput

**Varijanta outputa: sceneFiveAttackGuardOutput**

Ne čekaš više.

Kreneš na njega.

Stražar reaguje brzo, ali umorno. Njegov prvi pokret je vojnički. Drugi je bolesnički.

Tu je razlika.

Hvataš ga za ruku sa nožem. Obojica udarate o zid. Bol ti preseče rame. On je slabiji nego što izgleda, ali ti nisi jak koliko želiš.

Una vrišti.

Na kraju stražar leži na podu, razoružan.

Živ.

Za sada.

**Varijanta outputa: sceneFiveGuardKillsYouOutput**

Kreneš prerano.

Stražar je danima u strahu. Strah je brži od milosti.

Njegov nož pronalazi slabo mesto ispod tvojih rebara pre nego što tvoja ruka dovrši obećanje. Hodnik se savija prema unutra. Una vrisne jednom, veoma daleko.

Kamen ti poleti u susret. Hladan vazduh. Miris slame. Onda nestane i to.

**Izbor: Poštedi stražara**

ARB: sceneFiveChoiceSpareGuard → sceneFiveSpareGuardOutput

Mogao bi da ga dokrajčiš.

On to zna.

Una to zna.

Umesto toga, odgurneš nož dalje od njegove ruke.

„Ne ustaj.”

Stražar ostaje na podu, dišući kroz zube.

Na trenutak pomisliš da će se raspravljati. Onda pogleda Unu, nož, krv na svom rukavu, i nešto u njemu najzad izabere sramotu umesto dužnosti.

Odvuče se unazad, podigne na noge i pobegne u hodnik bez oružja.

Onda ostajete samo ti i Una.

**Izbor: Ubij stražara**

ARB: sceneFiveChoiceKillGuard → sceneFiveKillGuardOutput

Ne trošiš reči na raspravu. Kreneš napred.

Sečivo ulazi glatko, uz onaj mučni, topli otpor koji podseća koliko je ljudsko telo zapravo mekano. Stražar ispusti kratak, prekinut uzdah, kao da je hteo nešto da te pita, a onda se sruši u slamu. Tvoja ruka je topla od njegove krvi.

Dok brišeš nož o košulju, shvataš da Una ne vrišti. Ne plače. To je ono što ti ledi krv. Sedi u uglu i gleda te sa potpunom prazninom u očima. Upravo je shvatila najgoru lekciju ovog mesta: spasitelj i dželat ovde imaju potpuno isto lice.

**Izbor: Uzmi mu oružje i ostavi ga**

ARB: sceneFiveChoiceTakeWeapon → sceneFiveTakeWeaponOutput

Udarom noge odgurneš njegovo oružje od njega, zatim ga podigneš. Stražar ostaje na podu, savijen oko sopstvenog daha.

Ne ubijaš ga.

Ne pomažeš mu.

Ostavljaš ga sa dovoljno života da pamti da si mogao drugačije.

Razume oblik tvoje milosti. Bez noža, bez vlasti, bez deteta kome može da preti.

Podigne se nespretno i pobegne pre nego što se predomisliš.

Onda ostajete samo ti i Una.

**Izbor: Daj Uni tamni napitak**

ARB: sceneFiveChoiceGivePotion → sceneFiveGivePotionOutput

Izvlačiš tamnu bočicu. Tečnost unutra je teška, neprozirna. Stražar istog momenta podiže sečivo, spreman na skok.

„Šta je to? Šta joj to daješ?!”

„Ne znam”, odgovaraš iskreno, dok ti prsti stežu hladno staklo.

To je najiskreniji odgovor koji imaš.

„Možda lek. Možda otrov.”

Una gleda u bočicu. U njenim očima nema straha od smrti, samo onaj bolesni, grozničavi sjaj dece koja su prerano videla kraj sveta. Nada. Naginje se napred i guta nekoliko kapi.

Prve sekunde su tišina. Ništa. Onda dete počne hitno, duboko da kašlje. Stražar opsuje, zakorači da te probode, ali Una podiže ruku, boreći se za vazduh.

„Čekaj... čekaj...”, kaže ona.

Kašalj se lomi, menja ton. Postaje plići. Manje oštar. Devojčica udahne jednom, pa drugi put, čistije nego ranije. Drhtavica koja joj je tresla ramena polako prestaje.

Gledaš u bočicu u svojoj ruci. Ono što je unutra očigledno ima moć nad ovim telom. Ali ta spoznaja ti ne donosi mir.

**Izbor: Pusti stražara da ubije dete**

ARB: sceneFiveChoiceLetGuardKillChild → sceneFiveLetGuardKillChildOutput

Ne pomeraš se.

To je takođe izbor.

Samo ne pravi zvuk dok se dešava.

Stražar čeka još jedan trenutak. Možda ti daje poslednju šansu da ga zaustaviš. Možda sebi daje poslednju šansu da odustane.

Onda se nagne ka detetu.

Ne gledaš.

Ali čuješ dovoljno.

Kada se ispravi, lice mu je prazno.

„Jedno dete”, kaže.

Ne znaš da li govori tebi, sebi ili Bogu.

„Jedno dete ili celo selo tamo.”

**Izbor: Pomogni stražaru**

ARB: sceneFiveChoiceHelpGuard → sceneFiveHelpGuardOutput

„U pravu si.”

Reči izađu mirnije nego što si očekivao.

Stražar te pogleda kao da si mu upravo skinuo deo tereta sa ramena.

Una odmah počne da odmahuje glavom.

„Nisam bolesna.”

Ne gledaš je dugo.

Ako je pogledaš dovoljno dugo, možda će postati teže.

Stražar kaže:

„Drži je.”

I tada saznaš nešto o sebi: možeš.

Posle toga stojite u tišini koja deluje skoro svečano.

„To je bila milost”, kaže on.

Obojica znate da mu treba da se složiš.

„To je bilo preživljavanje”, odgovaraš umesto toga.

To mu pomaže više. Milost traži čistu dušu. Preživljavanje traži samo da neko drugi još diše.

Klimne jednom, i između vas prođe neko užasno bratstvo.

**Izbor: Uzmi dete i beži**

ARB: sceneFiveChoiceTakeChildAndRun → sceneFiveTakeChildAndRunOutput → sceneFiveTakeChildAndRunFailedOutput

**Varijanta outputa: sceneFiveTakeChildAndRunOutput**

Ne pokušavaš da ga ubediš.

Ne pokušavaš da pobediš.

Samo biraš trenutak kada pogleda njenu ruku umesto tvoje.

Kreneš.

Hvataš Unu za rame i povlačiš je ka sebi. Stražar zamahne, ali kasni za pola daha.

To je sve što imaš.

Pola daha.

Dovoljno da prođeš pored njega.

Dovoljno da Una vrisne.

Dovoljno da oboje potrčite u hodnik bez plana.

Iza tebe stražar viče:

„Vrati je! Ako pređe put, mrtvi će ići za njom!”

**Varijanta outputa: sceneFiveTakeChildAndRunFailedOutput**

Zgrabiš Unu i potrčiš.

Tri koraka gotovo uspeva.

Onda ti se ranjeni bok otvori vrelinom, a noga izda pod tobom. Stražar te stiže pre nego što hodnik postane bekstvo. Njegovo sečivo pada jednom, tvrdo i sigurno.

Mrak se zatvara pre nego što Unin vrisak uspe da postane ime. Više se ne otvara.

**Izbor: Pokušaj da ga smiriš**

ARB: sceneFiveChoiceCalmGuard → sceneFiveCalmGuardOutput → sceneFiveCalmGuardFailedOutput

**Varijanta outputa: sceneFiveCalmGuardOutput**

Stražar polako spušta nož.

Ne potpuno.

Ali dovoljno da Una prvi put udahne do kraja.

„Ne mogu da je pustim”, kaže.

„Možeš da je održiš živom”, odgovaraš.

To nije isto što i sloboda. Večeras je dovoljno.

On gleda Eleanorinu mast u tvojoj ruci. Zatim Uninu ogrebotinu. Zatim vrata donje sobe iz kojih si došao.

„Ti si bio dole”, kaže.

„Jesam.”

„I izašao si.”

Dugo gleda Unu, kao da ponovo vidi dete, a ne presudu.

„Odvešću je u zadnje skladište”, kaže. „Bez gomile. Bez reda. Bez sveštenika sa čistim rukama. Ako joj bude gore, znaću. Ako ne bude... pamtiću ovaj minut do kraja života.”

Una mu ne oprašta. Ne još. Ali prestaje da se skuplja od noža.

**Varijanta outputa: sceneFiveCalmGuardFailedOutput**

Pokušavaš rečima da usporiš sobu.

„Slušaj me. Razmisli. Ona je dete.”

Jedan otkucaj srca stražar zaista sluša. Zato je gore. Vidiš čoveka u njemu kako pruža ruku ka svetu kakav je nekada bio.

Onda Una zakašlje.

Samo jednom.

Stražar puca.

Dok ti kreneš, odluka je već prešla prostor između njih. Kada se okrene ka tebi, nož je crven, a lice mu je uništeno.

„Trebalo je da me zaustaviš”, kaže.

Onda mu se oči izoštre.

„Sada moram i tebe.”

**Izbor: Uđi u duel sa stražarom**

ARB: sceneFiveChoiceDuelGuard → sceneFiveDuelGuardOutput

Ovog puta telo te sluša.

Napitak drži zidove mirnim. Zavoj drži bok zatvorenim. Nož u tvojoj ruci je ružan, kratak, dovoljan.

Stražar napada kao čovek koji je već uradio neoprostivo i ne može da podnese svedoka. Srećete se u uskom prolazu. Čelik hvata čelik. Rame udara u kamen. Bol se otvara belo i vrelo, ali ostaješ na nogama.

Kada se završi, on je na podu i ne ustaje. Dete je već mrtvo. Pobeda nema čisto mesto na koje bi stala.

**Izbor: Ubedi ga da je bolest već u njemu**

ARB: sceneFiveChoiceManipulateGuard → sceneFiveManipulateGuardOutput

Pogledaš krv na njegovom rukavu, zatim drhtaj u vilici.

„Već je u tebi”, kažeš.

Stražar se ukoči.

„Dodirnuo si je. Disao si pored nje. Stajao si u redu sa ostalima, zar ne?”

Ne kaže ništa. To je dovoljno.

Spuštaš glas dok skoro ne zvuči blago.

„Ako izađeš napolje, nosiš je sa sobom. Ako živiš, postaješ ono zbog čega si je ubio.”

Stražar gleda sopstvene ruke. Ono što ga je držalo uspravno popušta. Okreće nož ka sebi pre nego što ga hrabrost napusti.

Preživljavaš jer si razumeo koji je strah veći.

**Izbor: Trampi plen za život**

ARB: sceneFiveChoiceTradeLoot → sceneFiveTradeLootOutput

Otvoriš šaku i ponudiš ono malo što su mrtvi ostavili.

„Uzmi. Pusti me da izađem. Reci sebi da nikada nisam bio ovde.”

Stražar gleda u platu sa gađenjem, pa glađu, pa umorom.

„Idi”, kaže. „Pre nego što se setim kakav čovek treba da budem.”

Iza njega hodnik je previše tih. Neke trampe te ostave živim, ali ipak koštaju previše.

**Izbor: Pitaj Unu za okolne puteve**

ARB: sceneFiveChoiceAskUnaWhereToGo → sceneFiveAskUnaWhereToGoOutput

„Gde ti je Eleanor rekla da ideš?”

Una obriše lice nadlanicom. Primeti mrlje i opet sakrije ruku.

„Ka staroj vodenici”, kaže. „Prati suvi potok dok se kamen ne razdvoji, pa desno. Eleanor je rekla da tamo još ima ljudi koji pitaju pre nego što ubiju. Iza vodenice put ide naniže, ka Dolini.”

To nije uteha. To je pravac.

**Izbor: Povedi Unu sa sobom**

ARB: sceneFiveChoiceTravelWithUna → sceneFiveTravelWithUnaOutput

„Pođi sa mnom.”

Una te proučava kao vrata koja se mogu zaključati sa obe strane.

„Ti ne znaš gde ideš”, kaže.

„Ne.”

Posle trenutka ipak ustaje.

Sitni prsti hvataju ivicu tvog rukava, ne tvoju ruku. Poverenje, ali još ne toplina. Zajedno napuštate donji hodnik.

**Izbor: Ostavi Unu**

ARB: sceneFiveChoiceLeaveUnaBehind → sceneFiveLeaveUnaBehindOutput

Čučneš da ne mora da gleda gore u još jednu naoružanu odraslu osobu.

„Idi ka suvom potoku. Ne izlazi na put. Ako te neko pita, Eleanor te poslala.”

Una čeka nastavak. Nastavka nema.

„Ostavljaš me?”

Odgovor je pretežak da bi se obukao u dobrotu.

„Da.”

Klimne jednom, sa užasnom dečijom vežbom prihvatanja onoga što ne bi smelo da se prihvati, i sklizne u mrak sama.

**Izbor: Pitaj šta je izvan sela**

ARB: sceneFiveChoiceAskGuardWhereToGo → sceneFiveAskGuardWhereToGoOutput → sceneFiveAskGuardWhereToGoChildDeadOutput

**Varijanta outputa: sceneFiveAskGuardWhereToGoOutput**

„Šta je napolju?”

Stražar pređe drhtavom rukom preko usta.

„Put se nadgleda. Trg je gori. Ako ti je ostalo pameti, idi suvim potokom iza kožare. Kad se kamen razdvoji, drži se desno. Stara vodenica je sigurnija. Ne sigurna. Sigurnija. Iza nje se zemlja spušta ka Dolini.”

Izvuče mali kožni znak sa pojasa.

„Pokaži ovo pre nego što progovoriš. Možda ti kupi tri udaha.”

**Varijanta outputa: sceneFiveAskGuardWhereToGoChildDeadOutput**

„Šta je napolju?”

Stražar pogleda ka telu i odgovori jer je lakše govoriti nego gledati.

„Put se nadgleda. Trg je gori. Idi suvim potokom iza kožare. Kod razdvajanja desno. Stara vodenica ako hoćeš ljude koji se još pretvaraju da pravila nešto znače. Iza nje počinje put ka Dolini.”

Baci ti seoski znak.

„Uzmi. Ne želim da me išta iz ovog mesta dodiruje.”

**Izbor: Ostavi Unu sa stražarom**

ARB: sceneFiveChoiceLeaveUnaWithGuard → sceneFiveLeaveUnaWithGuardOutput

Ostavljaš Unu sa jedinim čovekom ovde koji još želi da bude odgovoran za ono što sledi.

Stražar pomera ruku sa nožem daleko od nje pre nego što klekne.

„Neću te dirati”, kaže joj. „Ne osim ako sama tražiš.”

Una ne odgovara.

Zakoračiš u hladniji hodnik sam, noseći pravac, sumnju i zvuk deteta koje odlučuje da li preživljavanje sme da ima svedoke.

**Izbor: Otiđi**

ARB: sceneFiveChoiceLeaveAlone → sceneFiveLeaveAloneOutput

Ovde više nema ničega što se može popraviti stajanjem u mestu.

Krećeš putem koji su živi pomenuli, a mrtvi nisu mogli. Iza tebe donja soba, stražar i dete postaju jedna ista težina u mraku.

Napred čeka suvi potok.

**Izbor: Otiđi**

ARB: sceneFiveChoiceLeave

Nema posebnog output teksta u app_sr.arb; koristi se tranzicija, povratak ili state promena u kodu.

# Scena 6 - Stara vodenica

ARB naslov: sceneSixTitle

Vodenica je prva šira tačka posle crkve: Mara, Eleanorini tragovi, Unino stanje, biljni lek, šumska staza, medved, pećina i sanduk. Scena produbljuje pitanje: ko je MP bio pre buđenja?

**Ulazna varijanta A - sa Unom**

ARB telo: sceneSixBodyWithUna

Suvi potok vodi te iz sela kao stari ožiljak.

Vode više nema. Samo bledo kamenje, ispucalo blato i tanke trave koje su naučile da žive bez milosti. Što dalje hodaš, selo iza tebe postaje tiše. Ne bezbednije. Samo dalje.

Onda vidiš vodenicu.

Stoji nakrivljena na ivici korita, napola utonula u zemlju, sa velikim drvenim točkom zaleđenim u mestu. Mahovina raste između dasaka. Jedno krilo se otkinulo i visi kao pocepano krilo ptice. Cela građevina naginje se ka vodi koje više nema, kao da još sluša zvuk koji je zaboravila.

Iz unutrašnjosti dolazi miris.

Ne trulež.

Brašno.

Staro žito. Vlažno drvo. Gorke trave koje se suše negde u mraku.

Una zastaje pored tebe. Ruka joj je vrela kada ti okrzne rukav.

„Ne sviđa mi se ovo mesto”, šapuće.

Pre nego što odgovoriš, glas se javi sa vrata vodenice.

„I ne treba.”

Starica stoji na pragu sa kratkim lukom u ruci. Još ga ne uperi u tebe. To ga čini gotovo gorim. Kosa joj je seda i vezana crnim koncem. Oko vrata joj visi mala koštana amajlija, uglačana godinama nervoznih prstiju. Oči joj prelaze sa tvog lica na tvoje ruke, pa na dete.

Zatim nazad na tvoje lice.

Starica se ukoči.

„Ne”, kaže tiho.

Luk se spusti za prst.

Čekaš.

Gleda te kao da joj je tvoje lice otvorilo staru ranu.

„Ti si mrtav.”

**Ulazna varijanta B - bez Une**

ARB telo: sceneSixBodyAlone

Suvi potok vodi te iz sela kao stari ožiljak.

Vode više nema. Samo bledo kamenje, ispucalo blato i tanke trave koje su naučile da žive bez milosti. Što dalje hodaš, selo iza tebe postaje tiše. Ne bezbednije. Samo dalje.

Onda vidiš vodenicu.

Stoji nakrivljena na ivici korita, napola utonula u zemlju, sa velikim drvenim točkom zaleđenim u mestu. Mahovina raste između dasaka. Jedno krilo se otkinulo i visi kao pocepano krilo ptice. Cela građevina naginje se ka vodi koje više nema, kao da još sluša zvuk koji je zaboravila.

Iz unutrašnjosti dolazi miris.

Ne trulež.

Brašno.

Staro žito. Vlažno drvo. Gorke trave koje se suše negde u mraku.

Vodenica posmatra prazno korito kao strpljivi grabljivac.

Prilaziš sam.

Pre nego što stigneš do vrata, glas preseče tišinu.

„I ne treba.”

Starica stoji na pragu sa kratkim lukom u ruci. Još ga ne uperi u tebe. To ga čini gotovo gorim. Kosa joj je seda i vezana crnim koncem. Oko vrata joj visi mala koštana amajlija, uglačana godinama nervoznih prstiju.

Oči joj pažljivo prelaze preko tebe.

Tvoje lice.

Tvoje ruke.

Put iza tebe.

Zatim nazad na tvoje lice.

Starica se ukoči.

„Ne”, kaže tiho.

Luk se spusti za prst.

Čekaš.

Gleda te kao da joj je tvoje lice otvorilo staru ranu.

„Ti si mrtav.”

## Mapa izbora i uslova

| **Izbor**                               | **Uslov / status**                                         | **Glavni output key**                                   | **Napomena**                              |
|-----------------------------------------|------------------------------------------------------------|---------------------------------------------------------|-------------------------------------------|
| Umiri Unu                               | Samo ako je Una sa MP-jem.                                 | sceneSixReassureUnaOutput                               | +EMP; učvršćuje poverenje.                |
| „To sam već čuo danas.”                 | Dijalog sa Marom.                                          | sceneSixHeardThatTodayOutput                            | Otključava strah od sećanja.              |
| „Čega se tačno plašiš da ću se setiti?” | Posle fear memory unlock.                                  | sceneSixAskFearMemoryOutput                             | Mara povezuje Eleanor i MP-jevu prošlost. |
| „Ko si ti?”                             | Dijalog sa Marom.                                          | sceneSixWhoAreYouOutput                                 | Mara se predstavlja kao čuvarka vrata.    |
| Pokaži Mari konac sa tri čvora          | Zahteva konac sa tri čvora.                                | sceneSixShowThreadOutput                                | Potvrđuje vezu sa Eleanor.                |
| „Šta znaš o meni?”                      | Dijalog sa Marom.                                          | sceneSixAskAboutSelfOutput / FragmentedMemoryOutput     | +AWR; fragment sećanja.                   |
| Pitaj za bolest                         | Dijalog i vodenica.                                        | sceneSixAskSicknessOutput / SicknessHighAwarenessOutput | Trag: NE PIJ ONO ŠTO TI DAJU ČISTI.       |
| Uđi u vodenicu                          | Ulazak u vodenicu.                                         | sceneSixEnterMillOutput / WithUna / Reenter             | Pretraga resursa za lek.                  |
| Pripremi lek od gorke vode              | Zahteva groznokoru, srebrni stolisnik i prokuvanu tkaninu. | sceneSixPrepareRemedyOutput                             | Lek za Unu / nastavak puta.               |
| Prati Eleanorin put iza vodenice        | Posle vodenice.                                            | sceneSixFollowForestPathOutput                          | Otvara put ka medvedu i pećini.           |
| Otvori nabrekli sanduk                  | U pećini; čisto obijanje ili nasilno otvaranje.            | sceneSixOpenCaveCacheClean/ForcedOutput                 | Različit ton i posledice za loot/trust.   |
| Napusti put od vodenice ka Dolini       | Kraj scene.                                                | sceneSixLeaveForValleyOutput                            | Tranzicija ka Dolini / sledećem segmentu. |

## Tekstovi izbora i ishoda

**Izbor: Umiri Unu**

ARB: sceneSixChoiceReassureUna → sceneSixReassureUnaOutput

Spuštaš glas pre nego što starica preuzme trenutak.

„Ostani blizu. Neću te ostaviti ovde.”

Una ne odgovara, ali opet pronalazi tvoj rukav i drži ga sa više namere nego straha.

**Izbor: „To sam već čuo danas.”**

ARB: sceneSixChoiceHeardThatToday → sceneSixHeardThatTodayOutput → sceneSixFearMemoryUnlockedOutput

**Varijanta outputa: sceneSixHeardThatTodayOutput**

Žena se ne nasmeši.

„Onda su ljudi postali hrabriji sa istinom.”

Oči joj se suze.

„Ne sećaš me se.”

To nije pitanje.

Ne kažeš ništa.

Pljune u stranu, ali ne od besa. Od straha.

„Naravno da se ne sećaš.”

**Varijanta outputa: sceneSixFearMemoryUnlockedOutput**

Nešto u njenoj reakciji ne valja.

Ne plaši se onoga što jesi.

Plaši se onoga čega bi mogao da se setiš.

**Izbor: „Čega se tačno plašiš da ću se setiti?”**

ARB: sceneSixChoiceAskFearMemory → sceneSixAskFearMemoryOutput

Marina vilica se stegne.

„Istog onog zbog čega te je Eleanor dovukla ovde polumrtvog i molila me da te sakrijem. Istog onog zbog čega su ljudi sa crkvenim oznakama tri noći pretraživali potok.”

Pogleda ka vodenici.

„Sećanje nije milost. Ne tvoje.”

**Izbor: „Ko si ti?”**

ARB: sceneSixChoiceWhoAreYou → sceneSixWhoAreYouOutput

„Mara”, kaže. „Udovica vodenice. Čuvar vrata za koja niko ne priznaje da postoje.”

Ponovo podiže luk, ali ruka joj je izgubila deo sigurnosti.

„A tebe su već jednom doveli ovde. Noću. Umotanog u plašt. Krvario si kroz njega.”

Nešto ti se stegne iza očiju.

Ne sećanje.

Oblik sećanja.

„Ko me je doveo?”

Marina usta otvrdnu.

„Eleanor.”

**Izbor: „Poznavala si Eleanor?”**

ARB: sceneSixChoiceKnewEleanor → sceneSixKnewEleanorOutput → sceneSixUnaFeverOutput

**Varijanta outputa: sceneSixKnewEleanorOutput**

Na to ime Marino lice se promeni.

Na trenutak nije žena sa lukom. Samo je stara.

„Poznavala?” kaže Mara. „Ta žena mi je dvaput u jednoj zimi nogom otvorila vrata, ukrala poslednji čist zavoj, nazvala moju supu odvratnom, pa se tri dana kasnije vratila sa solju jer je rekla da krivica ima bolji ukus kad je začinjena.”

Mara ponovo pogleda tvoju odeću.

„Ako te je Eleanor poslala ovde, imala je razlog.”

„Mrtva je”, kažeš.

Mara zatvori oči.

Samo jednom.

Kada ih otvori, tvrđe su.

„Onda je imala razlog i nije imala vremena.”

**Varijanta outputa: sceneSixUnaFeverOutput**

Una se zaljulja.

Prvo pomisliš da se samo spotakla o labav kamen. Onda joj kolena popuste.

Hvataš je pre nego što udari o zemlju. Koža joj gori.

Mara iskorači tako brzo da joj luk skoro ispadne iz ruke.

„Spusti je. Polako.”

Una pokuša da progovori, ali umesto toga zakašlje. Zvuk je sitan i mokar. Prestar za dete.

Mara joj zasuče rukav, prouči umrljani zglob, pa palcem pritisne kožu ispod donje usne.

„Usne joj još nisu pocrnele”, kaže. „To znači da još imamo vremena. Ne mnogo.”

„Možeš li da joj pomogneš?”

Mara pogleda ka vodenici, pa ka suvom potoku.

„Mogu da oborim groznicu večeras. Za ostalo će trebati dani.”

Pokazuje iza vodenice.

„Groznokora ispod starog točka. Srebrni stolisnik kod slomljene ustave. Čista tkanina kuvana u gorkoj vodi. Ako imaš Eleanorin konac, drži ga blizu.”

**Izbor: Pokaži Mari konac sa tri čvora**

ARB: sceneSixChoiceShowThread → sceneSixShowThreadOutput

Izvadiš konac.

Mara zadrži dah pre nego što uspe to da sakrije.

„Gde si to našao?”

„Eleanor ga je imala.”

Mara ga ne uzima. Samo gleda.

„Tri čvora”, kaže. „Jedan za telo. Jedan za krv. Jedan za ime.”

Pogledaš je.

„Koje ime?”

Mara podigne oči ka tvojima.

„Ono koje su ti uzeli.”

Tišina posle toga teža je od vodenice.

**Izbor: „Šta znaš o meni?”**

ARB: sceneSixChoiceAskAboutSelf → sceneSixAskAboutSelfOutput → sceneSixFragmentedMemoryOutput

**Varijanta outputa: sceneSixAskAboutSelfOutput**

Mara se jednom nasmeje.

Nije to blag zvuk.

„Znam dovoljno da se plašim.”

„To nije odgovor.”

„Ne. To je jedini odgovor koji me je održao u životu.”

Nagne se bliže.

„Slušaj me pažljivo. Eleanor nije vukla strance kroz zimsko blato. Nije krila umiruće ljude u mojoj vodenici. I nije molila.”

Nešto hladno ti prođe kroz grudi.

„Molila je za tebe.”

**Varijanta outputa: sceneSixFragmentedMemoryOutput**

Primoraš sebe da se uhvatiš za taj osećaj.

Na delić sekunde:

Krv.

Sneg.

Fenjer.

Žena koja viče tvoje ime.

Onda nestane.

Dobijeno: fragmentirano sećanje.

**Izbor: „Zašto bi to uradila?”**

ARB: sceneSixChoiceWhySaveMe → sceneSixWhySaveMeOutput

Mara pogleda ka Uni, ili ka praznom putu gde je dete trebalo da bude.

„Zato što su neki ljudi dovoljno glupi da veruju da se duša može spasiti nakon što ju je svet već potrošio.”

Zatim tiše:

„I zato što si znao gde je bolest počela.”

**Izbor: Pitaj za bolest**

ARB: sceneSixChoiceAskSickness → sceneSixAskSicknessOutput → sceneSixSicknessHighAwarenessOutput

**Varijanta outputa: sceneSixAskSicknessOutput**

Mara pokaže kroz otvorena vrata. Na dalekom zidu vodenice neko je ugrebao reči u drvo.

NE PIJ ONO ŠTO JE BLAGOSLOVLJENO.

„Selo je mislilo da će ih crkvena voda zaštititi”, kaže. „Ljudi su donosili boce. Zdele. Deca su je hvatala šakama.”

Sećaš se tkanine odozdo.

Nije bunar.

Nije vazduh.

Počinje tamo gde ljudi dolaze čisti.

**Varijanta outputa: sceneSixSicknessHighAwarenessOutput**

Primećuješ novije ogrebotine ispod upozorenja.

Neko je pokušao da izbriše ime.

Ostalo je samo nekoliko slova.

„...REN”

Mara primeti da zuriš.

Izraz joj potamni.

„Eleanor je došla do istog zaključka.”

„I onda?”

„Onda se vratila.”

„Po šta?”

Mara te pogleda.

„Po tebe.”

**Izbor: „Izabrala je drugi put.”**

ARB: sceneSixChoiceSheChoseAnotherPath → sceneSixSheChoseAnotherPathOutput → sceneSixMissingUnaGuiltUnlockedOutput

**Varijanta outputa: sceneSixSheChoseAnotherPathOutput**

Mara proučava prazan put iza tebe.

„Gde je dete?”

Ne kažeš ništa.

Vilica joj se stegne.

„Eleanor joj je rekla da dođe ovde.”

„Došao sam sam.”

„To nije isto.”

Luk se ponovo podiže.

„Niko više ne dolazi sam. Samo stignu nakon što su nekoga ostavili.”

Kažeš da je izabrala drugi put.

„Deca ne biraju puteve”, kaže Mara. „Odrasli ne uspeju da ih sačuvaju.”

Reči padnu teže nego što bi trebalo.

**Varijanta outputa: sceneSixMissingUnaGuiltUnlockedOutput**

Ovog puta pustiš krivicu da dobije ime.

„Trebalo je da ostanem sa njom.”

Mara posle dugog trenutka spusti luk, ali lice joj ne omekša.

„Ako još diše, groznica će je naći do mraka. Seti se toga pre nego što te put nauči koliko je lako postati praktičan.”

**Izbor: „Pomozi meni, i možda još mogu pomoći njoj.”**

ARB: sceneSixChoiceHelpMeHelpHer → sceneSixHelpMeHelpHerOutput

Marine oči se izoštre.

„Eto. To je zvučalo kao neko koga bi Eleanor mrzela.”

Zatim se pomeri u stranu.

„Ali ipak ti je pomogla. Zato uđi.”

**Izbor: Uđi u vodenicu**

ARB: sceneSixChoiceEnterMill → sceneSixEnterMillOutput → sceneSixEnterMillWithUnaOutput → sceneSixReenterMillOutput

**Varijanta outputa: sceneSixEnterMillOutput**

Mara zastane na pragu i okrene se da nadgleda put. Ulaziš sam.

Vodenica je iznutra veća nego što je izgledala spolja. Grede nestaju u senci sivoj od brašna. Mlinski kamen stoji rascepljen nasred poda, okružen krugom pepela.

Džak pored starog točka se pomeri.

Nešto ga pocepa iznutra i padne na daske: pacov gotovo velik kao mladi pas, bez dlake duž kičme, žutih zuba mokrih od kaše od žita. Ne beži. Ovo mesto ga je previše dobro hranilo da bi poznavao strah.

**Varijanta outputa: sceneSixEnterMillWithUnaOutput**

Mara klekne pored Une napolju i rukom ti pokaže da uđeš.

„Nađi ono što nam treba. Ja ću je održati da diše.”

Ulaziš sam.

Vodenica je iznutra veća nego što je izgledala sa puta. Grede nestaju u senci sivoj od brašna. Mlinski kamen stoji rascepljen nasred poda, okružen krugom pepela.

Džak pored starog točka se pomeri.

Nešto ga pocepa iznutra i padne na daske: pacov gotovo velik kao mladi pas, bez dlake duž kičme, žutih zuba mokrih od kaše od žita. Ne beži. Ovo mesto ga je previše dobro hranilo da bi poznavao strah.

**Varijanta outputa: sceneSixReenterMillOutput**

Ponovo zakoračiš u mrak gust od brašna. Mara ostaje napolju. Vodenica se nije promenila dok te nije bilo, ali daske odgovaraju na tvoju težinu kao da te pamte.

**Izbor: Ubij ogromnog pacova nožem**

ARB: sceneSixChoiceKillRatWithKnife → sceneSixKillRatWithKnifeOutput

Pacov se baci na tebe pre nego što izvučeš nož do kraja. Težinom ti udari u cevanicu, a zubi zagrebu kožu čizme. Prikucaš ga uz slomljeni kamen i zariješ sečivo jednom, pa opet.

Umire nevoljno. Krv i mokro brašno pretvaraju se u bledu kašu ispod njega. Ujed je plitak, ali peče.

**Izbor: Ubij ogromnog pacova golim rukama**

ARB: sceneSixChoiceKillRatUnarmed → sceneSixKillRatUnarmedOutput

Pacov te udari nisko i brzo. Bez sečiva, hvataš ga iza lobanje dok ti kandže paraju podlaktice. Zubi prolaze kroz rukav i ulaze u meso.

Razbijaš ga o mlinski kamen dok ne prestane da se pomera. Do tada su ti šake klizave, ruke iskidane, a svaki otkucaj srca gura vatru kroz ujed.

**Izbor: Vrati se napolje**

ARB: sceneSixChoiceExitMill → sceneSixExitMillOutput

Povučeš se kroz vrata na hladan vazduh. Mara pogleda krv na tebi, pa tamu iza tebe. Ne postavlja pitanje. Ako je pacov još živ, čuješ ga kako se kreće među džakovima.

**Izbor: Pitaj za zvuk ispod poda**

ARB: sceneSixChoiceAskSoundBelow → sceneSixAskSoundBelowOutput → sceneSixSoundHighAwarenessOutput

**Varijanta outputa: sceneSixAskSoundBelowOutput**

Lice starice postane nečitljivo.

„Vodenica je šezdeset godina mlela žito”, kaže. „Onda je selo promenilo šta želi da melje.”

„Šta to znači?”

„Znači da su ljudi gladni na više načina.”

Struganje se ponovi.

Bliže.

**Varijanta outputa: sceneSixSoundHighAwarenessOutput**

Shvataš da zvuk prati tvoje disanje.

Tačno.

Mara primeti tvoj izraz.

Prvi put izgleda uplašeno.

Gurne ti ključ u ruku.

„Idi. I ako točak počne da se okreće, trči pre nego što shvatiš zašto.”

**Izbor: Pitaj šta čeka iza vodenice**

ARB: sceneSixChoiceAskForestWarning → sceneSixAskForestWarningOutput

„Šta čeka iza vodenice?”

Mara sasluša pitanje kao da ono ima korake.

„Šuma koja pamti da je nekad bila veća”, kaže. „Kamen stariji od puta. Mala pećina u kojoj su krijumčari prvo krili brašno, posle ljude, a na kraju stvari koje poštena ruka nije htela blizu ognjišta.”

Stegne konac oko zgloba.

„Ako se šiblje utiša, nemoj biti hrabar. Budi negde drugde.”

**Izbor: Odseci groznokoru ispod točka**

ARB: sceneSixChoiceTakeFeverbark → sceneSixTakeFeverbarkOutput

Stari točak se ne pomeri kada staneš ispod njega.

To te skoro razočara.

Groznokora raste u mokrom rascepu između točka i kamena, bleda pod korom i topla tamo gde je nož otvori. Miris je dovoljno oštar da ti natera suze na oči.

Ispod dasaka nešto jednom zastruže.

Nije blizu.

Nije dovoljno daleko.

Sečeš samo onoliko koliko je Mara tražila.

**Izbor: Sakupi srebrni stolisnik kod ustave**

ARB: sceneSixChoiceTakeSilverYarrow → sceneSixTakeSilverYarrowOutput

Slomljena ustava leži iza vodenice, napola zatrpana trskom i crnim blatom.

Srebrni stolisnik raste tamo gde se voda nekad razdvajala. Listovi su tanki kao riblje kosti, svetli čak i pod prljavštinom. Kada ga izvučeš, korenje izađe crveno.

Pogledaš ka suvom koritu.

Na trenutak skoro čuješ vodu kako se pomera.

Onda je to samo vetar.

**Izbor: Prokuvaj čistu tkaninu u gorkoj vodi**

ARB: sceneSixChoiceBoilCleanCloth → sceneSixBoilCleanClothOutput

U fioci koju je Mara opisala nalaziš traku platna i pocrneli gvozdeni lonac. Gorka voda potamni dok ključa. Ne smeđa. Ne crna. Nešto između, kao stara modrica ispod kože.

Držiš tkaninu ispod površine dok ti para ne natera suze na oči. Kada je podigneš, čista je na način koji ne deluje nevino.

**Izbor: Pripremi lek od gorke vode**

ARB: sceneSixChoicePrepareRemedy → sceneSixPrepareRemedyOutput

Napolju Mara drobi groznokoru poleđinom kašike, stolisnik cepa prstima, pa oboje uvija u prokuvanu tkaninu.

Spušta zavežljaj u gorku vodu. Para miriše na koru, metal i kišu zarobljenu u zatvorenoj sobi.

Una otvori oči kada joj činija priđe ustima. Pomažeš joj da pije. Zakašlje dvaput, a onda joj disanje nađe sporiji ritam. Groznica se povlači.

„Ovo nije lek”, kaže Mara. „Kupuje joj noć. Treba mi tri dana da izvučem ostatak iz krvi. Ako joj usne ostanu čiste, živeće.”

Mara joj navuče ćebe preko ramena.

„Ostaje kod mene dok ne bude mogla da stoji bez laganja o bolu.”

Una uhvati tvoj rukav, slabije nego ranije, ali sigurno.

„Idi”, šapne. „Vrati se ako ti put dozvoli.”

**Izbor: Prati Eleanorin put iza vodenice**

ARB: sceneSixChoiceFollowForestPath → sceneSixFollowForestPathOutput

Iza vodenice pronalaziš stazu koju je Mara opisala. Čim se mokro šiblje zatvori za tobom, njen glas i vodenica nestanu zajedno.

Šuma je gusta na pogrešan način. Grane vise prenisko. Korenje se pruža kroz blato kao vene. Onda ptice utihnu.

Medved izađe iza oborene jove. Star, širok, bez jednog uha. Blato mu je potamnelo njušku. Podigne se tek toliko da ti pokaže šta bi trčanje izazvalo, pa se spusti na sve četiri i zakrči stazu.

**Izbor: Polako se udalji od medveda**

ARB: sceneSixChoiceBackAwayFromBear → sceneSixBackAwayFromBearOutput

Spuštaš pogled i prepuštaš medvedu stazu, jedan pažljiv korak za drugim. Prati te nekoliko koraka, dišući dovoljno teško da pomera mokro lišće.

Ne trčiš. Na kraju skrene ka potoku, a šuma ponovo počne da proizvodi sitne zvuke. Kada zaobiđeš mesto, uspravan kamen te čeka iza jove.

**Izbor: Izvuci nož i oteraj medveda**

ARB: sceneSixChoiceDriveOffBear → sceneSixDriveOffBearOutput

Izvučeš nož i udariš njegovom kičmom o uspravan kamen. Metal zazvoni kroz drveće.

Medved ipak jurne. Ostaješ dok mu dah ne stigne do tvog lica, zatim zasečeš meki vrh njuške i bacaš se u stranu. Šapa ti zakači rame kao grana u padu.

Medved rikne, više iznenađen nego ranjen, i protutnji kroz šiblje. Ostaješ na nogama. Jedva. Iza pokidanih grana čeka uspravan kamen.

**Izbor: Pregledaj skriveni otvor pećine**

ARB: sceneSixChoiceInspectCaveMouth → sceneSixInspectCaveMouthOutput

Iza uspravnog kamena korenje pravi senku preduboku za popodne.

Sagneš se i pronađeš otvor.

Ne pećinu za pesme.

Usko grlo zemlje, mokrog kamena i hladnog vazduha koji diše napolje.

Pocepana traka sive tkanine visi sa korena. Na njoj, izbledelem ugljenom: krug presečen linijom.

Isti oblik. Ili dovoljno sličan da ti se stomak stegne.

Uzimaš tkaninu, jer je ostaviti deluje opasnije.

**Izbor: Uđi u pećinu**

ARB: sceneSixChoiceEnterCave → sceneSixEnterCaveOutput

Pećina ti grebe ramena dok ulaziš.

Unutra ima dovoljno mesta da se saviješ, ne dovoljno da zaboraviš težinu zemlje iznad glave. Čađ mrlja jedan zid. Neko je nekad ovde palio vatru, ne zbog toplote. Zbog čekanja.

U uglu stoji nabrekli drveni sanduk. Metalne ivice pozelenile su od starosti. Na poklopcu je isti znak kruga i linije.

Glava te zaboli pre nego što se setiš da ga prepoznaješ.

**Izbor: Otvori nabrekli sanduk**

ARB: sceneSixChoiceOpenCaveCache → sceneSixOpenCaveCacheCleanOutput → sceneSixOpenCaveCacheForcedOutput

**Varijanta outputa: sceneSixOpenCaveCacheCleanOutput**

Žica pronađe staru bravu kao da je već bila ovde.

Klik je sitan.

U pećini zvuči konačno.

Unutra nema blaga. Samo stvari ostavljene za dan kada nema boljih izbora: kratak zarđali mač, ružan kožno-gvozdeni oklop i novčić bez kraljevog lica.

Samo presečeni krug.

Kada ga uzmeš, hladnoća predugo ostaje u dlanu.

**Varijanta outputa: sceneSixOpenCaveCacheForcedOutput**

Brava te odbija, pa nateraš drvo da odgovori umesto nje.

Pukne dovoljno glasno da pećina zadrži dah.

Unutra nema blaga. Samo stvari ostavljene za dan kada nema boljih izbora: kratak zarđali mač, ružan kožno-gvozdeni oklop i novčić bez kraljevog lica.

Samo presečeni krug.

Možda si polomio sanduk. Nisi polomio ono što je čekalo unutra.

**Izbor: Napusti put od vodenice ka Dolini**

ARB: sceneSixChoiceLeaveForValley → sceneSixLeaveForValleyOutput

Kada se vratiš, vodenica deluje manja.

Možda zato što je put iza nje postao stvaran.

Mara stoji na zadnjim vratima i ne oprašta se nežno.

„Put ka Dolini naglo pada posle jova. Drži se dalje od glavnog kamenja do zore. Ljudi sa čistim čizmama koriste glavno kamenje.”

Zastane.

„I kada čuješ nekoga da govori tiše od misli, nemoj odmah odgovoriti. Odgovori su način da te pronađu.”

Vrata vodenice zatvore se iza tebe.

Ispred, zemlja se spušta ka Dolini.

# Scena 7 - Krčma kraj puta

ARB naslov: sceneSevenTitle

Krčma kraj puta uvodi novi socijalni prostor, Janu, Milu i grupu muškaraca kod šanka. Scena testira odnos prema zlostavljanju, novcu, reputaciji i moralnoj ceni “pomoći”.

**In-game text**

ARB telo: sceneSevenBody

Krčma te čeka tamo gde put od vodenice ponovo počinje da pamti ljude.

Nije velika. Nizak krov, grede potamnele od dima, kapci nabrekli od kiše. Napolju se dvoja kola krive u blatu. Unutra te toplota pritisne pre nego dobrodošlica.

Niko ne prestaje da priča kada uđeš.

To je skoro olakšanje.

Kod šanka, trojica muškaraca u prljavim putnim kaputima zarobila su krčmaricu između smeha i posla. Jedan joj stalno pomera čaše tik izvan domašaja. Drugi baca bakarne novčiće u prosuto pivo i govori joj da klekne ako hoće platu. Treći posmatra sobu i smeši se samo kada neko skrene pogled.

Krčmaričino lice mirno je onako kako je pesnica mirna kada je stegnuta.

Iza ognjišta, žena u crvenom šalu sedi sama. Našminkane oči. Umorne ruke. Ona vrata posmatra pažljivije nego što iko posmatra tebe.

## Mapa izbora i uslova

| **Izbor**                          | **Uslov / status**         | **Glavni output key**                   | **Napomena**                                                               |
|------------------------------------|----------------------------|-----------------------------------------|----------------------------------------------------------------------------|
| Stani u odbranu krčmarice          | Početni izbor u krčmi.     | sceneSevenDefendTavernkeeperOutput      | +EMP/+CNV; staješ između nasilnika i krčmarice.                            |
| Ne mešaj se i posmatraj            | Početni izbor u krčmi.     | sceneSevenStayNeutralOutput             | Posmatrački put; manje rizika, manje poverenja.                            |
| Pridruži se muškarcima za šankom   | Početni izbor u krčmi.     | sceneSevenJoinBulliesOutput             | +RUT; otvara put kroz nasilnike.                                           |
| Razgovaraj sa ženom u crvenom šalu | Nakon početnog kontakta.   | sceneSevenSpeakWithJanaOutput           | Uvod u quest nestalog deteta.                                              |
| „Pronaći ću je.”                   | Jana traži pomoć.          | sceneSevenAcceptChildQuestOutput        | +EMP; prihvataš potragu za Milom.                                          |
| „Koliko plaćaš?”                   | Jana traži pomoć.          | sceneSevenAskRewardOutput               | Pragmatičan put; novac kao motiv.                                          |
| „Ne mogu da ti pomognem.”          | Jana traži pomoć.          | sceneSevenRefuseChildQuestOutput        | Odbijanje quest-a.                                                         |
| Pretraži dvorište krčme            | Istraga.                   | sceneSevenSearchTavernYardOutput        | +AWR; trag ka ugljari.                                                     |
| Suoči se sa muškarcima kod ugljare | Nakon tragova/informacija. | sceneSevenConfrontBulliesOutput         | Sukob kod ugljare.                                                         |
| Vrati dete i odbij novac           | Mila spasena.              | sceneSevenReturnChildRefuseRewardOutput | +EMP/+INF seed.                                                            |
| Vrati dete i uzmi novac            | Mila spasena.              | sceneSevenReturnChildTakeRewardOutput   | Pragmatična nagrada.                                                       |
| Traži više od novca                | Moralno najgori put.       | sceneSevenDemandSexualPaymentOutput     | +RUT; dobija se uznemirujući fragment sećanja, ali uz veliku moralnu cenu. |

## Tekstovi izbora i ishoda

**Izbor: Stani u odbranu krčmarice**

ARB: sceneSevenChoiceDefendTavernkeeper → sceneSevenDefendTavernkeeperOutput

Staješ između muškaraca i šanka pre nego što odlučiš da li je to pametno.

Soba se istanji oko tog pokreta.

„Platite joj”, kažeš.

Čovek sa novčićima te odmeri. Vidi put na tebi. Možda vodenicu. Možda nešto gore.

Prvo njemu osmeh popusti.

Krčmarica ti se ne zahvali. Ne još. Samo uzme novčiće dok se muškarci pretvaraju da su ionako hteli da odu.

Dok prolaze, jedan ti okrzne rame.

„Put je napolju uzak”, promrmlja.

Obećanje. Ili poziv.

**Izbor: Ne mešaj se i posmatraj**

ARB: sceneSevenChoiceStayNeutral → sceneSevenStayNeutralOutput

Pustiš da soba zadrži svoj oblik.

Muškarci se smeju. Krčmarica se sagne, pokupi novčiće sa mokrog poda i ispravi se ne gledajući nikoga.

To nije hrabrost.

To je praksa.

Od ognjišta, žena u crvenom šalu posmatra kako ti posmatraš. Izraz joj kaže da je naučila cenu neutralnih ljudi.

**Izbor: Pridruži se muškarcima za šankom**

ARB: sceneSevenChoiceJoinBullies → sceneSevenJoinBulliesOutput

Nasmeješ se sa njima.

Lakše je nego što bi trebalo.

Čovek sa novčićima pravi ti mesto za šankom. Krčmarica podigne oči ka tvojima, pa ih spusti. Ne strah. Procena.

„Novi drumski prijatelj”, kaže jedan. „Pij sa nama, onda. Volimo ljude koji razumeju kako soba funkcioniše.”

Iza ognjišta, žena u crvenom šalu potpuno se ukoči.

**Izbor: Razgovaraj sa ženom u crvenom šalu**

ARB: sceneSevenChoiceSpeakWithJana → sceneSevenSpeakWithJanaOutput

Žena u crvenom šalu dozvoli ti da priđeš, ali ruka joj ostaje blizu malog noža sakrivenog pod stolom.

„Zovem se Jana”, kaže. „Ako hoćeš toplinu, plati krčmarici. Ako hoćeš laži, pitaj muškarce za šankom. Ako hoćeš mene, vrati se kada mi ćerka bude kod kuće.”

Poslednje reči skoro puknu.

Skoro.

„Zove se Mila. Sedam godina. Smeđa kosa. Fali joj jedan prednji zub. Igrala se iza štale pre sumraka. Onda je nestala.”

Jana spusti tri srebrnjaka na sto.

„To imam. Nađi je ako još može da se nađe.”

**Izbor: „Pronaći ću je.”**

ARB: sceneSevenChoiceAcceptChildQuest → sceneSevenAcceptChildQuestOutput

„Pronaći ću je.”

Jana te gleda kao da je dobrota još jedna vrsta prevare.

Onda sklopi prste oko srebra i povuče ga nazad.

„Dovedi je da diše”, kaže. „O dugu ćemo se svađati posle.”

**Izbor: „Koliko plaćaš?”**

ARB: sceneSevenChoiceAskReward → sceneSevenAskRewardOutput

„Koliko plaćaš?”

Jani se usta stegnu, ali ponovo gurne tri srebrnjaka napred.

„Sve što imam, a da se troši. Imam i druge stvari za koje muškarci misle da mogu da im odrede cenu. Nemoj me terati da ih nabrajam.”

Stid u njenom glasu nije njen. Pripada svima koji su je naučili da očekuje to pitanje.

**Izbor: „Ne mogu da ti pomognem.”**

ARB: sceneSevenChoiceRefuseChildQuest → sceneSevenRefuseChildQuestOutput

„Ne mogu da ti pomognem.”

Jana klimne jednom, kao da ništa drugo nije ni očekivala i mrzi sebe što je uopšte pitala.

„Onda nemoj izgledati tužno zbog toga”, kaže. „Tužna lica su za ljude koji hoće zaslugu bez tereta.”

**Izbor: Pretraži dvorište krčme**

ARB: sceneSevenChoiceSearchTavernYard → sceneSevenSearchTavernYardOutput

Dvorište iza krčme je blato, slama i stari tragovi točkova.

Kod vrata štale nalaziš dečji otisak napola ispunjen kišom. Pored njega: pepeo jeftinog duvana za lulu i plava traka zakačena za ekser.

Niska šupa stoji iza kola, tamo gde drže ugalj na suvom.

Iznutra dolazi sitan zvuk.

Ne plač.

Napor da se ne plače.

**Izbor: Pitaj muškarce za nestalo dete**

ARB: sceneSevenChoiceAskBulliesAboutChild → sceneSevenAskBulliesAboutChildOutput

Piješ sa muškarcima dok im oprez ne omekša.

Jedan se požali na devojčicu pre nego što se seti da ona ne bi trebalo da postoji.

„Mala gamad je videla obeležene boce”, promrmlja. „Videla koja kola su ih odnela. Bert kaže da drumski kupci više plaćaju tiho dete nego mrtvog svedoka.”

Ostali zaćute.

Onda pogledaju u tebe.

Čekaju da vide kakvog su čoveka pozvali među sebe.

**Izbor: Suoči se sa muškarcima kod ugljare**

ARB: sceneSevenChoiceConfrontBullies → sceneSevenConfrontBulliesOutput

Ugljara miriše na vlažne džakove i stari dim.

Mila je unutra, vezana konopcem prevelikim za njene zglobove. Prvo te pronađu njene oči. Ne doziva. Pametno dete.

Muškarci ti zatvore vrata iza leđa.

„Nije tvoja”, kaže jedan.

Drugi čizmom kucne bočnu stranu sanduka. Na drvetu je bleda crkvena oznaka.

Sada je motiv dovoljno jasan: devojčica je videla njihovu trgovinu. Blagoslovljenu vodu, ukradene boce, imena vučena kroz blato. Svedok dovoljno mali da se proda i dovoljno siromašan da nestane.

**Izbor: Izvuci dete napolje**

ARB: sceneSevenChoiceRescueChild → sceneSevenRescueChildOutput

Pokreneš se pre nego što odluče ko će prvi da zamahne.

Nije čisto. Stolica pukne. Nečiji zub udari u zid. Mila se zavuče pod džakove kada joj kažeš da se zavuče, a kada poslednji muškarac padne na jedno koleno, staneš između njega i deteta.

„Trči ka ognjištu”, kažeš joj.

Ovog puta trči.

**Izbor: Izdaj muškarce i uzmi dete**

ARB: sceneSevenChoiceBetrayBullies → sceneSevenBetrayBulliesOutput

Nasmeješ se kao da si još jedan od njih.

Onda presečeš Milin konopac.

Jedan dah niko ne razume sobu.

To je dovoljno.

Najbliži muškarac posegne ka tebi; njegovom sopstvenom čašom mu razbiješ usta. Drugi se oklizne u ugljenu prašinu. Treći zaključi da je lojalnost manje korisna od disanja i pobegne kroz bočna vrata.

Mila zuri u tebe, tresući se.

„Jesi li i ti loš?” pita.

Nemaš čist odgovor.

„Ne večeras”, kažeš.

**Izbor: Ostani uz muškarce**

ARB: sceneSevenChoiceStayWithBullies → sceneSevenStayWithBulliesOutput

Ne pomeraš se ka konopcu.

Dete shvati pre muškaraca.

To je najgori deo.

Jedan od njih te pljesne po ramenu.

„Znao sam da imaš pameti.”

Napolju, krčma nastavlja da govori. Unutra, Mila prestaje da gleda u tebe.

Nešto u tebi postaje lakše za nošenje zato što je postalo manje.

**Izbor: Vrati dete i odbij novac**

ARB: sceneSevenChoiceReturnChildRefuseReward → sceneSevenReturnChildRefuseRewardOutput

Jana vidi Milu pre nego što dete stigne do sobe.

Zvuk koji ispusti nije reč.

Mila se zakuca u nju, a Jana se savije oko nje toliko čvrsto da deluje bolno.

Kada se srebro pojavi u Janinoj drhtavoj ruci, zatvoriš joj prste oko njega.

„Zadrži.”

Pogleda gore, sumnjičava prema milosti čak i sada.

„Šta onda hoćeš?”

Jednom te odgovor ne košta ništa.

„Da spava negde gde vrata mogu da se zaključaju.”

**Izbor: Vrati dete i uzmi novac**

ARB: sceneSevenChoiceReturnChildTakeReward → sceneSevenReturnChildTakeRewardOutput

Jana jednom rukom drži Milu, a drugom ti plaća.

Tri srebrnjaka. Topla od njenog dlana.

„Rekla sam da ću platiti”, kaže.

Uzimaš ih jer su obećanja jedna od retkih valuta koje ovo mesto još razume.

Mila gleda kako novčići nestaju u tvojoj ruci i ne kaže ništa.

**Izbor: Traži više od novca**

ARB: sceneSevenChoiceDemandSexualPayment → sceneSevenDemandSexualPaymentOutput

Pustiš da srebro ostane između vas.

„Više od novca”, kažeš.

Jana se ukoči.

Nije iznenađena. To je gore.

Na trenutak vidiš koliko čovek može da bude umoran pre nego što prestane da svaku uvredu zove njenim imenom.

„Kad ona zaspi”, kaže Jana.

U tome nema nežnosti. Nema želje. Samo računica i vrata koja se negde u njoj zatvaraju.

Kasnije, kada je soba mračna i stvar se završi bez nežnosti, vidiš znak visoko na njenoj butini: krug presečen tankom linijom.

Stomak ti se okrene.

Fragment sećanja se otvori.

Crveni šal na podu. Ženski glas koji govori: „Ne odgovaraj kada šapuće.”

Tvoja ruka, mlađa ili samo čistija, crta isti presečeni krug u pepelu.

Onda se sećanje sklopi.

Jana ne pita šta si video.

Već je platila previše.

# Dodatak A - Pokrivenost ARB narativnih ključeva

Uključeno story ključeva: 270 / 270.

Svi MP narativni ključevi iz opsega introScene + sceneOne–sceneSeven uključeni su u dokument.

| **Prefix** | **Uključeno** | **Ukupno u ARB-u** |
|------------|---------------|--------------------|
| introScene | 3             | 3                  |
| sceneOne   | 29            | 29                 |
| sceneTwo   | 15            | 15                 |
| sceneThree | 19            | 19                 |
| sceneFour  | 21            | 21                 |
| sceneFive  | 81            | 81                 |
| sceneSix   | 68            | 68                 |
| sceneSeven | 34            | 34                 |
