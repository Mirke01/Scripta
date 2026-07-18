**MP priča**

*Sinhronizovana verzija prema app_sr.arb*

Radni narativni dokument / story bible za mušku kampanju

**Proširena i implementirana verzija:** dodata i kanonski integrisana Scena 8 — „Pesma kod starog gaza”.

**Status dokumenta**

Ova verzija zamenjuje zastarele delove iz dokumenta „MP prica.docx” i kao izvor istine koristi MP narativne ključeve iz „app_sr.arb”. UI tekstovi, login ekran, Valerijina kampanja i ostali ne-MP lokalizacioni ključevi nisu ubačeni u glavni narativni tok.

| **Stavka**                  | **Vrednost**                                                                              |
|-----------------------------|-------------------------------------------------------------------------------------------|
| Izvor istine                | app_sr.arb                                                                                |
| Uključeni story opseg       | introScene + sceneOne–sceneEight (sinhronizovano sa Flutter logikom)                         |
| Broj trenutnih MP ključeva u app_sr.arb | 465 za introScene + sceneOne–sceneEight                                                    |
| Stari dokument              | Korišćen kao kontekst za mehaniku, terminologiju i ton, ali je narativ prepisan po ARB-u. |
| Jezik/stil                  | Srpski, ekavica, tamna low-fantasy atmosfera, Tihi glas ostaje diskretan.                 |


**Napomena o proširenju**

Ova verzija sadrži i **Dodatak B - proširenja i implementirane dopune**. Deo Dodatka B je još uvek story-design draft, ali proširenja za Scene 6–8 sada postoje u `app_sr.arb` i u Flutter logici. Zbog toga Dodatak B više ne treba čitati kao isključivo budući materijal, nego kao kombinaciju implementiranih grana, dodatnih dizajn beleški i kandidata za kasnije proširenje. **Scena 8 je implementirana sa 86 `sceneEight` ključeva, čuvanjem posledica, autosave podrškom i lokalizacijama za srpski, engleski i španski.**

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

9.  Scena 8 - Pesma kod starog gaza

10. Dodatak B - Proširenja i implementirane dopune: banda, Jana/Mila, bobby pin, medved i tetovaža

# 3.0 Kanonska mapa celog poglavlja

Ova sekcija je sažeti kanonski sloj iznad pojedinačnih scena. Kada se tekst neke scene, Dodatak B i trenutna aplikacija razlikuju, ova mapa opisuje **važeću strukturu toka**. Ona ne zamenjuje in-game tekstove, nego određuje kojim redom se događaji mogu desiti, šta je obavezno i gde se grana završava.

## 3.1 Legenda statusa

| **Oznaka** | **Značenje** |
|---|---|
| OBAVEZNO | Čvor kroz koji igrač mora proći da bi nastavio glavnim tokom. |
| USLOVNO | Čvor postoji samo ako je raniji predmet, odluka, stat ili flag dostupan. |
| OPCIONO | Čvor produbljuje trag, odnos ili resurse, ali ne blokira nastavak. |
| IZLAZ | Završava scenu i vodi u sledeću lokaciju ili wrap-up ekran. |
| GAME OVER | Trenutna smrt protagonista i prelazak na `GameOverView`. |
| HOOK | Kanonska obaveza za kasniju posledicu; ne mora još biti implementirana u ovom poglavlju. |

## 3.2 Glavni tok

```text
PROLOG
  └─ Nastavi
      ↓
SCENA 1: DONJA SOBA / CENTRALNI HUB
  ├─ OBAVEZNO: pretraži sobu → otkrij dva tela
  ├─ OPCIONO: Scena 2, Milišin leš → pismo, nož, polovina prstena
  ├─ OBAVEZNO ZA IZLAZ: Scena 3, leš kod vrata → žica, vosak, tamni napitak
  ├─ USLOVNO: popij napitak → ponovo pretraži sobu → Scena 4, Eleanor
  └─ IZLAZ IZ PODRUMA
      ├─ običan/tamni ključ → tih ulaz u Scenu 5
      ├─ paklc → tih ulaz u Scenu 5
      └─ razvaljena vrata → bučan ulaz u Scenu 5
          ↓
SCENA 5: STRAŽAR I UNA
  ├─ mirno razrešenje → Una živa, ostaje sa stražarom
  ├─ spasavanje/bekstvo → Una može poći sa MP-jem
  ├─ nasilno razrešenje → stražar razoružan ili mrtav
  ├─ mračno razrešenje → Una mrtva
  └─ GAME OVER: neuspešan napad ili neuspešno bekstvo
          ↓
PUT: jedina trenutna destinacija je Stara vodenica
          ↓
SCENA 6: STARA VODENICA
  ├─ OBAVEZNO: odnos sa Marom i pitanje Eleanor
  ├─ USLOVNO: ako je Una prisutna → Gorka voda → pripremi lek
  ├─ OBAVEZNO: uđi u vodenicu
  ├─ USLOVNO OBAVEZNO: razreši pacova ako pripremaš lek za Unu
  ├─ OBAVEZNO: šumska staza → prvi susret sa medvedom
  ├─ OBAVEZNO: pećina → otvori skrovište
  ├─ OBAVEZNO: drugi susret sa medvedom → povlačenje/mamac/borba
  ├─ GAME OVER: fatalan pokušaj ubistva medveda
  └─ IZLAZ: put ka Dolini
          ↓
SCENA 7: KRČMA KRAJ PUTA
  ├─ OBAVEZNO: odbrani / posmatraj / pridruži se ponižavanju krčmarice
  ├─ OBAVEZNO: razgovaraj sa Janom
  ├─ brzi izlaz: odbij potragu → put ka Dolini
  ├─ Jana/Mila istraga
  │   ├─ OBAVEZNO: Janina poslednja informacija + skrivena istina
  │   ├─ OBAVEZNO: dvorište
  │   ├─ OBAVEZNO: najmanje 2 od 3 traga
  │   ├─ OBAVEZNO: štala
  │   ├─ OBAVEZNO: otvori/razvali ugljaru
  │   ├─ OBAVEZNO: umiri ili zapreti Mili → pitaj šta je videla
  │   └─ RAZREŠENJE: stealth / prevara / otkup / prodaja / band ruta
  ├─ band ruta: posao / dvostruka igra / opljačkaj sve
  ├─ GAME OVER: frontalna borba ili neuspešno razrešenje zasede
  └─ IZLAZ: svaki ne-smrtni završetak → spoljašnji put ka Dolini
          ↓
SCENA 8: PESMA KOD STAROG GAZA
  ├─ OBAVEZNO: susret sa Nešom / Šonelicom i odluka o Dunjinom questu
  ├─ brzi mračni izlaz: opljačkaj Nešu → Dunja ostaje zarobljena
  ├─ istraga otmice: rečno blato / slatkasti dim / modra so
  ├─ OBAVEZNO: Tomina šupa i mini-bašta
  ├─ OBAVEZNO ZA PUNI QUEST: otkrij Tominu trgovinu Sanovnikom
  ├─ OBAVEZNO: pronađi stari skelski logor
  ├─ OPCIONO LORE: Vidan → Sivi gaz → MP-jeva ranija sabotaža pošiljke
  ├─ RAZREŠENJE: pripremljena borba / stealth / pregovor / otkup / izdaja
  ├─ GAME OVER: nepripremljen frontalni napad
  ├─ OBAVEZNO POSLE RESCUE-A: druga kesica modre soli
  ├─ završna odluka: Dunja / Toma / uništenje proizvodnje
  └─ IZLAZ: ulazak u Dolinu sa učitanim dugovima i saveznicima
```

## 3.3 Kanonski čvorovi po sceni

| **Scena** | **Ulaz** | **Obavezni čvorovi** | **Opcioni/uslovni čvorovi** | **Izlaz** |
|---|---|---|---|---|
| Prolog | Nova MP kampanja. | Uvodni tekst; `Nastavi`. | Nema. | Scena 1. |
| Scene 1–4 | MP se budi sa 50 HP, ranom, amnezijom i krvlju ispod noktiju. | Pretraga sobe; otkrivanje dva tela; pribavljanje načina za izlaz. | Milišino pismo/nož/prsten; odluka o napitku; Eleanorino telo; zavoj; mast; tri čvora; tamni ključ. | Scena 5, tih ili bučan ulaz. |
| Scena 5 | Ulaz zavisi od načina otvaranja vrata. | Identitet/situacija; odluka o Uni i stražaru; pravac ka vodenici. | Dokaz masti, poruka, pitanje o redu, konac, nasilje, napitak, mito. | Travel ekran → Stara vodenica. |
| Scena 6 | Sa Unom ili bez nje. | Mara; Eleanor; ulazak u vodenicu; šumska staza; medved; pećina; sanduk; drugi medved. | Pacov i Gorka voda obavezni su samo za Unin lek; lična pitanja; zvuk ispod poda; tihi ili nasilni cache; ubistvo medveda. | Scena 7 na putu ka Dolini. |
| Scena 7 | MP ulazi u krčmu i zatiče zlostavljanje krčmarice. | Početni socijalni stav; Jana; odluka o questu. Ako je quest prihvaćen: istraga i konačni ishod Mile. | Mali Radojica i banda; paklc; knjižica; zaseda; otkup; band quest; reward i Jana grane. | Spoljašnji put ka Dolini i Scena 8. |
| Scena 8 | Put od krčme stiže do reke; Nešo/Šonelica traži pomoć za otetu sestru Dunju. | Odluka o questu; tragovi napada; Toma i bašta; pronalazak logora; sudbina Dunje; odluka o modroj soli. | Pljačka Neše; Tomina tajna; Vidanov flešbek; borba, stealth, pregovor, otkup; sudbina Tome i Vidana. | Ulazak u naseljeni deo Doline sa novim kontaktima, dugovima i lore tragom o Orvenu. |

## 3.4 Obavezna logika istrage u Sceni 7

Fizička istraga ne sme preskočiti sledeći redosled:

1. `jana_child_quest_active`
2. `jana_asked_last_seen`
3. `jana_hidden_truth_known`
4. `tavern_yard_searched`
5. Najmanje dva od tri:
   - `blue_ribbon_inspected`
   - `pipe_ash_inspected`
   - `cart_tracks_inspected`
6. `stable_searched`
7. `coal_shed_unlocked`
8. `mila_found`
9. Umirivanje ili pretnja Mili
10. `mila_questioned` + dolazak bande kod ugljare
11. Rescue, izdaja, prodaja ili band završetak
12. `mpTravelChoiceValley`

Direktno pitanje bandi o Mili dostupno je pre fizičkih tragova, ali pokreće zasedu i ne zamenjuje istragu.

## 3.5 Kanonske game-over grane

| **Lokacija** | **Izbor / uzrok** | **Uslov smrti** | **Kako se izbegava** |
|---|---|---|---|
| Scena 5 | Napadni stražara. | MP nema istovremeno nož, popijen napitak i stavljen zavoj. | Dokazi i miran put, ili potpuna fizička priprema. |
| Scena 5 | Uzmi Unu i beži. | HP je manji od 55. | Stabilizovati telo ili izabrati drugi način spasavanja. |
| Scena 5 | Neuspešno smirivanje → duel. | MP ulazi u duel bez pune pripreme za pobedu nad stražarom. | Manipulacija, mito ili ranije dokazivanje masti. |
| Scena 6 | Pokušaj ubistva drugog medveda. | Nema napitka, zavoja, mača ili oklopa, ili je HP 25 ili manje. | Povuci se, upotrebi oklop kao mamac ili ispuni borbene uslove. |
| Scena 7 | Pokušaj da govorom zaustaviš zasedu. | `CNV < 3` i `RUT < 3`. | Predati plen, sakriti nož uz dovoljan AWR/CNV ili pokazati relevantan dokaz. |
| Scena 7 | Istina o Milišinom nožu. | Nema polovine prstena ni pročitanog pisma. | Poneti dokaz iz Scene 2. |
| Scena 7 | Slaži da je nož kupljen. | `CNV < 7` ili `AWR < 7`. | Reći istinu sa dokazom ili izabrati drugi izlaz iz zasede. |
| Scena 7 | Tvrdi da si ubio Milišu. | Nema mača i oklopa, ili nema `RUT >= 5` / `CNV >= 6`. | Ne provocirati bandu bez ekstremne pripreme. |
| Scena 7 | Frontalno spasi Milu od cele bande. | Uvek fatalno u trenutnom kanonu. | Stealth, prevara, otkup ili dvostruka igra. |
| Scena 8 | Napadni rečni logor bez osmatranja. | MP ne zna raspored, Dunja je na dohvat čuvara, a banditi kontrolišu čamac i prilaze. | Prvo osmotriti logor i iskoristiti čekrk, trsku, distrakciju ili pregovor. |
| Scena 8 | Napadni logor bez dovoljnog HP-a, noža i borbene opreme. | Telo i oprema ne mogu izdržati četvoricu pripremljenih bandita. | Stealth, pregovor preko modre soli, otkup ili odustajanje. |

**Poznati implementation blocker za medveda:** kanonski uspeh zahteva potpuno stabilizovano telo, netaknut HP put, nož, rđavi mač i stari oklop, bez borbe sa pacovom i bez rane od prvog medveda. Trenutni `_canKillBear` dodatno zahteva `health == 50`, iako napitak i zavoj podižu početnih 50 HP na 90. Taj numerički uslov treba ispraviti pre nego što se grana smatra stvarno dostižnom iz `GameState.initial()`.


## 3.6 Obavezna logika istrage u Sceni 8

Scena 8 koristi isti princip kao potraga za Milom: lokacija se ne dobija zato što je igrač izabrao jedini vidljiv taster, nego zato što je povezao fizičke i društvene tragove.

1. `scene_eight_sister_quest_active`
2. Nešov opis napada i/ili `scene_eight_cart_searched`
3. Najmanje dva od tri traga, osim ako Toma direktno prizna lokaciju:
   - `river_mud_clue`
   - `sweet_smoke_clue`
   - `blue_salt_toma_link`
4. `toma_met`
5. `toma_drug_trade_known` ili dovoljno jak pritisak da Toma prizna vezu sa banditima
6. `toma_location_revealed` ili uspešno povezivanje tragova duž obale
7. `bandit_camp_found`
8. `bandit_camp_observed` za uspešnu borbu/stealth; pregovor može početi bez potpunog osmatranja, ali je rizičniji
9. Opcioni lore: `vidan_recognized` → `sivi_gaz_sabotage_known`
10. Rescue, otkup, izdaja ili GAME OVER
11. Ako je Dunja živa: `dunja_hidden_blue_salt_revealed`
12. Odluka o Tominoj proizvodnji
13. `scene_eight_completed` → ulazak u Dolinu

Tomin reveal ne sme da ga pretvori u tajnog vođu otmice. Njegova krivica je posredna i stvarna: banditima je rekao šta mu treba i ko takvu robu obično nosi, ali nije znao da će oteti Dunju. Vidan i njegovi ljudi donose odluku da čoveka pretvore u robu.

# 4.0 Kanonska tabela: izbor → stat/flag → posledica

Ova tabela navodi odluke koje menjaju tok ili imaju obavezujuću posledicu. Čisto informativni dijalozi bez stat/flag promene nisu ponovljeni. Numeričke promene su trenutne vrednosti iz aplikacije; `HOOK` označava posledicu koju naredna poglavlja moraju ispoštovati.

## 4.1 Donja soba i tela

| **Izbor** | **Stat / flag / predmet** | **Neposredna posledica** | **Kasnija posledica** |
|---|---|---|---|
| Pogledaj sebe | `AWR +1`; `lookedAtSelf`; `innerDoubtUnlocked` | Uvodi ranu, tuđu košulju i krv ispod noktiju. | Otvara sumnju da MP nije samo žrtva; osnova za Eleanor flešbek. |
| Pročitaj Milišino pismo | `AWR +1`; `wallCorpseLoveLetterRead` | Otkriva trg, red, suvi potok i vodenicu. | Dokaz pred bandom; omogućava pitanje o redu u Sceni 5. |
| Uzmi Milišin nož | `CNV +1`; `hasKnife` | Otključava borbu i crafting. | Banda prepoznaje nož; može pokrenuti smrtonosnu zasedu. |
| Uzmi polovinu prstena | `AWR +1`; `hasHalfThinRing` | Dobija se trag „M“. | Dokaz da je leš Miliša; deo cene za otkup Mile. |
| Otvori šaku leša kod vrata | `AWR +1`; `doorCorpseHandOpened` | MP vidi svežanj neodgovarajućih ključeva. | Nema funkcionalni ključ; tekst mora jasno reći da nijedan ne otvara podrumska vrata. |
| Pretraži pojas | `AWR +1`; žica, vosak, novac | Otvara odluku o napitku i crafting. | Novac/paklc imaju vrednost u Scenama 5–8. |
| Popij tamni napitak | `CNV +1`; `HP +25`; `potionIngested` | Stabilizuje percepciju i otkriva Eleanorino telo pri ponovnoj pretrazi. | Gubi se mogućnost davanja napitka Uni; omogućava silu nad vratima i punu borbenu pripremu. |
| Sačuvaj tamni napitak | `AWR +1`; `hasDarkPotion` | MP ostaje slabiji i ne vidi Eleanorino telo. | Napitak može stabilizovati Unu; izlaz zahteva paklc. |
| Prospi tamni napitak | `CNV +1`; `darkPotionSpilled` | Napitak je trajno izgubljen. | Nema Eleanorine skrivene scene ni pomoći Uni; fizički putevi su slabiji. |
| Napravi paklc | `hasBobbyPin`; troši savijenu žicu | Otključava tih izlaz; nož i vosak ostaju. | Paklc može tiho otvoriti pećinski sanduk ili kasnije brave. |
| Uzmi Eleanorinu poruku | `AWR +1`; `hasCharcoalMarkedCloth` | Trag: izvor nije bunar ni vazduh. | Povezuje crkvenu podelu sa bolešću; slabi stražarovu sigurnost. |
| Stavi zavoj | `HP +15`; `bandageApplied` | Stabilizuje ranu. | Uslov za pobedu nad stražarom i deo borbene pripreme. |
| Pregledaj Eleanorin tamni ključ | `AWR +1`; `strangeKeyMemoryUnlocked` | Prvi neposredni odgovor tela na Tihi glas. | Zastrašuje bandu i postavlja `quiet_voice_interest`. |
| Uzmi konac sa tri čvora | `EMP +1`; `hasThreeKnotThread` | MP nosi Eleanorin lični zavet. | Dokaz pred Unom i Marom; veza sa ukradenim imenom. |
| Otključaj vrata ključem | `AWR +1`; `doorOpened`; bez buke | Tih izlaz. | Scena 5 koristi tihi ulaz i nudi posmatranje. |
| Obij vrata paklcem | `AWR +2`, `CNV +1`; troši paklc | Tih izlaz. | Paklc više nije dostupan za pećinski sanduk. |
| Razvali vrata | Uspeh: `HP -10`; `doorOpenedByForce` | Bučan izlaz. | Stražar odmah zna da je MP prisutan; nema početnog posmatračkog prostora. |

## 4.2 Stražar i Una

| **Izbor** | **Stat / flag** | **Neposredna posledica** | **Kasnija posledica** |
|---|---|---|---|
| Pitaj šta je dete uradilo | `EMP +1`; zna se Eleanorino ime | Humanizuje Unu i otvara pregled ruke. | Vodi ka dokaznom, nenasilnom putu. |
| Pregledaj Uninu ruku | `AWR +1`; `sceneFiveChildHandInspected` | Razdvaja ogrebotinu i mrlje od osipa. | Preduslov za dokaz masti i smirivanje stražara. |
| Dokaži da je mrlja mast | `EMP +1`, `AWR +1`; `sceneFiveOintmentProved` | Stražar gubi glavno opravdanje za ubistvo. | Omogućava najbolje mirno razrešenje. |
| Pitaj za red i šta se delilo | ukupno `AWR +4`; `sceneFiveGuardDoubtCreated` | Povezuje simptome sa crkvenom podelom. | Mara kasnije potvrđuje blagoslovljenu vodu kao vektor. |
| Pokaži Eleanorin konac | `EMP +1`; `sceneFiveThreadShown` | Una i stražar potvrđuju Eleanorin zavet. | Povećava težinu pokazivanja konca Mari. |
| Izvuci nož | `RUT +1`, `CNV +1`; `sceneFiveKnifeDrawn` | Eskalira sukob. | Otvara pretnju, napad i rizično bekstvo. |
| Spusti svoj nož | `EMP +1`; `sceneFiveKnifeLowered` | Razgovor ostaje živ. | Čuva nenasilni put. |
| Zapreti stražaru | `RUT +2`; `sceneFiveGuardThreatened` | Stražar se povlači pola koraka. | Otvara pokušaj bekstva sa Unom. |
| Napadni potpuno pripremljen | `EMP +1`, `CNV +2`, `HP -15`; `sceneFiveGuardDisarmed` | Stražar je živ i razoružan. | Igrač zatim bira milost, ubistvo ili uzimanje oružja. |
| Poštedi stražara | `EMP +2`, `CNV +1`; Una ostaje živa | Stražar beži. | Una može poći sa MP-jem; HOOK: stražar može kasnije svedočiti o milosti. |
| Ubij razoružanog stražara | `RUT +3`, `EMP -2`; `sceneFiveGuardKilled` | Una vidi egzekuciju. | HOOK: Unino poverenje je trajno niže i nasilje se pamti. |
| Daj Uni napitak | `EMP +2`, `AWR +2`, `CNV +1`; troši napitak | Una se privremeno stabilizuje. | U vodenici ipak treba pravi tretman; potvrđuje da napitak nije običan otrov. |
| Smiri stražara uz dokaz masti | `EMP +2`, `AWR +1`, `INF +2`; `sceneFivePeacefulResolution` | Una ostaje živa bez borbe. | Stražar daje pravac; Una može ostati pod nadzorom. |
| Pokušaj smirivanja bez dokaza | `EMP -1`, `CNV -1`; Una mrtva; `sceneFiveFailedToCalm` | Stražar ubija Unu i okreće se na MP-a. | Otvara duel, manipulaciju ili mito. |
| Pomogni stražaru da ubije Unu | `EMP -3`, `RUT +3`; `sceneFiveHelpedGuard`; Una mrtva | MP učestvuje u ubistvu. | Otključava low-EMP band put; Mara i kasniji likovi mogu reagovati. |
| Uzmi Unu i beži | `EMP +2`, `CNV +2`, `HP -10`; `sceneFiveTookChildAndRan` | Uspeva samo sa `HP >= 55`. | Una može putovati do vodenice. |
| Povedi Unu | `EMP +2`, `CNV +1`; `sceneFiveChildTravelsWithPlayer` | Una postaje saputnica. | U Sceni 6 pokreće obavezni quest Gorka voda. |
| Ostavi Unu samu | `EMP -2`, `CNV +1`; `sceneFiveChildLeftBehind` | Una odlazi sama ka potoku. | Mara pita gde je; HOOK: njena sudbina mora se vratiti u kasnijoj lokaciji. |

## 4.3 Mara, vodenica, pećina i medved

| **Izbor** | **Stat / flag** | **Neposredna posledica** | **Kasnija posledica** |
|---|---|---|---|
| Umiri Unu | `EMP +1`, `INF +1`; `sceneSixReassuredUna` | Poverenje raste. | HOOK: Una kasnije lakše govori o Eleanor i crkvi. |
| Pokaži Mari tri čvora | `AWR +1`, `INF +1`; `sceneSixShowedThread` | Mara potvrđuje telo, krv i ime. | Učvršćuje da je MP-jevo ime namerno oduzeto. |
| Pitaj šta Mara zna o MP-u | `AWR +1`; fragment sećanja ako je `CNV >= 5` | Otkriva da je Eleanor ranije spasila MP-a. | Otvara pitanje zašto se Eleanor vratila po njega. |
| Pitaj za bolest | `AWR +2`; `sceneSixAskedSickness` | Potvrđuje vezu sa blagoslovljenom vodom i fragmentom „...REN“. | Glavni trag vodi ka mreži obeleženih pošiljki. |
| Reci da je Una izabrala drugi put | `EMP -1`; `sceneSixAddressedMissingUna` | Mara odbija eufemizam. | HOOK: krivica se vraća kada se pojave napuštena deca. |
| Ubij pacova nožem | `CNV +1`, `HP -4`; `sceneSixMillRatKilled` | Manja povreda. | Računa se kao gubitak HP-a za savršenu fizičku rutu. |
| Ubij pacova golim rukama | `CNV +1`, `HP -18`; `sceneSixMillRatKilled` | Teška povreda. | Zatvara savršenu borbenu rutu protiv medveda. |
| Pripremi Gorku vodu | `EMP +2`, `CNV +1`; `sceneSixRemedyPrepared`; Una ostaje kod Mare | Groznica se privremeno obara. | Una preživljava dovoljno dugo za višednevno lečenje; Mara postaje saveznik. |
| Polako se udalji od prvog medveda | `AWR +2`; `sceneSixBearResolved` | Najbezbednije razrešenje. | Čuva HP i opremu. |
| Oteraj prvog medveda nožem | `CNV +2`, `HP -10`; `bear_wounded_player` | Otvara put uz ranu. | Zatvara uspešno ubistvo drugog medveda. |
| Otvori pećinski sanduk tiho | `AWR +2`; mač, oklop, čudan novčić | Dobija se kompletan cache loot. | Omogućava otkup Mile i bolje band/medved opcije. |
| Otvori pećinski sanduk silom | `CNV +1`, `AWR -1`; isti loot | Buka i grublji ton. | HOOK: trag da MP ponavlja stare nasilne navike. |
| Ubij drugog medveda | `CNV +3`, `AWR +1`, `HP -6`; `bear_killed`; oklop oštećen | Ekstremni fizički uspeh. | HOOK: koža/ožiljak/reputacija; ne sme biti obična herojska nagrada. |
| Neuspešno napadni medveda | `CNV -1`, `AWR +1`, `HP -30`; gubi čudan novčić; `bear_wounded_player` | Teško ranjavanje ili game over. | Oslabljen ulazak u krčmu i gubitak dela otkupne cene. |
| Iskoristi oklop kao mamac | `AWR +1`; gubi oklop; `second_bear_resolved` | Bezbedan izlaz. | Nema oklopa za band izazov, puni otkup ili pripremljenu borbu u Sceni 8. |

## 4.4 Krčma, banda, Jana i Mila

| **Izbor** | **Stat / flag** | **Neposredna posledica** | **Kasnija posledica** |
|---|---|---|---|
| Odbrani krčmaricu | `EMP +1`, `INF +1`; `tavernkeeper_helped` | Dobija se pristup njenom upozorenju i mogućoj knjižici. | Najbolji završetak može stvoriti mrežu saveznika. |
| Ostani neutralan | `AWR +1`; `sceneSevenStayedNeutral` | Ne stičeš ni poverenje ni otvoreno neprijateljstvo. | Krčmarica ne daje ključ/pomoć besplatno. |
| Pridruži se ponižavanju | `RUT +2`, `INF +1`; `tavernkeeper_humiliated` | Banda te lakše prihvata. | Otvara low-EMP band put; krčmarica ostaje neprijateljski informator. |
| Prihvati potragu bez cenkanja | `EMP +1`; `jana_child_quest_active` | Počinje istraga. | Omogućava najbolji Jana/Mila završetak. |
| Pitaj za nagradu | `AWR +1`; `jana_child_quest_active` | Quest počinje pragmatično. | Nagrada ostaje dostupna, ali poverenje je niže. |
| Odbij potragu | `EMP -1`; `sceneSevenRefusedChildQuest` | Jana ostaje bez pomoći. | Scena se može odmah završiti putem ka Dolini; HOOK: Milina sudbina ostaje otvorena. |
| Pitaj bandu direktno za Milu | `band_asked_about_mila`; `band_ambush_active` | Odmah pokreće zasedu. | Preživljavanje zavisi od statova, dokaza i predmeta iz ranijih scena. |
| Pusti bandu da te pretraži | gubi sitan novac; `band_robbed_player`; moguće `knife_recognized_by_band` | Ako nema noža, zaseda se završava; ako ga ima, nastaje drugi krizni čvor. | Milišino pismo/prsten postaju dokaz ili MP umire. |
| Pokaži tamni ključ | `AWR +2`; `quiet_voice_interest`; zaseda rešena | Mali Radojica uzmiče pred znakom. | HOOK: mreža Tihog glasa saznaje da se ključ ponovo pojavio. |
| Pretraži dvorište i tragove | `AWR +1` po čvoru; relevantni clue flagovi | Dva od tri traga otključavaju štalu. | Tragovi povezuju Kelea, kola, Milu i ugljaru. |
| Otvori ugljaru paklcem | `AWR +2`; `coal_shed_unlocked`; `mila_found` | Najtiši ulaz. | Paklc se troši; stealth rescue ostaje prirodan izbor. |
| Otvori ugljaru ključem | `AWR +1`; `coal_shed_unlocked`; `mila_found` | Tih ulaz uz krčmaričinu pomoć. | Učvršćuje savez sa krčmaricom. |
| Razvali ugljaru | `CNV +1`; `coal_shed_unlocked`; `mila_found` | Bučan ulaz. | Banda dolazi spremnija; stealth je narativno teži. |
| Umiri Milu | `EMP +1`; `mila_reassured` | Mila govori kao svedok, ne kao zatvorenik. | Čuva poverenje ako je kasnije vratiš Jani. |
| Zapreti Mili | `RUT +1`, `CNV +1`; `mila_threatened` | Mila govori iz straha. | HOOK: njeno kasnije svedočenje uključuje i MP-ovu pretnju. |
| Pitaj šta je videla | `AWR +2`; `mila_questioned`; banda dolazi | Potvrđuje obeležene boce i čiste čizme. | Glavni dokaz da trgovina nije lokalni incident. |
| Frontalno napadni bandu | Nema stat nagrade; game over | MP umire. | Nema uspešne frontalne rescue grane. |
| Spasi Milu stealth putem | `EMP +2`, `AWR +2`; `mila_rescued`; `band_survives` | Mila izlazi živa. | Banda ostaje pretnja; sledi obavezna odluka gde vodiš Milu. |
| Spasi Milu prevarom | `EMP +1`, `CNV +2`; `mila_rescued_by_deception` | Jana i Mila moraju pobeći u skrovište. | Reward i odnosi razrešavaju se van krčme. |
| Otkupi Milu | `EMP +1`, `CNV +1`, `INF -1`; gubi sav vredan loot; `mila_ransomed_from_band` | Mila živa, banda aktivna. | MP ulazi u Dolinu bez opreme i novca; banda može tražiti novu cenu. |
| Prodaj Milu bandi | `EMP -5`, `RUT +5`; `mila_sold_to_band`; laž Jani | Quest se završava mračnim ishodom. | HOOK: Jana, svedoci i reputacija moraju reagovati. |
| Prihvati bandin posao | `RUT +3`, `INF +1`; `band_quest_committed`; paklc i drumski žeton | MP prelazi na stranu bande. | Otvara band network u Dolini; humanitarna grana se zatvara. |
| Postani dvostruki agent | `AWR +1`, `CNV +1`; `band_double_agent` | Banda vodi MP-a do Mile. | Može izdati bandu iznutra i spasiti Milu. |
| Opljačkaj sve | `RUT +4`, `EMP -3`; dete napušteno; dobija paklc i knjižicu | MP izdaje sve strane. | HOOK: više frakcija ga traži u Dolini. |
| Odvedi Milu Jani | `EMP +1`; `mila_returned_to_jana` | Tek tada se otvaraju reward izbori. | Određuje Janin odnos i završetak scene. |
| Prodaj već spasenu Milu | `EMP -6`, `RUT +5`, `INF -2`; `mila_sold_after_rescue`; laž Jani | Izdaja već stečenog poverenja. | HOOK: teža reputaciona posledica od neposredne prodaje. |
| Ukloni Milu kao svedoka | `EMP -8`, `RUT +7`, `INF -3`; `mila_killed_by_player`; laž Jani | Najmračniji lični ishod. | HOOK: krivica, sumnja i reputacija najmanje dve naredne lokacije. |
| Vrati Milu i odbij novac | `EMP +2`, `INF +1`; `sceneSevenRefusedReward` | Najbolji osnovni reward ishod. | Uz odbranjenu krčmaricu i visok EMP otvara bolji saveznički epilog. |
| Vrati Milu i uzmi novac | `sceneSevenTookReward` | Dobija se obećana nagrada. | Neutralno-pragmatičan odnos sa Janom; banda ostaje pretnja. |
| Traži intimnu naplatu | `RUT +3`, `EMP -2`; `jana_tattoo_seen`; `jana_flashback_unlocked` | Odnos sa Janom je trajno oštećen. | HOOK: lore se pamti, ali Jana nije saveznik; ovaj put ne sme biti tretiran kao nagrada. |
| Prihvati kasniju uzajamnu bliskost | `AWR +3`, `EMP +1`; `jana_tattoo_seen`; `jana_flashback_unlocked`; `jana_consensual_intimacy` | Dostupno samo posle odbijene nagrade, visokog EMP-a i odbrane krčmarice. | Jana može postati informator; scena ne sme biti predstavljena kao nagrada za spasavanje deteta. |
| Otiđi ka Dolini | `mpTravelDestinationChosen`; tehnički `ravnicaRouteKnown` | Zatvara krčmu i otvara spoljašnji rečni put ka Dolini. | Sledeće poglavlje mora učitati sačuvane saveznike, neprijatelje, opremu i moralne dugove. |


## 4.5 Nešo, Dunja, Toma i rečni banditi

| **Izbor** | **Stat / flag / predmet** | **Neposredna posledica** | **Kasnija posledica** |
|---|---|---|---|
| Opljačkaj Nešu | `RUT +3`, `EMP -3`; `shonelica_robbed` | Dobija se mali loot; quest se zatvara. | HOOK: Dunja ostaje banditima, Nešo postaje mogući neprijateljski svedok. |
| Pomozi za novac | `CNV +1`; `scene_eight_help_for_money` | Quest aktivan uz obećanu nagradu. | Nešo poštuje dogovor, ali odnos ostaje pragmatičan. |
| Pomozi bez nagrade | `EMP +2`, `INF +1`; `shonelica_trust` | Nešo ide sa MP-jem i može odvući pažnju pesmom. | Otvara saveznički kontakt u Dolini. |
| Pretraži kola | `AWR +2`; `river_mud_clue`; `sweet_smoke_clue` | Napad se povezuje sa rekom i Sanovnikom. | Dva traga mogu otključati stari gaz i bez potpunog Tominog priznanja. |
| Otkrij da Dunja nosi modru so | `AWR +1`; `blue_salt_known` | Novac prestaje da bude verovatan motiv otmice. | Omogućava pregovor sa Tomom i banditima. |
| Pregledaj baštu i šupu | `AWR +2` po čvoru; `toma_drug_trade_known` | Otkriva smolu, vagu, paketiće i mapu. | Toma je dokazano deo lokalnog lanca, ali ne i organizator otmice. |
| Nateraj Tomu da razume posledicu | `EMP +1`; `toma_remorse_started`; `toma_location_revealed` | Toma dobrovoljno daje lokaciju i alat. | Može pokušati da prekine trgovinu ili svedoči kasnije. |
| Zapreti Tomi | `RUT +2`, `CNV +1`; `toma_hostile`; `toma_location_revealed` | Lokacija se brzo dobija. | Toma može upozoriti druge kupce ili tražiti osvetu. |
| Prepoznaj Vidana | `AWR +3`; `sivi_gaz_memory_started` | Vraća se fragment skela/sanduci/uže. | Potvrđuje da je MP sabotirao deo pošiljke pre crkve. |
| Pitaj Vidana odakle se poznajete | `AWR +2`; `sivi_gaz_sabotage_known`; `vidan_knows_player_alive` | Vidan opisuje Sivi gaz i čiste čizme. | Mreža može saznati da je MP živ; otvara trag o Orvenu. |
| Pripremljeno napadni logor | `CNV +3`, `EMP +1`, `HP -10…-18`; `river_bandits_defeated`; `dunja_rescued` | Banditi su poraženi; Dunja je živa. | Odluka o Vidanu određuje da li postoji živi izvor i svedok. |
| Stealth rescue uz Nešovu pesmu | `AWR +2`; `dunja_rescued_stealth`; `band_survives` | Dunja izlazi bez frontalne borbe. | Vidan ostaje aktivan i zna da je MP živ. |
| Pregovaraj preko modre soli | `CNV/AWR`; `dunja_rescued_by_bargain`; `toma_drug_route_preserved` | Dunja je puštena jer je korisna proizvodnji. | Lokalni lanac droge ostaje netaknut; moralni dug se prenosi. |
| Prihvati Vidanov novac | `EMP -6`, `RUT +5`, `INF -2`; `shonelica_betrayed` | Dunja ostaje zarobljena. | Nešo i Dunja nisu saveznici; Vidan može širiti priču o izdaji. |
| Poštedi Vidana | `EMP +1`, `AWR +2`; `vidan_spared`; `orven_name_known` | Vidan daje novi trag i beži. | Mreža saznaje za MP-a, ali Vidan ostaje potencijalni izvor. |
| Ubij Vidana | `RUT +2`, `CNV +1`; `vidan_killed` | Uklanja neposrednog svedoka. | Gubi se budući izvor; flešbek poredi staru i novu verziju MP-a. |
| Vrati modru so Dunji | `EMP +2`; `dunja_kept_blue_salt` | Toma ne dobija sastojak. | Proizvodnja slabi; Nešo i Dunja lakše postaju saveznici. |
| Predaj modru so Tomi | `RUT +2`, `EMP -2`; `river_trade_token`; `toma_drug_route_preserved` | Dobija se novac/žeton. | Sanovnik nastavlja da ide rečnim putem; Dunja gubi poverenje. |
| Uništi so i zasad | `CNV +2`, `AWR +1`; `toma_operation_destroyed` | Lokalna proizvodnja prestaje. | Toma i zavisnici mogu reagovati; ne garantuje kraj šire trgovine. |
| Odbij nagradu / prihvati kontakt | `EMP +1`, `INF +1…+2`; `shonelica_ally`; `dunja_ally` | Dobija se drvena pločica sa tamburom. | Otključava kontakt na pijaci pod tri zvona u Dolini. |

# 5.0 Interna vremenska linija Eleanor–Mara–crkva–protagonista

Ovo je **interna narativna istina za autore**. Igrač ne dobija celu hronologiju u prvom poglavlju. Otkrivanje mora biti fragmentarno i uslovljeno izborima, ali buduće scene ne smeju protivrečiti ovoj verziji bez namerne revizije kanona.

## 5.1 Skrivena istina pre buđenja

| **Vreme** | **Šta se zaista dogodilo** | **Šta igrač sme da sazna u Poglavlju 1** |
|---|---|---|
| Više godina ranije | MP je bio obučeni operativac mreže koja koristi porodicu znakova presečenog kruga. Otuda mirno obija brave, prepoznaje skrivene cache-eve i telo mu pamti zakletve koje um ne može da prizove. | Samo refleksi: obijanje brave, borbeni instinkt, reakcija na znak i Tihi glas. Ne otkrivati rang, puno ime mreže ni prvobitnu misiju. |
| Oko deset dana pre buđenja | U selo stiže pošiljka tečnosti predstavljene kao blagoslovljena voda. Crkvena podela na trgu postaje glavni vektor bolesti. Obeležene boce prolaze preko drumske mreže Malog Radojice, ali on nije izvor — samo lokalni posrednik. | Pismo, Eleanorin zapis, stražarov opis reda, Marina poruka i Milino svedočenje zajedno dokazuju obrazac. |
| Šest do sedam dana pre buđenja | MP dolazi da proveri pošiljku i ukloni dokaz da je mreža umešana. Kod Sivog gaza naređuje lokalnom skelarcu Vidanu da prenese obeležene sanduke, zatim menja stranu: preseca uže, pušta deo pošiljke niz reku i spaljuje knjigu tovara. Otkriva da su ljudi namerno izloženi i odbija završno naređenje. Od tog trenutka njegovi bivši saradnici tretiraju ga kao izgubljeni alat i svedoka. | Mara kaže da se ne plaši onoga što je MP sada, nego onoga čega bi mogao da se seti. Tamni ključ i znak izazivaju telesni strah. Scena 8 može vratiti fragment Sivog gaza i Vidanovu potvrdu, ali ne otkriva MP-jevo pravo ime ni punu hijerarhiju mreže. |
| Pet dana pre buđenja | MP je teško ranjen dok beži od ljudi sa crkvenim oznakama. Eleanor ga nalazi kod suvog potoka i dovlači do Marine vodenice. Mara ga krije; Eleanor traži da preživi jer zna gde je podela počela. | Mara: Eleanor ga je dovela polumrtvog, molila za njega i rekla da zna gde je bolest počela. |
| Naredne tri noći | Ljudi sa crkvenim oznakama pretražuju potok. U groznici MP ponavlja delove upozorenja, fragment imena „...REN“ i zabranu odgovaranja Tihom glasu. Mara vezuje konac sa tri čvora kao Eleanorin zavet za telo, krv i ime. | Konac, „...REN“ i fragmenti sećanja. Puno ime ostaje zatvoreno. |
| Dve noći pre buđenja | MP napušta skrovište da odvuče potragu od Mare i da se vrati po dokaz u crkvi. Biva uhvaćen pre nego što uspe da izađe sa zapisima. Eleanor saznaje da je ponovo u crkvi i vraća se po njega. Ovo je smisao Marine rečenice: „Onda se vratila. Po tebe.“ | Novi uslovni dijalog sa Marom treba da razjasni da je MP bio u vodenici, otišao i završio ponovo u crkvi. |
| Noć pre buđenja | Agenti zaključavaju MP-a, Milišu i neimenovanog crkvenog ključara u donju sobu. Miliša je zaraženi drumski kurir i dokaz veze sa bandom. Ključar je pokušao da izađe, ali njegovi ključevi nisu ključevi podrumske brave. | Milišin nož, pismo, prsten i reakcija bande; neodgovarajući svežanj ključeva kod vrata. |
| Iste noći | Eleanor ulazi u donju sobu radnim ključem i donosi zavoje, mast i dokaze. Pre nego što može da izvede MP-a, spoljni agent ponovo zatvara vrata. Eleanor shvata da je soba namenjena da ukloni bolesne i svedoke odjednom. Piše poslednju poruku na platnu. | Običan gvozdeni ključ, tkanina, njena torbica i tragovi barikade. |
| Pred zoru | Miliša umire od bolesti. Ključar umire pokušavajući da izađe. Eleanor umire od ciljane doze/otrova kojem je bila izložena pri ulasku; zato njeno telo nema iste znake kao druga dva. MP pokušava da zaustavi njeno krvarenje — krv ispod njegovih noktiju pretežno je njena, ne krv njegove žrtve. | U Poglavlju 1 dati samo kratak senzorni fragment koji slabi, ali ne uklanja sumnju. Potpunu potvrdu ostaviti za kasnije. |
| Neposredno pre Prologa | Eleanorin tretman, ranija izloženost stabilizatoru i reakcija na Tihi glas ostavljaju MP-a živog, ali sa blokiranim autobiografskim pamćenjem. On nije imun i nije vaskrsao; njegovo telo je privremeno stabilizovano, dok je ime namerno zaključano. | Napitak stabilizuje telo, ali ne leči; Mara kaže da je već bio proglašen mrtvim; tri čvora uvode ukradeno ime. |

## 5.2 Pravila otkrivanja vremenske linije

- Scena 1 postavlja sumnju, ali ne daje odgovor.
- Scene 2–4 razdvajaju tri smrti i uvode Eleanor kao osobu koja je pokušavala da ostavi trag.
- Scena 5 dokazuje da je „red“ bio red ljudi za crkvenu podelu, ne naziv tajne organizacije.
- Scena 6 potvrđuje da je Eleanor ranije spasila MP-a i da se kasnije vratila u crkvu po njega.
- Scena 7 potvrđuje da obeležene boce i drumski posrednici pripadaju širem lancu.
- Scena 8 potvrđuje da je MP pre crkve aktivno sabotirao najmanje jednu pošiljku kod Sivog gaza i uvodi Vidanovo sećanje i ime/alias Orven, ali ne daje pun identitet nalogodavca.
- Poglavlje 1 ne otkriva ko ili šta je Tihi glas, puno ime iza „...REN“, pravo ime MP-a ni vrh mreže.
- Najbolji AWR put mora dati jasniji uzročno-posledični niz, ne samo više poetskih fragmenata.

## 5.3 Predloženi izbori i in-game tekstovi za prikaz hronologije

Sledeća četiri čvora su **kanonski dizajn za kasniju ARB implementaciju**. Ne menjaju osnovni tok, već zatvaraju rupe u vremenskoj liniji.

### A. Scena 4 — krv ispod noktiju

**Predloženi uslov:** Eleanorino lice i ruke pregledani; MP je ranije pogledao sebe.

**Predloženi izbor:** `Pogledaj krv ispod svojih noktiju ponovo`

**Predloženi key:** `sceneFourReinspectBloodMemoryOutput`

> Prinosiš prste svetlu.
>
> Krv u pregibima noktiju nije potpuno suva. Kada klekneš pored Eleanor, miris ti vrati nešto što nije slika: topao zglob koji klizi iz tvoje šake, grubi konac pod palcem i tvoj glas koji govori nekome da ostane budan.
>
> Ne vidiš lice čoveka čiju krv nosiš.
>
> Ali prvi put pomisliš da možda nisi grebao da bi nekoga ubio.

**Efekat:** `AWR +2`; novi flag `eleanor_rescue_memory_started`.

### B. Scena 6 — kako se MP vratio u crkvu

**Predloženi uslov:** Mara je pokazala da poznaje MP-a; prikazan je konac; `AWR >= 6`.

**Predloženi izbor:** `Ako me je sakrila ovde, kako sam završio ponovo dole?`

**Predloženi key:** `sceneSixAskSecondReturnOutput`

> Mara dugo gleda vrata vodenice.
>
> „Nisi ostao“, kaže.
>
> „Ljudi sa oznakama bili su sve bliže. Rekao si da ćeš ih odvući od potoka i vratiti se po nešto što si ostavio u crkvi.“
>
> „Po šta?“
>
> „Po dokaz. Ili po svoje ime. U groznici si te dve stvari izgovarao kao da su isto.“
>
> Stegne vilicu.
>
> „Eleanor je krenula za tobom pre nego što sam uspela da je zaustavim.“

**Efekat:** `AWR +2`; novi flag `returned_to_church_known`.

### C. Scena 7 — razlika i veza između znakova

**Predloženi uslov:** MP ima tamni ključ i tkaninu/novčić sa presečenim krugom; pregledao je obeležene boce.

**Predloženi izbor:** `Uporedi oznake`

**Predloženi key:** `sceneSevenCompareMarksOutput`

> Položiš tamni ključ pored blede oznake na sanduku.
>
> Nisu isti znak.
>
> Na ključu tri prekinute linije čuvaju prazan prostor. Na sanduku linija seče krug na dva dela.
>
> Ali rez je pod istim uglom. Isti potez ruke. Ista namera da nešto ostane otvoreno tamo gde bi oblik trebalo da bude zatvoren.
>
> Ne gledaš jedan znak koji putuje svetom.
>
> Gledaš porodicu znakova.

**Efekat:** `AWR +2`; novi flag `mark_family_recognized`; ne potvrđuje da su Tihi glas i drumska mreža ista organizacija, samo da su povezani.

### D. Završetak Scene 7 — obavezni glavni reveal poglavlja

**Predloženi uslov:** Mila je ispitana; MP je video najmanje dva crkvena/drumska dokaza.

**Predloženi izbor:** automatski završni output pre izbora puta ka Dolini.

**Predloženi key:** `sceneSevenChapterOneCoreRevealOutput`

> Voda iz reda. Eleanorin zapis. Marina upozorenja. Boce iz ugljare.
>
> Do sada su to bili prizori koje je strah držao odvojene.
>
> Više nisu.
>
> Bolest nije samo prošla kroz selo. Neko joj je napravio put. Crkva je dala ljudima razlog da otvore usta, drumski ljudi su pomerali boce, a ljudi sa čistim čizmama pazili su da trag izgleda kao milost.
>
> Ne znaš ko je izdao naređenje.
>
> Znaš samo da vodi ka Dolini — i da si taj put nekada već poznavao.

**Efekat:** novi flag `chapter_one_core_reveal`; garantuje da Poglavlje 1 ima zaključak, a ne samo geografsku tranziciju.


### E. Scena 8 — Sivi gaz i presečeno uže

**Predloženi uslov:** Vidan je primećen; `AWR >= 7` ili je prikazan tamni ključ.

**Predloženi izbor:** `Odakle se poznajemo?`

**Predloženi key:** `sceneEightAskVidanMemoryOutput`

> „Sivi gaz“, kaže Vidan. „Sedam noći pre nego što su te našli u crkvi.“
>
> Kiša se vrati pre slike. Uže u tvojoj šaci. Sanduci sa crkvenim voskom. Čovek u čistim čizmama iza tebe govori da sve mora preko.
>
> Tvoja ruka seče uže.
>
> Tri sanduka padaju u nabujalu reku.
>
> Neko viče tvoje ime, ali voda ga odnese pre nego što sećanje uspe da ga vrati.

**Efekat:** `AWR +3`; `sivi_gaz_sabotage_known`; potvrđuje da MP nije samo istraživao lanac, već ga je pre buđenja aktivno sabotirao.

# 6.0 Rečnik kanonskih imena, mesta, simbola i terminologije

## 6.1 Likovi

| **Kanonski naziv** | **Uloga** | **Pravila upotrebe** |
|---|---|---|
| Muški protagonista / MP | Igrački lik sa blokiranim imenom i prošlošću. | U narativnim beleškama koristiti `MP`; u in-game tekstu drugo lice jednine. Ne davati mu ime u Poglavlju 1. |
| Eleanor | Vidarica koja je dvaput pokušala da spasi MP-a i istraživala crkvenu podelu. | Uvek `Eleanor`; `Elanor` je samo zastarelo tehničko pravopisno nasleđe u pojedinim poljima koda. |
| Mara | Udovica stare vodenice, čuvarka skrivenih puteva i Eleanorin saveznik. | Ne zvati je vešticom osim ako to izgovara nepouzdan lik. Ona je praktična čuvarka i poznavalac lokalnih zaveta. |
| Una | Devojčica od oko deset godina iz Scene 5. | Nije samo simbol nevinosti: posmatra, bira kome veruje i nosi informacije o Eleanor. |
| Seoski stražar | Neimenovani stražar koji preti Uni. | Ostaje bez ličnog imena u Poglavlju 1. Nije agent glavne mreže, već uplašeni lokalni čovek. |
| Jana | Milina majka, žena u crvenom šalu. | Ne svoditi je na nagradu ili seksualni sadržaj. Njeni izbori, nepoverenje i znanje postoje nezavisno od MP-a. |
| Mila | Janina sedmogodišnja ćerka i svedok obeleženih boca. | Govori kao dete koje je pažljivo posmatralo, ne kao odrasli izvor ekspozicije. |
| Mali Radojica | Vođa drumske bande u krčmi. | Ovo je kanonsko ime iz trenutnog ARB-a. `Bert` je zastareli draft alias i ne treba ga koristiti u novim tekstovima. |
| Kele | Pričljivi član bande, kockar i vlasnik alternativnog paklca. | Povezan sa pepelom duvana, pretresom i prepoznavanjem Milišinog noža. |
| Radan | Fizički najkrupniji član bande i čuvar izlaza. | Govori malo; prisustvo i položaj u prostoru nose pretnju. |
| Miliša | Mrtvi drumski kurir, leš kod zida u Sceni 2. | `Miloš` i `Miloš/Miliša` su zastareli draft oblici. Nož, pismo i polovina prstena identifikuju ga. |
| Neimenovani ključar | Leš kod vrata u Sceni 3. | Nije Miliša. Njegov svežanj ne otključava podrumska vrata; nosio je žicu, vosak i stabilizator. Puno ime nije potrebno u Poglavlju 1. |
| Krčmarica | Neimenovana vlasnica/upraviteljka krčme. | Nije pasivna žrtva; vodi knjižicu, poznaje dvorište i može postati informator. Ime se uvodi tek kada priča zahteva lični odnos. |
| Nešo / Šonelica | Putujući prodavac i pevač; Dunjin brat. | Kanonsko ime je `Nešo`, ali on insistira na nadimku `Šonelica`. Humor i šarm prikrivaju paniku; ne pisati ga kao nesposobnog komičnog NPC-a — njegova pesma postaje stvaran alat u stealth grani. |
| Dunja | Nešova sestra, putujuća trgovkinja bojama, koncem i kožarskim materijalom. | Nije pasivna „devojka u kavezu“: laže bandite da postoji još soli, skriva drugu kesicu u porubu i iglom radi na sopstvenom bekstvu. |
| Toma | Starac u nakrivljenoj šupi sa skrivenom mini-baštom. | Proizvodi Sanovnik za rečne bandite. Nije naručio otmicu i za nju nije znao, ali je banditima rekao da putujući farbari nose modru so; njegova posredna krivica mora ostati jasna. |
| Vidan | Vođa rečnih bandita i nekadašnji lokalni skelar/posrednik mreže. | Poznaje MP-a sa Sivog gaza. Nije vrh organizacije; zna transport, ljude sa čistim čizmama i ime/alias Orven, ali ne zna ko puni boce niti puno ime MP-a. |

## 6.2 Mesta i pravci

| **Kanonski naziv** | **Opis** | **Napomena** |
|---|---|---|
| Selo | Neimenovano naselje pogođeno bolešću. | Ne davati ime retroaktivno bez šire mape sveta. |
| Crkva | Lokalno središte podele blagoslovljene vode i paravan za deo mreže. | Institucija kao celina nije automatski zla; odgovornost pripada konkretnim ljudima i lancu distribucije. |
| Donja soba / podrum crkve | Zaključana prostorija u kojoj počinje igra. | Nije obična mrtvačnica: korišćena je kao karantin, skrovište dokaza i mesto za uklanjanje svedoka. |
| Trg | Mesto javne podele i formiranja reda. | `Red` ovde znači kolona ljudi. |
| Suvi potok | Skriveni pravac iz sela do vodenice. | Povezuje pismo, Unino znanje i Maru. |
| Stara vodenica | Marino sklonište i nekadašnja tačka tajnog prolaza. | Prva lokacija gde MP sreće nekoga ko ga poznaje odranije. |
| Šumska staza | Put iza vodenice ka uspravnom kamenu i pećini. | Medved je prirodna prepreka, ne čudovište Tihog glasa. |
| Pećina / cache presečenog kruga | Skriveno skladište opreme. | Potvrđuje da je MP ranije znao mrežu skrivenih tačaka. |
| Krčma kraj puta | Socijalni čvor između vodenice i Doline. | Objedinjuje drumske posrednike, Janu, Milu i krčmaričinu evidenciju. |
| Štala | Završni dokaz da je Mila živa pomerena ka zadnjem delu krčme. | Otključava se tek posle dva od tri uvodna traga. |
| Ugljara | Bandino skladište, mesto obeleženih boca i Milinog zatočenja. | Kanonsko mesto završnog konflikta Scene 7. |
| Janino skrovište | Podrum ispod izgorele bačvarske šupe. | Koristi se posle rescue-a prevarom, kada krčma više nije bezbedna. |
| Tomin zaselak / šupa i mini-bašta | Nagnuta šupa iza vrba sa javnim redovima lekovitog bilja i skrivenim redovima biljke za Sanovnik. | Bašta je dokaz lokalne proizvodnje droge; nije izvor bolesti ni Tihog glasa. |
| Stari skelski logor | Rečni logor pod dve rascepljene vrbe, sa kavezom i ostacima skele. | Završna lokacija Scene 8; prostorni raspored mora biti osmotren pre uspešne borbe. |
| Sivi gaz | Ranija rečna tačka na kojoj je MP presekao skelu i uništio deo obeležene pošiljke. | Pojavljuje se kao fragment sećanja; nije isto mesto kao stari skelski logor iz sadašnjosti. |
| Dolina | Sledeći veliki region i jedini kanonski pravac nakon krčme i rečnog puta. | Scena 8 se odvija na njenom spoljašnjem rečnom prilazu; `Ravnica` u starim beleškama i `ravnicaRouteKnown` u kodu su legacy nazivi. |

## 6.3 Simboli i predmeti

| **Naziv** | **Kanonsko značenje u Poglavlju 1** | **Šta još nije otkriveno** |
|---|---|---|
| Presečeni krug | Oznaka na tkanini, pećinskom cache-u, novčiću, bocama i Janinoj tetovaži; pripada široj drumsko-crkvenoj mreži. | Puno ime mreže, hijerarhija i da li svi nosioci znaju pravi smisao znaka. |
| Tri prekinute linije oko praznine | Znak na tamnom ključu, neposredno vezan za Tihi glas i telesnu zakletvu MP-a. | Da li je to viši rang, stariji znak ili posebna frakcija. Ne nazivati ga identičnim presečenom krugu. |
| Konac sa tri čvora | Eleanorin zavet: telo, krv, ime. | Da li je zavet samo ljudska tradicija ili ima stvarnu zaštitnu moć. |
| Tamni ključ | Neobično lak ključ koji reaguje sa MP-ovim telom i zastrašuje upućene. | Brava koju zaista otvara i ko ga je dao MP-u/Eleanor. |
| Tamni napitak | Stabilizator tela i percepcije; nije potpuno izlečenje. | Sastav, proizvođač i zašto ga MP-ovo telo prepoznaje. |
| Eleanorina mast | Biljna mast čije mrlje liče na simptome bolesti. | Nema natprirodno dejstvo; služi kao medicinski dokaz i tretman rane. |
| Obeležene boce | Fizički dokaz organizovane distribucije kontaminirane tečnosti. | Konačni naručilac i odredište pošiljki. |
| Polovina prstena sa „M“ | Milišin lični predmet i identifikacioni dokaz. | Identitet osobe koja nosi drugu polovinu. |
| Novčić bez kraljevog lica | Token mreže pronađen u pećinskom cache-u. | Ko ga priznaje i kakvu uslugu/kaznu predstavlja. |
| Plava traka | Milin trag iz dvorišta. | Nije simbol mreže; ostaje lični, fizički trag deteta. |
| Drumski žeton | Oznaka da je nosilac privremeno pod zaštitom bande. | Važi samo u njihovoj mreži i ne treba ga mešati sa novčićem presečenog kruga. |
| Modra so | Mineralna so koju Dunja koristi za bojenje platna i zaštitu kože; Toma je traži da spase i pojača zasad. | Nije magični predmet niti lek za bolest. U Sceni 8 je ekonomska poluga koja otkriva pravi motiv otmice. |
| Sanovnik | Crna smola dobijena iz Tominog skrivenog zasada i prodavana rečnim banditima. | Lokalna droga nije isto što i kontaminirana blagoslovljena voda; veze su logističke i kriminalne, ne hemijski potvrđene. |
| Šonelicina pločica | Drvena pločica sa urezanom tamburom. | Kontaktni znak za pijacu pod tri zvona u Donjoj Dolini; nema autoritet izvan Nešove trgovačke mreže. |
| Rečni trgovački žeton | Tomin znak koji priznaju lokalni kupci Sanovnika. | Otvara mračniji trgovački put; ne sme se mešati sa drumski žetonom ni novčićem presečenog kruga. |

## 6.4 Terminologija

| **Termin** | **Kanonska definicija** |
|---|---|
| Tihi glas | Diskretan pritisak/glas koji se javlja kroz ritam, znak, ključ, zakletvu i telesno pamćenje. U Poglavlju 1 se ne definiše kao bog, demon, bolest ili halucinacija. |
| Red | Kolona ljudi koja je čekala crkvenu podelu vode, hleba i blagoslova. Nije naziv tajnog „Reda“. Ako se kasnije uvodi organizacija, mora dobiti drugo, nedvosmisleno ime. |
| Ljudi sa čistim čizmama / čisti | Operativci i posrednici koji se predstavljaju uredno i legitimno; izraz nije naziv rase, klase ni cele crkve. |
| Blagoslovljena voda | Tečnost deljena kroz crkvenu infrastrukturu i glavni poznati vektor zaraze. Ostaje otvoreno da li je sama voda izvor ili nosač dodatog agensa. |
| Bolest | Fizička epidemija sa kašljem, penom, crnim ustima/noktima i groznicom. Ne poistovećivati automatski sa Tihim glasom. |
| Paklc | Improvizovani ili profesionalni alat za obijanje brave. `Bobby pin` se koristi samo u tehničkim nazivima i starim beleškama. |
| Gorka voda | Marin privremeni biljni tretman za obaranje Unine groznice; kupuje vreme, nije konačan lek. |
| Cache / skrovište | Tajno skladište opreme mreže presečenog kruga. U player-facing srpskom tekstu prednost imaju `skrovište`, `skriveni sanduk` ili `zaliha`. |
| Dolina | Kanonski naziv sledećeg regiona. `Ravnica` je zastareli naziv u delovima dokumenta/koda. |
| Šonelica | Nešov samoproklamovani nadimak i javna persona. Koristiti ga u dijalogu kada Nešo glumi samopouzdanje; narativ može koristiti Nešo kada maska popusti. |
| Sanovnik | Fiktivna narkotična smola iz Tomine bašte. Ne opisivati proceduralno način proizvodnje; funkcija joj je socijalna, ekonomska i moralna. |
| Modra so | Fiktivno-istorijski mineralni sastojak za boje i zaštitu materijala. U priči je ograničen resurs zbog kojeg banditi ciljaju Dunju. |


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

Leš kod zida uvodi pismo, nož, polovinu prstena i prvi trag ka trgu, redu i Dolini. Ovo je moralni test odnosa prema mrtvima: čovek ili resurs.

**In-game text**

ARB telo: sceneTwoBody

Čovek kod zida je umro mlad.

Ili je bolest bila dovoljno milostiva da mu ostavi lice.

Leži na boku, jedna ruka ispod kaputa, druga preko stomaka. Kao da čuva nešto što ni smrt nije uspela da mu uzme. Na usnama mu je osušena pena. Na prstima nema prsten. Ali koža na jednom mestu kaže da ga je nekad bilo.

## Mapa izbora i uslova

| **Izbor**               | **Uslov / status**       | **Glavni output key**               | **Napomena**                                    |
|-------------------------|--------------------------|-------------------------------------|-------------------------------------------------|
| Pretraži kaput          | Jednokratni loot.        | sceneTwoSearchCoatOutput            | Dobija se zgužvano ljubavno pismo.              |
| Pročitaj pismo          | Zahteva pismo.           | sceneTwoReadLetterOutput            | +AWR; tragovi: trg, suvi potok, Dolina, red.    |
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

**Napomena o trenutnoj app logici:** Scena 7 sada koristi prošireni Jana/Mila quest iz Dodatka B kao glavnu implementaciju. Čim Jana pokrene quest, MP može direktno da pita bandu za Milu; to ne zavisi od plave trake. “Pretraži dvorište krčme” je obavezni reveal korak za fizičke tragove i objašnjava odakle dolaze plava traka, pepeo i tragovi kola. Direktno suočavanje kod ugljare ostaje korisno kao stariji/kompaktni ARB tekst, ali trenutni tok u aplikaciji ne sme da preskoči istragu: igrač prvo mora da dobije Janinu verziju događaja, zatim da pretraži dvorište (`tavern_yard_searched`), zatim da pronađe najmanje **2 od 3 uvodna traga** (`blue_ribbon_inspected`, `pipe_ash_inspected`, `cart_tracks_inspected`), tek onda može da pretraži štalu (`stable_searched`), a tek posle štale se otvara pristup ugljari. Svi ne-smrtni završeci scene završavaju se izborom puta ka Dolini preko `mpTravelChoiceValley` / `mpTravelValleyOutput`.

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
| Odvedi Milu nazad Jani             | Mila spasena.              | sceneSevenBringMilaToJanaOutput         | Fiksni korak pre reward izbora.                                            |
| Prodaj Milu nazad Bertu            | Mila spasena, pre Jane.    | sceneSevenSellMilaAfterRescueOutput     | Ultra loša karma; Jana dobija laž.                                         |
| Postaraj se da Mila nikome ne kaže | Mila spasena, pre Jane.    | sceneSevenKillMilaOutput                | Najmračniji lični pad; reputaciona šteta kasnije.                          |
| Vrati dete i odbij novac           | Mila vraćena Jani.         | sceneSevenReturnChildRefuseRewardOutput | +EMP/+INF seed.                                                            |
| Vrati dete i uzmi novac            | Mila vraćena Jani.         | sceneSevenReturnChildTakeRewardOutput   | Pragmatična nagrada.                                                       |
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


# Scena 8 - Pesma kod starog gaza

**Status:** implementirano u ARB lokalizacijama i Flutter logici. Ključevi koriste prefiks `sceneEight`, a trajne posledice čuvaju se kroz serijalizovane story/inventory flagove radi kompatibilnosti sa starim save fajlovima.

Scena 8 odvija se na spoljašnjem putu ka Dolini, pre nego što MP uđe u njen naseljeni deo. Uvodi putujućeg prodavca Nešu, koji insistira na nadimku Šonelica, njegovu sestru Dunju, dedu Tomu i rečne bandite. Površinski quest je spasavanje otete devojke. Stvarna struktura scene povezuje tri odvojena motiva: Dunjinu torbu sa modrom soli, Tominu skrivenu proizvodnju droge i Vidanovo sećanje na MP-jevu raniju sabotažu obeleženih pošiljki.

**Tema scene:** Kada neko kaže da nije želeo posledicu, to ne znači da nije pomogao da se ona dogodi.

**Glavno pravilo:** Banditski logor ne može biti pronađen čistim nagađanjem. Igrač mora ili da izvuče lokaciju od Tome, ili da poveže najmanje dva nezavisna traga. Frontalna borba uspeva samo uz dobro fizičko stanje, nož, borbenu opremu i prethodno osmatranje logora. Pametna nenasilna ruta zahteva tragove i korišćenje odnosa između Tome, bandita i modre soli.

## Ulaz u scenu

**Implementirani ARB naslov:** `sceneEightTitle`

**Implementirani ARB telo:** `sceneEightBody`

Put od krčme spušta se u Dolinu pre nego što ti Dolina pokaže ijednu kuću.

Najpre dođe voda.

Ne vidiš je odmah. Čuješ je ispod puta, iza vrba i visoke trske: spor, težak tok koji melje kamen bez žurbe. Zemlja ovde više nije suva. Blato se hvata za čizme, a vazduh miriše na rečne školjke, mokro drvo i nešto slatkasto što ne pripada vodi.

Onda čuješ pesmu.

Glas je dobar.

Ne dobar za čoveka koji peva pored puta. Dobar dovoljno da te natera da na trenutak zaboraviš koliko je put prazan.

Iza krivine stoje prevrnuta trgovačka kola. Jedan točak još se okreće, sporo i besmisleno. Kutije su otvorene, ali roba nije potpuno odnesena: igle, trake, dve razbijene bočice mirisa, drvene kašike i obojeni konac razbacani su po blatu.

Na osovini sedi mršav muškarac u zelenom kaputu koji je nekada bio skup. Na usni mu je krv. U ruci drži malu tamburu sa puknutom žicom.

Peva kao da publika kasni.

Kada te ugleda, prekine tačno na kraju stiha.

„Nešo”, kaže i nakloni se koliko mu rebra dozvoljavaju. „Ali Nešo je za majke, dugove i ljude koji hoće da me uhapse.”

Osmeh mu se pojavi prebrzo.

„Ti me zovi Šonelica.”

Pogleda put iza tebe, pa put iza sebe.

„A sada, pošto smo prijatelji, pomozi mi da vratim sestru pre nego što mi ponestane šarma i počnem da izgledam očajno.”

## Kanonski tok Scene 8

```text
ULAZ: put od krčme ka Dolini
  ├─ OPCIONO: osmotri Nešu i mesto napada
  ├─ MORALNI IZBOR:
  │   ├─ opljačkaj Nešu → brzi mračni izlaz ka Dolini
  │   ├─ odbij pomoć → brzi neutralno-hladni izlaz
  │   ├─ pomozi za novac → quest aktivan, pragmatičan odnos
  │   └─ pomozi bez nagrade → quest aktivan, Nešovo poverenje
  ├─ OBAVEZNO ZA ISTRAGU: ispitaj Nešu i/ili pretraži kola
  ├─ TRAGOVI:
  │   ├─ bledo rečno blato i semenke trske
  │   ├─ slatkasti dim / crna smola na pocepanom rukavu
  │   └─ oteta je Dunja i samo njena torba sa modrom soli
  ├─ OBAVEZNO: pronađi Tominu šupu i mini-baštu
  ├─ TOMINA ISTINA:
  │   ├─ dobrovoljno priznanje uz pritisak dokaza
  │   ├─ pretraga bašte i šupe
  │   ├─ pretnja uništenjem useva
  │   └─ dogovor oko modre soli
  ├─ OTKRIVANJE LOGORA:
  │   ├─ Toma direktno daje lokaciju
  │   └─ najmanje 2 traga + praćenje obale
  ├─ OBAVEZNO: osmotri logor ili prihvati veći rizik
  ├─ OPCIONO LORE: prepoznaj Vidana / pitaj odakle ga znaš
  ├─ RAZREŠENJE:
  │   ├─ pripremljena borba → banditi mrtvi, Dunja živa
  │   ├─ stealth uz paklc/nož + Nešovu distrakciju → Dunja živa
  │   ├─ pregovor preko Tome/modre soli → Dunja živa, trgovina ostaje
  │   ├─ otkup → Dunja živa, gubitak resursa
  │   └─ neuspešan frontalni napad → GAME OVER
  ├─ OBAVEZNO POSLE SPASAVANJA: otkrij drugu kesicu modre soli
  ├─ ODLUKA O TOMINOJ PROIZVODNJI:
  │   ├─ vrati so Dunji / prekini lanac
  │   ├─ predaj so Tomi za nagradu
  │   └─ uništi so i zasad
  └─ IZLAZ: ulazak u Dolinu sa novim saveznikom, dugom ili neprijateljem
```

## Mapa izbora i uslova

| **Izbor** | **Uslov / status** | **Implementirani output key** | **Napomena** |
|---|---|---|---|
| Osmotri čoveka i kola pre nego što priđeš | Početak scene. | `sceneEightObserveShonelicaOutput` | +AWR; vidi da pesma prikriva paniku i da pljačka nije bila obična. |
| „Šta se dogodilo?” | Početni razgovor. | `sceneEightAskWhatHappenedOutput` | Uvodi Dunju i bandite. |
| „Zašto sebe zoveš Šonelica?” | Početni razgovor. | `sceneEightAskNicknameOutput` | Karakterizacija Neše; ne menja tok. |
| Opljačkaj ga i nastavi | Početak scene; quest još nije prihvaćen. | `sceneEightRobShonelicaOutput` | +RUT, -EMP; mali loot; Dunja ostaje zarobljena. |
| „Nemam vremena.” | Početak scene. | `sceneEightRefuseQuestOutput` | -EMP; brzi izlaz; quest ostaje otvoren kao HOOK. |
| „Pomoći ću, ako platiš.” | Početak scene. | `sceneEightAcceptForPaymentOutput` | Quest aktivan; obećana nagrada. |
| „Pomoći ću. Zadrži novac.” | Početak scene. | `sceneEightAcceptWithoutPaymentOutput` | +EMP/+INF seed; otključava Nešovu punu pomoć. |
| Pitaj za napadače | Quest aktivan. | `sceneEightAskAboutKidnappersOutput` | Uvodi Vidanovo ime i fizičke tragove. |
| Pitaj šta je Dunja nosila | Quest aktivan. | `sceneEightAskAboutDunjaBagOutput` | Otkriva modru so i činjenicu da novac nije bio glavni cilj. |
| Pretraži kola i zemlju | Quest aktivan. | `sceneEightSearchCartOutput` | Otkriva rečno blato, trsku i trag slatkastog dima. |
| Prati tragove kroz vrbe | Najmanje jedan trag. | `sceneEightFollowPartialTrailOutput` | Vodi ka Tominoj šupi, ne direktno ka logoru. |
| Priđi nakrivljenoj šupi | Nakon istrage puta. | `sceneEightApproachTomaHutOutput` | Uvodi Tomu i mini-baštu. |
| Pitaj Tomu o bašti | Toma upoznat. | `sceneEightAskTomaGardenOutput` | Otkriva da mu nedostaje modra so. |
| Pregledaj biljke | Toma upoznat. | `sceneEightInspectTomaGardenOutput` | +AWR; biljke nisu obične lekovite trave. |
| Pretraži šupu | Toma ometen, zastrašen ili AWR/CNV dovoljan. | `sceneEightSearchTomaHutOutput` | Nalazi vagu, smolu, paketiće i trag starog gaza. |
| „Kome prodaješ Sanovnik?” | Dokazi o proizvodnji poznati. | `sceneEightConfrontTomaTradeOutput` | Toma priznaje vezu sa banditima. |
| Zapreti da ćeš spaliti zasad | RUT/CNV put. | `sceneEightThreatenTomaGardenOutput` | Brzo dobija lokaciju; Toma postaje neprijatelj. |
| Obećaj modru so ako Dunja preživi | Poznato da Dunja nosi so. | `sceneEightBargainWithTomaOutput` | Pragmatičan put; Toma daje lokaciju, kasnija odluka ostaje otvorena. |
| „Nisu uzeli torbu. Uzeli su ženu.” | EMP/AWR pritisak. | `sceneEightMakeTomaUnderstandOutput` | Toma shvata posledicu svojih reči i dobrovoljno daje lokaciju. |
| Pronađi stari gaz | Toma dao lokaciju ili povezana 2 traga. | `sceneEightFindRiverCampOutput` | Otkriva logor, kavez i poznato lice. |
| Osmotri logor | Pre razrešenja. | `sceneEightObserveBanditCampOutput` | Otkriva broj bandita, položaje, uže skele i put za stealth/borbu. |
| Pogledaj bandita koji ti je poznat | Logor pronađen. | `sceneEightRecognizeVidanOutput` | +AWR; telesni fragment pre dijaloga. |
| „Odakle se poznajemo?” | Vidan te vidi ili mu priđeš. | `sceneEightAskVidanMemoryOutput` | Glavni lore fragment o Sivom gazu i sabotiranim sanducima. |
| Pokaži tamni ključ Vidanu | Zahteva tamni ključ. | `sceneEightShowKeyToVidanOutput` | Vidanova sigurnost puca; otvara jak pregovor. |
| Napadni pripremljen | Logor osmotren; dovoljno HP; nož + borbena oprema. | `sceneEightPreparedFightSuccessOutput` | Uspešan, skup fizički put. |
| Napadni bez pripreme | Uslovi za borbu nisu ispunjeni. | `sceneEightRecklessFightDeathOutput` | GAME OVER. |
| Neka Šonelica odvuče pažnju pesmom | Quest bez nagrade ili visoko poverenje; logor osmotren. | `sceneEightShonelicaDistractionOutput` | Otvara stealth rescue. |
| Otvori kavez paklcem | Ima paklc; distrakcija ili noćni prilaz. | `sceneEightUnlockCageOutput` | Najtiši izlaz. |
| Preseci osovinu kaveza nožem | Ima nož; logor ometen. | `sceneEightCutCagePinOutput` | Bučnije; Dunja pomaže. |
| Pregovaraj preko modre soli | Poznata Tomina trgovina i Dunjina torba. | `sceneEightNegotiateBlueSaltOutput` | Dunja živa; banditi i Toma ostaju aktivni. |
| Otkupi Dunju | Ima dovoljno novca ili vredan loot. | `sceneEightRansomDunjaOutput` | Gubitak resursa; bez borbe. |
| Prihvati Vidanov novac i otiđi | RUT put tokom pregovora. | `sceneEightTakeBanditCutOutput` | Dunja ostaje; ekstreman pad poverenja i EMP-a. |
| Poštedi Vidana | Posle uspešne borbe; Vidan razoružan. | `sceneEightSpareVidanOutput` | Dobijaš još jedan trag; on nosi vest da si živ. |
| Ubij Vidana | Posle uspešne borbe. | `sceneEightKillVidanOutput` | +RUT/CNV; prekida neposredno svedočenje, ali gubi budući izvor. |
| Pitaj Dunju za modru so | Posle rescue-a. | `sceneEightDunjaBlueSaltRevealOutput` | Otkriva skrivenu drugu kesicu i pravi motiv otmice. |
| Vrati modru so Dunji | Posle rescue-a. | `sceneEightReturnBlueSaltOutput` | +EMP; Tomina proizvodnja slabi. |
| Predaj modru so Tomi | Posle rescue-a; Toma živ. | `sceneEightGiveBlueSaltToTomaOutput` | +RUT/loot; proizvodnja se nastavlja. |
| Uništi so i Tominu baštu | Posle rescue-a; zna se istina. | `sceneEightDestroyTomaOperationOutput` | +CNV; prekida lokalni lanac, stvara neprijatelja i cenu. |
| Uzmi obećanu nagradu | Quest prihvaćen za novac; Dunja vraćena. | `sceneEightTakeShonelicaRewardOutput` | Pragmatičan završetak. |
| Odbij nagradu na kraju | Nagrada ranije tražena, ali Dunja vraćena. | `sceneEightRefuseLateRewardOutput` | +EMP; Nešo pamti promenu. |
| Prihvati Nešovu pesmu i kontakt | Pomoć bez nagrade ili visoko poverenje. | `sceneEightShonelicaAllyOutput` | +INF; Nešo i Dunja postaju kontakti u Dolini. |
| Nastavi u Dolinu | Svaki ne-smrtni završetak. | `sceneEightLeaveForValleyOutput` | Zatvara scenu i učitava posledice. |

## Tekstovi izbora i ishoda

**Implementaciona napomena:** pojedinačne oznake „Predloženi ARB” u blokovima ispod zadržane su kao trag prvobitnog story-design zapisa; svi navedeni `sceneEight` ključevi sada su implementirani u tri ARB lokalizacije i povezani sa Flutter granama.

### Prvi susret sa Nešom / Šonelicom

**Izbor: Osmotri čoveka i kola pre nego što priđeš**

Predloženi ARB: `sceneEightChoiceObserveShonelica` → `sceneEightObserveShonelicaOutput`

Ne prilaziš odmah.

Čovek na osovini peva glasno, ali stopalom ne prati ritam. Stopalo mu udara jednom, pa dva puta brzo. Ne muzika. Nestrpljenje.

Pogled mu svakih nekoliko stihova odlazi ka vrbama niz put. Desna šaka drži tamburu. Leva je zatvorena oko komadića žute tkanine.

Na kolima ima novca. Ne mnogo, ali dovoljno da obični razbojnici ne ostave dve kese bakra pod prevrnutom kutijom.

Uzeli su nekoga.

I jednu malu torbu.

Ostalo su samo razbacali da napad izgleda jednostavnije nego što jeste.

**Efekti:** `AWR +1`; `scene_eight_attack_not_simple = true`.

**Izbor: „Šta se dogodilo?”**

Predloženi ARB: `sceneEightChoiceAskWhatHappened` → `sceneEightAskWhatHappenedOutput`

„Četvorica”, kaže Nešo.

Osmeh ostane, ali mu glas prvi put ne glumi.

„Izašli su iz vrba. Jedan je držao konja, dvojica mene, četvrti Dunju. Moju sestru.”

Pogleda komad žute tkanine u šaci.

„Ona je od svih ljudi na svetu izabrala da bude hrabra baš kada mi je trebalo da bude kukavica. Gurnula me je pod kola. Udarili su me, vezali nju i odveli je prema vodi.”

„Zašto nju?”

„Da znam, već bih lagao uverljivije.”

Zastane.

„Nisu uzeli srebro.”

**Izbor: „Zašto sebe zoveš Šonelica?”**

Predloženi ARB: `sceneEightChoiceAskNickname` → `sceneEightAskNicknameOutput`

„Zato što Nešo zvuči kao čovek koji ti duguje dve pare i izvinjenje.”

Pređe palcem preko puknute žice tambure.

„Šonelica zvuči kao čovek kome ćeš oprostiti obe stvari.”

Pogleda te od čizama do lica.

„A ti izgledaš kao čovek kome bi dobro došlo ime koje je sam izabrao.”

Rečenica te pogodi na mestu koje nije rana.

On to primeti.

Dovoljno je pametan da ne pita.

### Prvi moralni izbor

**Izbor: Opljačkaj ga i nastavi**

Predloženi ARB: `sceneEightChoiceRobShonelica` → `sceneEightRobShonelicaOutput`

Nešo shvati šta radiš tek kada mu skineš kesu sa pojasa.

„Ozbiljno?”

Ne zvuči uvređeno.

Zvuči zadivljeno time koliko je svet dosledan.

Uzimaš bakar, tanku srebrnu kopču i malu bočicu mirisa koja nije pukla. Kada posegneš za tamburom, on je privuče grudima.

„Ovo ne vredi ništa.”

„Onda je nećeš žaliti.”

Dugo te gleda.

Zatim pusti instrument.

Dok odlaziš, ne peva.

Iza tebe ostanu čovek bez sestre i pesma bez glasa.

**Efekti:** `RUT +3`; `EMP -3`; dobija se mali loot; `shonelica_robbed = true`; `dunja_unresolved = true`; neposredan izlaz ka Dolini.

**Izbor: „Nemam vremena.”**

Predloženi ARB: `sceneEightChoiceRefuseQuest` → `sceneEightRefuseQuestOutput`

„Nemam vremena.”

Nešo klimne kao da si mu rekao koliko je sati.

„Naravno.”

Spusti pogled na put.

„Niko nema vremena dok ne nestane neko njihov.”

Ponovo zategne puknutu žicu preko drveta, iako zna da neće držati.

Kada kreneš dalje, pesma se vrati iza tebe.

Sada je lošija.

Ne zato što mu je glas slabiji.

Nego zato što zna da ga niko ne sluša.

**Efekti:** `EMP -1`; `scene_eight_quest_refused = true`; HOOK: Dunja i rečna banda ostaju aktivni.

**Izbor: „Pomoći ću, ako platiš.”**

Predloženi ARB: `sceneEightChoiceAcceptForPayment` → `sceneEightAcceptForPaymentOutput`

„Pomoći ću, ako platiš.”

Nešo ne pokušava da se uvredi.

To ti se skoro dopadne.

„Imam šest srebrnjaka koje sam čuvao za lošu zimu, dve kopče koje mogu da prodam kao srebro ljudima koji ne grizu metal i dug jednog gostioničara u Donjoj Dolini.”

Pruži ti ruku.

„Vrati Dunju živu i možeš da biraš kojim delom moje budućnosti ćeš se naplatiti.”

Rukuje se čvrsto, iako mu šaka drhti.

**Efekti:** `scene_eight_sister_quest_active = true`; `scene_eight_help_for_money = true`; `CNV +1`.

**Izbor: „Pomoći ću. Zadrži novac.”**

Predloženi ARB: `sceneEightChoiceAcceptWithoutPayment` → `sceneEightAcceptWithoutPaymentOutput`

„Pomoći ću. Zadrži novac.”

Nešo te gleda nekoliko trenutaka bez osmeha.

To je prvi put da mu vidiš celo lice.

„Nemoj to da radiš”, kaže.

„Šta?”

„Da čoveku poput mene daš razlog da ti veruje. Posle postanemo naporni.”

Ustane sa osovine. Bol mu preseče bok, ali ostane na nogama.

„Dobro. Onda ne plaćam srebrnom.”

Uzme tamburu.

„Plaćam time što idem s tobom.”

**Efekti:** `EMP +2`; `INF +1`; `scene_eight_sister_quest_active = true`; `scene_eight_help_without_reward = true`; `shonelica_trust = true`.

### Nešovi tragovi

**Izbor: Pitaj za napadače**

Predloženi ARB: `sceneEightChoiceAskKidnappers` → `sceneEightAskAboutKidnappersOutput`

„Jedan je bio krupan. Jedan je kašljao. Jedan je mirisao kao spaljen med.”

„A četvrti?”

Nešo zažmuri.

„Četvrti nije morao da viče. Ostali su ga slušali.”

Prstima dotakne sopstvenu levu obrvu.

„Ožiljak ovde. Sede vlasi samo na jednoj strani glave. Zvali su ga Vidan.”

Ime ne otvori sećanje.

Ali nešto u stomaku odgovori pre uma.

Ne strah.

Prepoznavanje bez slike.

**Efekti:** `AWR +1`; `vidan_name_known = true`; `sweet_smoke_clue = true`.

**Izbor: Pitaj šta je Dunja nosila**

Predloženi ARB: `sceneEightChoiceAskDunjaBag` → `sceneEightAskAboutDunjaBagOutput`

„Njena mala torba”, kaže Nešo. „Žuta koža, dva kaiša. Uzeli su samo nju.”

„Šta je bilo unutra?”

„Konac. Igle. Dve boje. Komad ogledala. Modra so.”

„Modra so?”

„Dunja je koristi za plavo platno i protiv buđi na koži. Ružna stvar. Jede metal ako je ostaviš mokru.”

Pogleda razbacane kutije.

„Srebro je ostalo. Mirisi su ostali. Uzeli su nju i nešto što većina ljudi ne bi znala da proda.”

Sada napad ima oblik.

Još nema razlog.

**Efekti:** `AWR +1`; `blue_salt_known = true`; `targeted_kidnapping_suspected = true`.

**Izbor: Pretraži kola i zemlju**

Predloženi ARB: `sceneEightChoiceSearchCart` → `sceneEightSearchCartOutput`

Klekneš pored zadnjeg točka.

U blatu ima mnogo stopa, ali samo četiri para dolaze iz pravca vrba. Na petama dvojice ostala je bleda naslaga, gotovo bela. Drobljene rečne školjke pomešane sa glinom.

Takvo blato ne nastaje na ovom putu.

Na polomljenoj dasci visi seme trske sa dugim crnim repom. Još je mokro.

Ispod kola nalaziš pocepan komad rukava. Tkanina smrdi na slatkast dim. Na njoj je crna, masna mrlja koja omekša pod toplotom prsta.

Nešo je ponjuši i odmah okrene glavu.

„To nije duvan.”

„Znaš miris?”

„Znam kako ljudi izgledaju kada ga previše udahnu.”

**Efekti:** `AWR +2`; `river_mud_clue = true`; `sweet_smoke_clue = true`; `scene_eight_cart_searched = true`.

**Izbor: Prati tragove kroz vrbe**

Predloženi ARB: `sceneEightChoiceFollowTrail` → `sceneEightFollowPartialTrailOutput`

Tragovi ne idu pravo ka vodi.

To bi bilo previše lako.

Provlače se između vrba, prelaze preko kamenitog pojasa i nestaju tamo gde je neko prosuo šaku pepela po vlažnoj zemlji. Neko zna kako se briše put.

Ali ne zna kako se briše navika.

Na granama ostaju tanki tragovi crne smole. Ne dovoljno da vode dalje. Dovoljno da potvrde da čovek sa slatkastim dimom često prolazi ovuda.

Iza poslednje vrbe ugledaš dimnjak koji jedva viri iz zemlje.

Šupa je nakrivljena pod starim kruškama. Iza nje, skrivena pletenom ogradom, raste mali komad leta usred vlažne jeseni.

Bašta.

Previše zelena.

Previše pažljivo sakrivena.

### Deda Toma i mini-bašta

**Izbor: Priđi nakrivljenoj šupi**

Predloženi ARB: `sceneEightChoiceApproachTomaHut` → `sceneEightApproachTomaHutOutput`

Starac te dočeka pre vrata.

Nizak je, širokih šaka i leđa savijenih od rada koji više ne priznaje da je završen. Brada mu je žuta oko usta. U jednoj ruci drži motiku. U drugoj malu glinenu lulu.

Dim iz lule miriše isto kao pocepani rukav kod kola.

„Izgubili ste put”, kaže.

Nešo pogleda uredne redove iza ograde.

„A vi ste pronašli leto.”

Starac ga ne pogleda.

Gleda tebe.

„Put je gore.”

„Tragovi su ovde.”

Motika mu se pomeri za širinu prsta.

Ne kao alat.

Kao upozorenje.

**Izbor: Pitaj Tomu o bašti**

Predloženi ARB: `sceneEightChoiceAskTomaGarden` → `sceneEightAskTomaGardenOutput`

„Šta gajiš?”

„Lek.”

„Za šta?”

„Za ljude koji plate pre nego što pitaju.”

Starac spusti lulu i pogleda krajnji red biljaka. Listovi su sivi pri korenu, a po zemlji se širi bela trulež.

„Ove godine zemlja je kisela. Koren se zatvara. Treba mi modra so da zaustavim gljivu.”

Nešo prestane da se osmehuje.

„Dunja je nosila modru so.”

Toma ga prvi put stvarno pogleda.

Trenutak traje predugo.

„Mnogo ljudi je nosi.”

„Ne na ovom putu.”

Starčeva ruka stegne motiku.

Ne zato što zna ko je Dunja.

Nego zato što zna ko bi tražio ono što je nosila.

**Efekti:** `toma_met = true`; `blue_salt_toma_link = true`; otključava direktan pritisak na Tomu.

**Izbor: Pregledaj biljke**

Predloženi ARB: `sceneEightChoiceInspectGarden` → `sceneEightInspectTomaGardenOutput`

Klekneš uz prvi red.

Biljke nisu iste. Spolja rastu obične trave: nana, pelin, stolisnik. Dovoljno da pogled sa puta dobije odgovor koji očekuje.

Iza njih, pod niskim platnom, rastu zdepaste stabljike sa voštanim listovima. Svaka je zasečena tanko pri dnu. Iz rana se skuplja tamna smola.

Ne bere ih kao lek.

Muze ih.

Na zemlji vidiš male krugove od pepela, tačno tamo gde se smola suši u pljosnate kolače.

Jedan je umotan u isti tip masne tkanine koji si našao kod kola.

**Efekti:** `AWR +2`; `toma_garden_inspected = true`; `toma_drug_trade_suspected = true`.

**Izbor: Pretraži šupu**

Predloženi ARB: `sceneEightChoiceSearchTomaHut` → `sceneEightSearchTomaHutOutput`

Toma ti ne daje dozvolu.

Samo napravi grešku i pogleda prema pogrešnoj dasci kada Nešo povisi glas kod ograde.

Podigneš dasku.

Ispod nje nema hrane.

Mala vaga. Tegovi od olova. Voštani paketići. Tri srebrnjaka zalepljena crnom smolom. Komad kože sa urezanom slikom dve rascepljene vrbe i kosom linijom koja vodi do vode.

Na poleđini je spisak bez imena:

četiri kolača — stari gaz

dve kesice — čovek sa ožiljkom

modra so — dvostruka mera

Toma stane na vrata.

Izgleda starije nego pre jednog daha.

„Ne znaš šta gledaš.”

„Znam dovoljno.”

**Efekti:** `AWR +2`; `toma_hut_searched = true`; `toma_drug_trade_known = true`; `old_ford_map_found = true`.

**Izbor: „Kome prodaješ Sanovnik?”**

Predloženi ARB: `sceneEightChoiceConfrontTomaTrade` → `sceneEightConfrontTomaTradeOutput`

„Kome prodaješ Sanovnik?”

Ime droge pogodi ga jače nego optužba.

„Nisam je ja tako nazvao.”

„Ali je ti praviš.”

Toma pogleda baštu.

„Pravim smolu. Ljudi biraju šta će sa njom.”

„A banditi biraju koga će oteti?”

„Nisam nikoga oteo.”

Nešo krene ka njemu, ali podigneš ruku.

Toma nastavi, brže:

„Dolaze sa reke. Plaćaju. Ponekad pitaju šta mi treba. Rekao sam da putujući farbari nose modru so. Rekao sam da bih za punu kesu dao dvostruku meru.”

Tišina promeni oblik bašte.

„Nisam rekao da uzmu ženu.”

Nešo mu priđe toliko blizu da starac mora da podigne bradu.

„Samo si im opisao koju torbu da traže.”

Toma nema odgovor koji ga oslobađa.

**Efekti:** `toma_confessed = true`; `toma_indirect_guilt_known = true`; otključava lokaciju logora kroz empatiju, pretnju ili dogovor.

**Izbor: Zapreti da ćeš spaliti zasad**

Predloženi ARB: `sceneEightChoiceThreatenTomaGarden` → `sceneEightThreatenTomaGardenOutput`

Uzmeš lampu sa klina pored vrata.

Ne pališ je.

Samo je držiš iznad suvog platna koje pokriva zadnje redove.

Toma pobledi.

„Jedna varnica”, kažeš. „Sve što si sakrio postaje dim koji vidi pola Doline.”

„I dete sa njima.”

„Zato govori brzo.”

Motika mu ispadne iz ruke.

„Stari skelski logor. Severna obala. Dve vrbe rascepljene gromom. Još stoji stub od užeta.”

Pogleda lampu.

„Vidan vodi ljude.”

„To ime znam.”

„Onda znaš da ne voli da mu se uzme roba.”

„Dunja nije roba.”

Toma spusti pogled.

„Njemu jeste.”

**Efekti:** `RUT +2`; `CNV +1`; `toma_location_revealed = true`; `toma_hostile = true`.

**Izbor: Obećaj modru so ako Dunja preživi**

Predloženi ARB: `sceneEightChoiceBargainToma` → `sceneEightBargainWithTomaOutput`

„Dunja možda ima ono što ti treba.”

Nešo te pogleda oštro.

Nastaviš pre nego što progovori.

„Ako je vratimo živu, razgovaraćeš sa njom. Ako ne, nećeš dobiti ni zrno.”

Toma računa.

To vidiš po očima. Ne da li je čovek vredan spasavanja. Koliko mu vredi zasad.

Na kraju prstom pokaže mapu pod daskom.

„Stari gaz. Severna obala. Ne prilazite glavnom stazom. Imaju zvonce vezano za trsku.”

Nešo ti priđe kada izađete iz šupe.

„Nisi obećao da ćeš mu dati so.”

„Obećao sam razgovor.”

Osmeh mu se vrati, tanak i umoran.

„Možda ipak zaslužuješ nadimak.”

**Efekti:** `AWR +1`; `CNV +1`; `toma_location_revealed = true`; `blue_salt_bargain_open = true`.

**Izbor: „Nisu uzeli torbu. Uzeli su ženu.”**

Predloženi ARB: `sceneEightChoiceMakeTomaUnderstand` → `sceneEightMakeTomaUnderstandOutput`

„Nisu uzeli torbu”, kažeš. „Uzeli su ženu.”

Toma odmahne glavom.

„Nisam znao.”

„Sada znaš.”

„To ne menja ono što je već—”

„Menja ono što uradiš sledeće.”

Rečenica ostane između vas.

Starac pogleda svoje ruke. Zemlja mu je ušla u pukotine kože toliko duboko da više ne može da se opere.

„Stari gaz”, kaže najzad. „Dve rascepljene vrbe. Severna obala. Vidan tamo drži ljude i robu dok ne dođu kola.”

Pruži ti mali nož za kalemljenje.

„Brava na njihovom kavezu ima mekanu osovinu. Video sam je kada su doveli jednog dužnika.”

Nešo ne zahvaljuje.

Toma to nije zaslužio.

Ali uzima nož.

**Efekti:** zahteva `EMP >= medium` ili dovoljno dokaza; `EMP +1`; `toma_location_revealed = true`; dobija se `grafting_knife` ako MP nema nož; `toma_remorse_started = true`.

### Put do logora

**Izbor: Pronađi stari gaz**

Predloženi ARB: `sceneEightChoiceFindCamp` → `sceneEightFindRiverCampOutput`

Severna obala ne izgleda kao mesto koje čovek bira.

Izgleda kao mesto na koje ga put natera.

Reka se širi između dva niska nasipa. Na sredini vire ostaci kamenog prelaza, crni od vode. Dve vrbe stoje jedna uz drugu, obe rascepljene gromom tako da izdaleka liče na otvorene šake.

Iza njih je stari skelski logor.

Četiri čoveka.

Dve kolibe od trske.

Jedan ugašen čamac.

Kavez napravljen od delova trgovačkih kola.

Dunja sedi unutra sa rukama vezanim ispred sebe. Žuti šal joj je pocepan, ali glavu drži uspravno. Jedan bandit joj je uzeo torbu i prosipa sadržaj po stolu.

Pored vatre stoji čovek sa ožiljkom preko leve obrve.

Vidan.

Kada se okrene bočno, nešto u tebi se pomeri pre nego što mu vidiš lice.

Tvoje telo ga se seća.

### Osmatranje i fragment sećanja

**Izbor: Osmotri logor**

Predloženi ARB: `sceneEightChoiceObserveCamp` → `sceneEightObserveBanditCampOutput`

Ležiš u trski dovoljno dugo da nelagodnost postane informacija.

Vidan ostaje kraj vatre. Jedan čovek čuva kavez, ali više gleda u Dunju nego u šumu. Treći je kod čamca. Četvrti spava pod kožom razapetom između dva stuba.

Staro uže skele još prolazi preko reke. Trulo je na krajevima, ali sredina drži. Ako se preseče osigurač na stubu, teški drveni čekrk pašće kroz logor i razdvojiti vatru od kaveza.

Na vratima kaveza je mala brava.

Osovina ispod šarke zaista je mekša od ostalog metala.

Dunja nije bespomoćna. Levim palcem već je izvukla tanku iglu iz poruba suknje i radi na konopcu. Sporo, jer je čuvar gleda.

Ne čeka spas.

Pravi vreme.

**Efekti:** `AWR +2`; `bandit_camp_found = true`; `dunja_found = true`; `bandit_camp_observed = true`; otključava pripremljenu borbu, stealth i bolji pregovor.

**Izbor: Pogledaj bandita koji ti je poznat**

Predloženi ARB: `sceneEightChoiceRecognizeVidan` → `sceneEightRecognizeVidanOutput`

Vidan tri puta palcem dodirne dršku noža pre nego što nešto kaže čoveku kod čamca.

Jednom.

Dvaput brzo.

Treći put sporije.

Svet se preklopi.

Kiša.

Uže mokro u tvojoj šaci.

Sanduci na skeli, svaki zapečaćen crkvenim voskom. Vidan mlađi, bez sedih vlasi, pita:

„Sve preko?”

Tvoj glas odgovara iz mesta kojem još nemaš pristup:

„Ne poslednji.”

Čovek u čistim čizmama iza tebe kaže da je naređenje drugačije.

Tvoja ruka seče uže.

Skela se okreće. Tri sanduka padaju u nabujalu reku. Jedan se razbije o kamen. Voda odnese boce koje svetlucaju kao zubi.

Neko viče tvoje ime.

Sećanje ga proguta pre nego što ga čuješ.

Vraćaš se u trsku sa nožem već u ruci.

**Efekti:** `AWR +3`; `vidan_recognized = true`; `sivi_gaz_memory_started = true`; potvrđuje da je MP ranije sabotirao deo lanca.

### Suočavanje sa Vidanom

**Izbor: „Odakle se poznajemo?”**

Predloženi ARB: `sceneEightChoiceAskVidanMemory` → `sceneEightAskVidanMemoryOutput`

Izlaziš iz trske dovoljno da te vide.

Nešo tiho opsuje iza drveta.

Vidan podigne ruku i ostali stanu.

Gleda te duže nego što čovek gleda stranca.

„Odakle se poznajemo?” pitaš.

Na njegovom licu prvo se pojavi neverica.

Onda nešto nalik radosti, ali bez topline.

„Znači stvarno su ti uzeli glavu, a ostavili lice.”

„Odakle?”

„Sivi gaz. Sedam noći pre nego što su te našli u crkvi.”

Reka iza njega nastavi da teče.

„Držao sam skelu za tvoje ljude. Čiste čizme, crkveni vosak, sanduci koje niko nije smeo da otvara. Ti si nosio znak sa tri prazne crte i govorio kao čovek koji ne mora da objašnjava.”

Pogled mu padne na tvoj pojas.

„Onda si presekao uže. Spalio knjigu tovara. Pustio pola njihovog blagoslova niz vodu.”

„Zašto?”

Vidan se nasmeje.

„To sam i ja pitao dok su me tukli da im kažem gde si otišao.”

Nagne glavu.

„Mislio sam da si mrtav.”

„Mnogo ljudi to misli.”

„Mnogo ljudi će platiti da sazna da greše.”

**Efekti:** `AWR +2`; `sivi_gaz_sabotage_known = true`; `vidan_knows_player_alive = true`; otključava lore-pregovor i odluku da li Vidan sme da ode.

**Izbor: Pokaži tamni ključ Vidanu**

Predloženi ARB: `sceneEightChoiceShowKeyVidan` → `sceneEightShowKeyToVidanOutput`

Vadiš tamni ključ.

Vidanov osmeh nestane pre nego što ostali razumeju šta gledaju.

„Skloni ga.”

Iste reči kao Bert.

Drugi čovek se nasmeje.

Vidan ga udari laktom bez skretanja pogleda sa znaka.

„Rekao sam da ga skloni.”

„Znaš šta otvara?” pitaš.

„Ne.”

„Onda čega se plašiš?”

Vilica mu se zategne.

„Ljudi koji nose taj znak ne otvaraju vrata. Oni odlučuju ko ostaje iza njih.”

Dunja iz kaveza posmatra njega, ne ključ.

Primetila je da vođa prvi put nije siguran.

**Efekti:** `AWR +2`; `quiet_voice_interest_in_player += 1`; snažno snižava prag za pregovor, ali povećava HOOK da mreža sazna za MP-a.

### Razrešenje A - pripremljena borba

**Uslovi za uspeh:**

- `bandit_camp_observed == true`;
- MP ima nož (`has_knife` ili Tomin nož za kalemljenje);
- MP ima najmanje jedan ozbiljan komad borbene opreme: zarđali kratki mač ili kožno-gvozdeni oklop;
- HP nije u kritičnom stanju; preporučeni prag `HP >= 60`;
- MP nije upravo izgubio svu opremu kroz otkup u Sceni 7;
- Nešo može dodatno smanjiti cenu borbe ako je `shonelica_trust == true`.

**Izbor: Napadni pripremljen**

Predloženi ARB: `sceneEightChoicePreparedFight` → `sceneEightPreparedFightSuccessOutput`

Ne napadaš četvoricu.

Napadaš raspored.

Nožem presečeš osigurač na starom čekrku.

Drvo padne kroz logor kao oboreno stablo. Čovek kod čamca nestane iza užeta i psovke. Vatra se raspe. Čuvar kaveza okrene glavu ka buci.

Dunja mu zabode iglu u šaku.

Ne dovoljno duboko da ga zaustavi.

Dovoljno da ti stigneš.

Prvi udarac primi oklop, ako ga još nosiš. Drugi ne primi ništa. Bol ti prođe kroz rame, ali nož već nalazi prostor ispod čovekove vilice.

Nešo iza vrbe povuče puknutu žicu tambure.

Zvuk je grozan.

Sva trojica pogledaju ka njemu.

„Rekao sam da je glas dobar”, vikne. „Nisam rekao da je instrument.”

Mačem presečeš put između Vidana i kaveza.

On se bori kao čovek koji je preživeo dovoljno tuđih poslova da više ne veruje pravilima. Nema lepih pokreta. Samo kratki rezovi, blato i pokušaj da te natera bliže vodi.

Telo pamti njegov ritam.

Tri dodira drške pre lažnog napada.

Kada treći put dotakne nož, ne gledaš sečivo.

Gledaš rame.

Korakneš unutra pre nego što zamah počne.

Vidan padne na koleno. Nož mu ode u blato.

Iza tebe, poslednji bandit pokušava da povuče Dunju kao štit.

Ona mu zubima otkine kožu sa palca i baci se na zemlju.

Nešo ga udari tamburom u slepoočnicu.

Instrument konačno pukne.

Tišina posle borbe nije čista.

Dvoje bandita se više ne pomera. Treći krvari kraj čamca i neće stići daleko. Vidan kleči pred tobom, razoružan.

Dunja sama otvara vrata kaveza iznutra.

„Kasnite”, kaže Neši.

Onda ga zagrli toliko jako da oboje prestanu da glume.

**Efekti:** `CNV +3`; `EMP +1`; `HP -10` do `HP -18` zavisno od opreme; `river_bandits_defeated = true`; `dunja_rescued = true`; otključava odluku o Vidanu.

**Izbor: Napadni bez pripreme**

Predloženi ARB: `sceneEightChoiceRecklessFight` → `sceneEightRecklessFightDeathOutput`

Kreneš pre nego što razumeš gde stoje.

To je cela greška.

Čovek kod čamca vidi te prvi. Čuvar povuče Dunju prema vratima kaveza. Vidan ne vadi nož dok ti već ne moraš da biraš između dva sečiva.

Telo može da pamti borbu.

Ne može da izmisli krv koju je već izgubilo, oklop koji više nemaš ni ugao koji nisi pogledao.

Prvi udarac te uspori.

Drugi odluči.

Padaš u plitku vodu kraj obale. Reka ti ulazi u usta hladna i ravnodušna.

Iznad sebe čuješ Nešu kako viče Dunjino ime.

Vidan kaže:

„Rekao sam da je trebalo da ostane mrtav.”

Voda odnese ostatak.

**Efekti:** GAME OVER.

### Razrešenje B - Šonelicina distrakcija i stealth

**Izbor: Neka Šonelica odvuče pažnju pesmom**

Predloženi ARB: `sceneEightChoiceShonelicaDistract` → `sceneEightShonelicaDistractionOutput`

„Treba mi da pevaš”, kažeš.

Nešo pogleda puknutu tamburu.

„To je prvi razuman zahtev koji si danas imao.”

„Glasno.”

„To je jedini način koji znam.”

Obiđe logor uzvodno i izađe na stazu kao čovek koji ne zna da se plaši. Pesma krene pre nego što ga vide.

Vesela je.

Bezobrazno vesela za mesto sa kavezom.

„Dobro veče, gospodo!”, dovikne. „Tražim četiri razbojnika, jednu sestru i publiku sa veoma niskim kriterijumima.”

Dvojica krenu ka njemu. Vidan ostane kod vatre, ali okrene telo. Čuvar kaveza se nasmeje.

Dunja ne.

Ona pogleda u trsku gde se kriješ.

Ne zna da si tu.

Ali zna da Nešo nikada ne peva drugi stih pre refrena osim kada laže.

Spusti ruke ka šarki kaveza.

Spremna je.

**Efekti:** zahteva `shonelica_trust == true` ili visok `INF/CNV`; `bandit_camp_distracted = true`; otključava kavez.

**Izbor: Otvori kavez paklcem**

Predloženi ARB: `sceneEightChoiceUnlockCage` → `sceneEightUnlockCageOutput`

Paklc uđe u bravu dok Nešo u daljini peva o udovici koja je nadmudrila poreznika, sveštenika i sopstvenog muža.

Dunja gleda tvoje ruke.

„Koliko ti treba?” šapne.

„Manje ako ne pričaš.”

„Nešo kaže isto kada namešta kosu.”

Brava klikne.

Ona uhvati vrata pre nego što zaškripe.

Ne čeka da joj kažeš da izađe. Provlači se kroz trsku, nisko i brzo, i usput uzima svoju žutu torbu sa stola.

Vidan se okrene baš kada poslednji rub njenog šala nestane iza vrbe.

Pogledi vam se sretnu.

On te prepozna.

Ti mu staviš prst na usne.

Ne kao molbu.

Kao staru naredbu.

Jedan dah ne pozove ostale.

To je dovoljno.

**Efekti:** `AWR +2`; `dunja_rescued_stealth = true`; `dunja_rescued = true`; `band_survives = true`; `vidan_knows_player_alive = true`.

**Izbor: Preseci osovinu kaveza nožem**

Predloženi ARB: `sceneEightChoiceCutCagePin` → `sceneEightCutCagePinOutput`

Nož zađe ispod mekane osovine.

Metal ne želi da popusti tiho.

Dunja provuče iglu sa druge strane i pritisne tačno gde treba.

„Na tri”, šapne.

„Jedan.”

Oboje povučete.

Osovina pukne pre drugog broja.

Vrata padnu pola prsta, dovoljno da gornja šarka ostane na mestu. Dunja se izvuče kroz otvor koji izgleda premalen dok ne odluči da nije.

Kod staze Nešo promaši ton toliko strašno da čovek kraj njega prasne u smeh.

Zvuk pokrije metal kada osovina padne u blato.

**Efekti:** zahteva nož i distrakciju; `dunja_rescued = true`; veća šansa da banda kasnije otkrije bekstvo nego kod paklca.

### Razrešenje C - pregovor

**Izbor: Pregovaraj preko modre soli**

Predloženi ARB: `sceneEightChoiceNegotiateBlueSalt` → `sceneEightNegotiateBlueSaltOutput`

„Toma neće dobiti ono što mu treba ako Dunja ne izađe živa.”

Vidan se nasmeje.

„So je već kod nas.”

„So jeste. Znanje nije.”

Dunja te pogleda kroz rešetke. Razume laž pre nego što Vidan stigne da je proveri.

„Modra so ubija koren ako je staviš pogrešno”, kaže. „Vaš starac će spaliti ceo zasad pre nego što dobije jednu meru smole.”

Toma ti to nije rekao.

Možda je istina.

Možda Dunja samo bolje laže od brata.

Vidan pogleda žutu kesu na stolu, zatim svoje ljude. Potreban im je Sanovnik. Potrebna im je Toma. Potrebna im je žena koju su pretvorili u alat.

„Ide s vama do bašte”, kaže. „Pokaže starcu. Onda odlazi.”

„Bez konopca.”

„Bez gluposti.”

„To zavisi od vas.”

Vidan preseče Dunjine veze.

Ne zato što si ga ubedio da je čovek.

Nego zato što si dokazao da mu je živ čovek trenutno korisniji od mrtvog.

**Efekti:** zahteva `toma_drug_trade_known`, `blue_salt_known`, `CNV/AWR >= medium`; `dunja_rescued_by_bargain = true`; `dunja_rescued = true`; `toma_drug_route_preserved = true`; banditi ostaju aktivni.

**Izbor: Otkupi Dunju**

Predloženi ARB: `sceneEightChoiceRansomDunja` → `sceneEightRansomDunjaOutput`

Stavljaš vrednost na zemlju između vas.

Novac. Čudan novčić, ako ga još imaš. Mač, ako si spreman da u Dolinu uđeš lakši. Oklop, ako ga medved ili banda već nisu uzeli.

Vidan ne pita zašto ti tuđa sestra vredi toliko.

Ljudi poput njega ne ispituju dobit dok mogu da je dodirnu.

Prebroji sve dva puta.

Zatim otključa kavez.

„Ako progovori o nama—”

„Onda ćeš znati da si je prodao pogrešnom čoveku.”

Vidan podigne pogled.

Na trenutak vidi staro sećanje u tvom licu, iako ga ti još nemaš celog.

Pusti Dunju.

**Efekti:** `EMP +1`; `CNV +1`; gubitak većeg dela novca ili vrednog loot-a; `dunja_ransomed = true`; banda i Toma ostaju aktivni.

**Izbor: Prihvati Vidanov novac i otiđi**

Predloženi ARB: `sceneEightChoiceTakeBanditCut` → `sceneEightTakeBanditCutOutput`

Vidan primeti trenutak u kome procenjuješ cenu.

Takvi ljudi žive od tih trenutaka.

Baci ti kesu.

Teška je dovoljno da promeni odluku čoveku koji je već došao ovako daleko.

„Nešo će misliti da nisi uspeo”, kaže. „Toma dobija so. Mi dobijamo meru. Ti dobijaš razlog da ne pamtiš ovu obalu.”

Dunja te gleda kroz rešetke.

Ne moli.

To olakšava ono što radiš i čini ga gorim.

Uzimaš kesu.

Kada se okreneš, čuješ Nešovu pesmu negde iza vrba. Još uvek veruje da odvlači pažnju za tebe.

Ne zna da je pažnju trebalo odvući od čoveka u tebi.

**Efekti:** `EMP -6`; `RUT +5`; `INF -2`; `dunja_abandoned_to_bandits = true`; `shonelica_betrayed = true`; dobija se novac; izlaz ka Dolini uz teški HOOK.

### Vidan posle borbe

**Izbor: Poštedi Vidana**

Predloženi ARB: `sceneEightChoiceSpareVidan` → `sceneEightSpareVidanOutput`

Vidan kleči u blatu sa praznim rukama.

„Ako me pustiš”, kaže, „reći ću im da si živ.”

„Kome?”

„Onima koji su te zaključali dole.”

„Znaš ko su?”

„Znam kome sam predavao sanduke. Ne znam ko je punio boce.”

Pljune krv.

„Čovek sa čistim čizmama zvao se Orven. Ili je to bilo ime koje je koristio kod reke. Posle Sivog gaza otišao je u Donju Dolinu.”

Ime ti ne znači ništa.

Telo ga ipak sačuva.

Skidaš mu kaiš sa nožem i pokazuješ prema šumi.

„Idi.”

Vidan ustane polako.

„Još uvek praviš istu grešku.”

„Koju?”

„Ostavljaš svedoke.”

Nestane među vrbama pre nego što odlučiš da li je to pretnja ili savet.

**Efekti:** `EMP +1`; `AWR +2`; `vidan_spared = true`; novi trag `orven_name_known = true`; HOOK: mreža može saznati da je MP živ.

**Izbor: Ubij Vidana**

Predloženi ARB: `sceneEightChoiceKillVidan` → `sceneEightKillVidanOutput`

Vidan zna odluku pre nego što je napraviš vidljivom.

„Znao sam”, kaže.

„Šta?”

„Da ti nisu uzeli sve.”

Ne moli.

Možda zato što te se seća bolje nego ti sebe.

Završiš brzo.

Reka primi krv bez promene ritma.

Kada obrišeš nož, fragment Sivog gaza vrati se na trenutak: Vidan mlađi, drži uže i čeka da odlučiš da li će sanduci preći.

Tada si ga ostavio živog.

Sada ne.

Ne znaš koja verzija tebe je bila greška.

**Efekti:** `RUT +2`; `CNV +1`; `vidan_killed = true`; neposredni svedok je uklonjen; gubi se mogućnost kasnijeg Vidanovog izvora.

### Dunja i pravi razlog otmice

**Izbor: Pitaj Dunju za modru so**

Predloženi ARB: `sceneEightChoiceAskDunjaBlueSalt` → `sceneEightDunjaBlueSaltRevealOutput`

Dunja uzme žutu torbu od bandita i istrese je u blato.

Konac. Ogledalo. Dve prazne kesice.

„Uzeli su je zbog ovoga”, kaže Nešo.

„Zbog prve kesice”, odgovori Dunja.

Raspara unutrašnji šav suknje malom iglom koju je koristila na konopcu. Iz poruba izvadi drugi, uži paket obmotan voskom.

Modra so.

„Rekla sam im da postoji još”, kaže. „Nisam rekla gde. Dok misle da im nešto dugujem, vredim im više živa.”

Nešo je gleda između ponosa i užasa.

„Mogla si da kažeš da nema još.”

„Onda bih prestala da im trebam.”

Pogleda prema Tominoj bašti, iako se ne vidi kroz vrbe.

„Ko je rekao tim ljudima šta nosim?”

Ti i Nešo razmenite pogled.

Istina je sada teža od kesice u njenoj ruci.

**Efekti:** `AWR +2`; `dunja_hidden_blue_salt_revealed = true`; potvrđen motiv otmice; otključava završnu odluku o Tominoj proizvodnji.

### Završna odluka o Tominoj proizvodnji

**Izbor: Vrati modru so Dunji**

Predloženi ARB: `sceneEightChoiceReturnBlueSalt` → `sceneEightReturnBlueSaltOutput`

Ne pružaš kesicu Tomi.

Pružaš je Dunji.

„Tvoja je.”

Ona je vrati u porub, ali ovaj put ne zašije odmah.

„Toma će izgubiti zasad.”

„Možda.”

„Banditi će tražiti drugog starca.”

„Verovatno.”

Nešo podigne obrvu.

„Lepo je kada dobro delo reši sve.”

Dunja ga udari laktom.

Zatim pogleda tebe.

„Nije rešilo sve.”

„Ne.”

„Ali mene jeste.”

To je manje od pobede.

Dovoljno je da nastaviš.

**Efekti:** `EMP +2`; `dunja_kept_blue_salt = true`; `toma_crop_declines = true`; rečna trgovina Sanovnikom slabi, ali nije potpuno uništena.

**Izbor: Predaj modru so Tomi**

Predloženi ARB: `sceneEightChoiceGiveSaltToma` → `sceneEightGiveBlueSaltToTomaOutput`

Toma uzme kesicu sa obe ruke.

Ne kao trgovac.

Kao čovek kome si vratio dah.

„Dogovor je dogovor”, kažeš.

Nešo se nasmeje bez ijednog traga Šonelice.

„Nije bio njen dogovor.”

Dunja te gleda dugo.

Ne pokušava da uzme kesicu nazad. Zna da bi morala da prođe kroz tebe.

Toma donese srebro, dva paketića smole i mali drveni znak koji rečni kupci priznaju.

„Za put”, kaže.

„Za tuđu slabost”, odgovori Dunja.

Bašta iza njega već izgleda zelenije samo zato što znaš šta će postati.

**Efekti:** `RUT +2`; `EMP -2`; dobija se novac i `river_trade_token`; `toma_drug_route_preserved = true`; Dunja/Nešo poverenje opada.

**Izbor: Uništi so i Tominu baštu**

Predloženi ARB: `sceneEightChoiceDestroyOperation` → `sceneEightDestroyTomaOperationOutput`

Kesicu otvaraš iznad reke.

Modra zrna padaju u vodu i nestaju pre nego što boja stigne da se raširi.

Toma ispusti zvuk kao da si mu iz ruku izbacio dete.

Onda uzmeš lampu.

Ovog puta je pališ.

Ne bacaš je na šupu. Tamo su njegove godine, hrana, ćebe i sve što nije zločin.

Bacaš je na suvo platno iznad zadnjih redova.

Vatra prelazi preko skrivene bašte brzo. Voštani listovi pucketaju. Crna smola gori gustim, slatkim dimom od kog Dunja pokrije usta.

Toma krene ka vatri, pa stane kada mu preprečiš put.

„To je bilo moje.”

„I njihovo.”

„Mogao sam da prestanem.”

„Nisi.”

Ne znaš da li si upravo prekinuo jednu trgovinu ili samo naterao bandite da pronađu goru.

Ali ovaj zasad neće otrovati više ničiju noć.

**Efekti:** `CNV +2`; `AWR +1`; `toma_operation_destroyed = true`; Toma postaje neprijateljski ili odlazi; nema materijalne nagrade; moguća reputacija među ljudima zavisnim od Sanovnika.

### Povratak Nešu i završetak

**Izbor: Uzmi obećanu nagradu**

Predloženi ARB: `sceneEightChoiceTakeReward` → `sceneEightTakeShonelicaRewardOutput`

Nešo položi šest srebrnjaka na poklopac sanduka.

Ne pregovara.

Ne pokušava da jednu kopču proda kao srebro.

„Rekao sam šest.”

Dunja sedi pored njega i ponovo zateže žicu na tamburi. Ruke joj još drhte, ali čvor drži.

Uzimaš novac.

„Pošteno”, kažeš.

Nešo klimne.

„Ne navikavaj se. Šonelica ima reputaciju.”

Ovog puta osmeh mu je stvaran.

**Efekti:** dobija se nagrada; `scene_eight_took_reward = true`; neutralno-pragmatičan savez.

**Izbor: Odbij nagradu na kraju**

Predloženi ARB: `sceneEightChoiceRefuseLateReward` → `sceneEightRefuseLateRewardOutput`

Srebro ostane na poklopcu.

„Tražio si ga”, kaže Nešo.

„Predomislio sam se.”

„To je opasna navika.”

„Kažu mi.”

Dunja uzme dva novčića i vrati ih bratu u kesu. Ostala četiri gurne prema tebi.

„Za krv”, kaže.

„Ne.”

„Za opremu.”

„Ne.”

Pogleda te kao da pokušava da pronađe cenu koju nećeš odbiti.

Na kraju uzme srebro.

„Dobro”, kaže. „Onda ćemo ti dugovati uslugu. To je obično skuplje.”

**Efekti:** `EMP +1`; `INF +1`; `shonelica_ally = true`; materijalna nagrada odbijena.

**Izbor: Prihvati Nešovu pesmu i kontakt**

Predloženi ARB: `sceneEightChoiceAcceptShonelicaContact` → `sceneEightShonelicaAllyOutput`

Pred polazak, Nešo ti pruži tanku drvenu pločicu sa urezanom tamburom.

„Donja Dolina. Pijaca pod tri zvona. Pokaži ovo ženi koja prodaje prazne boce.”

„Šta ću dobiti?”

„Zavisi kako joj se predstaviš.”

„Nemam ime.”

On se nasmeši.

„Odlično. Ona ne veruje ljudima koji ga daju prebrzo.”

Dunja mu vrati tamburu. Puknuta žica sada drži dovoljno za jednu pesmu.

Nešo zapeva isti stih kojim si ga pronašao.

Ovog puta doda novi:

O čoveku bez imena koji je presekao reku pre nego što je reka presekla njega.

Ne sviđa ti se koliko dobro zvuči.

Još manje ti se sviđa što telo prepoznaje melodiju.

**Efekti:** `INF +2`; `shonelica_ally = true`; `dunja_ally = true`; dobija se `shonelica_token`; otključava kontakt na pijaci u Dolini.

**Izbor: Nastavi u Dolinu**

Predloženi ARB: `sceneEightChoiceLeaveForValley` → `sceneEightLeaveForValleyOutput`

Reka ostane iza tebe, ali ne i njen zvuk.

Nosiš ga uz put: vodu preko kamena, čekrk koji pada, Vidanov glas i tri sanduka koji nestaju u bujici sećanja.

Sivi gaz.

Sedam noći pre crkve.

Presekao si uže.

Neko je zbog toga pokušao da te izbriše.

Ispred, Dolina se najzad otvara.

Krovovi se pojavljuju jedan po jedan kroz jutarnju izmaglicu. Dimnjaci. Zvonici. Put koji se deli na tri pravca.

Negde tamo je čovek koji se kod reke zvao Orven.

Negde tamo ljudi već možda znaju da mrtav čovek ponovo hoda.

Ulaziš bez imena.

Ali više ne bez traga.

**Efekti:** `scene_eight_completed = true`; `mp_entered_valley = true`; učitavaju se saveznici, neprijatelji, stanje opreme, sudbina Tome, Vidana, Dunje i Neše.

## Obavezna implementaciona logika Scene 8

1. Quest se aktivira samo izborom pomoći za novac ili bez nagrade.
2. Opljačkan ili odbijen Nešo zatvara aktivnu istragu; Dunja ostaje HOOK, ne sme se magično pojaviti spasena kasnije.
3. Logor se otključava ako je `toma_location_revealed == true`, ili ako igrač ima najmanje dva od sledeća tri traga:
   - `river_mud_clue`;
   - `sweet_smoke_clue`;
   - `blue_salt_toma_link`.
4. Tomin plot twist mora doći pre konačnog pregovora sa banditima. Bez poznate trgovine igrač ne može smisleno koristiti modru so kao polugu.
5. Vidanov lore dijalog je opcioni AWR čvor, ali ako igrač preživi scenu bez njega, trag o Sivom gazu mora ostati dostupan u kasnijoj lokaciji.
6. Uspešna borba zahteva prethodno osmatranje. Sama oprema bez prostorne informacije nije dovoljna.
7. Dunja mora doprineti sopstvenom spasavanju: igla u porubu, laž o drugoj kesici i pomoć kod šarke nisu dekoracija, već razlog što je još živa.
8. Posle svakog uspešnog rescue-a obavezan je reveal druge kesice modre soli.
9. Završna odluka nije samo „uzmi nagradu”: igrač mora odlučiti šta radi sa sastojkom i time da li Tomina proizvodnja opstaje.
10. Svaki ne-smrtni ishod završava se ulaskom u Dolinu, ali sledeća scena mora učitati najmanje sledeće posledice: `shonelica_ally`, `dunja_rescued`, `toma_operation_destroyed` / `toma_drug_route_preserved`, `vidan_spared` / `vidan_killed`, `orven_name_known` i stanje opreme.

## Implementirani novi flagovi i itemi

| **Flag / item** | **Značenje** |
|---|---|
| `scene_eight_sister_quest_active` | MP je prihvatio da traži Dunju. |
| `scene_eight_help_for_money` | Motiv pomoći je eksplicitno nagrada. |
| `scene_eight_help_without_reward` | MP pomaže bez traženja cene; Nešo mu više veruje. |
| `shonelica_robbed` | MP je opljačkao Nešu i napustio quest. |
| `river_mud_clue` | Trag bledog blata i rečnih školjki. |
| `sweet_smoke_clue` | Smola/Sanovnik povezuje otmičare sa Tominom baštom. |
| `blue_salt_known` | Poznato je da Dunja nosi modru so. |
| `blue_salt_toma_link` | Poznato je da Toma očajnički traži modru so. |
| `toma_drug_trade_known` | MP je dokazao da Toma proizvodi Sanovnik za bandite. |
| `toma_location_revealed` | Toma je dao lokaciju starog gaza. |
| `bandit_camp_observed` | MP zna raspored logora i može koristiti pripremljene rute. |
| `vidan_recognized` | MP-jevo telo prepoznaje Vidana. |
| `sivi_gaz_sabotage_known` | Otkriveno je da je MP presekao skelu i uništio deo obeležene pošiljke. |
| `orven_name_known` | Vidan je dao ime/alias čoveka sa čistim čizmama u Donjoj Dolini. |
| `dunja_rescued` | Dunja je živa izvučena iz logora. |
| `dunja_hidden_blue_salt_revealed` | Otkrivena je druga kesica u porubu odeće. |
| `toma_drug_route_preserved` | Toma i banditi mogu nastaviti proizvodnju/trgovinu. |
| `toma_operation_destroyed` | Zasad i lokalna proizvodnja su uništeni. |
| `shonelica_ally` | Nešo/Šonelica postaje kontakt u Dolini. |
| `dunja_ally` | Dunja veruje MP-u i može dati znanje o bojama, solima i trgovcima. |
| `shonelica_token` | Drvena pločica sa tamburom; kontakt na pijaci pod tri zvona. |
| `river_trade_token` | Tomin/rečni žeton za mračniji trgovinski put. |

## Implementirani ARB key spisak za Scenu 8

| **Predloženi key** | **Namena** |
|---|---|
| `sceneEightTitle` | Naslov scene. |
| `sceneEightBody` | Ulazni tekst sa pesmom i prevrnutim kolima. |
| `sceneEightObserveShonelicaOutput` | Posmatranje pre prilaska. |
| `sceneEightAskWhatHappenedOutput` | Osnovni opis otmice. |
| `sceneEightAskNicknameOutput` | Nešovo objašnjenje nadimka. |
| `sceneEightRobShonelicaOutput` | Pljačka i brzi mračni izlaz. |
| `sceneEightRefuseQuestOutput` | Odbijanje pomoći. |
| `sceneEightAcceptForPaymentOutput` | Prihvatanje za nagradu. |
| `sceneEightAcceptWithoutPaymentOutput` | Pomoć bez nagrade. |
| `sceneEightAskAboutKidnappersOutput` | Opis bandita i Vidanovo ime. |
| `sceneEightAskAboutDunjaBagOutput` | Modra so i ciljana otmica. |
| `sceneEightSearchCartOutput` | Rečno blato, trska i smola. |
| `sceneEightFollowPartialTrailOutput` | Put do Tomine šupe. |
| `sceneEightApproachTomaHutOutput` | Uvod Tome i mini-bašte. |
| `sceneEightAskTomaGardenOutput` | Nedostatak modre soli. |
| `sceneEightInspectTomaGardenOutput` | Otkrivanje smolastih biljaka. |
| `sceneEightSearchTomaHutOutput` | Vaga, paketići i mapa starog gaza. |
| `sceneEightConfrontTomaTradeOutput` | Tomin priznanje trgovine Sanovnikom. |
| `sceneEightThreatenTomaGardenOutput` | Lokacija dobijena pretnjom. |
| `sceneEightBargainWithTomaOutput` | Lokacija dobijena dogovorom. |
| `sceneEightMakeTomaUnderstandOutput` | Lokacija dobijena moralnim pritiskom. |
| `sceneEightFindRiverCampOutput` | Reveal logora i kaveza. |
| `sceneEightObserveBanditCampOutput` | Raspored logora i taktičke informacije. |
| `sceneEightRecognizeVidanOutput` | Prvi telesni fragment Sivog gaza. |
| `sceneEightAskVidanMemoryOutput` | Vidan objašnjava staru sabotažu. |
| `sceneEightShowKeyToVidanOutput` | Tamni ključ kao lore/pregovarački pritisak. |
| `sceneEightPreparedFightSuccessOutput` | Uspešna pripremljena borba. |
| `sceneEightRecklessFightDeathOutput` | GAME OVER zbog nepripremljenog napada. |
| `sceneEightShonelicaDistractionOutput` | Nešova pesma odvlači bandite. |
| `sceneEightUnlockCageOutput` | Stealth otvaranje paklcem. |
| `sceneEightCutCagePinOutput` | Otvaranje osovine nožem. |
| `sceneEightNegotiateBlueSaltOutput` | Pregovor preko znanja o soli. |
| `sceneEightRansomDunjaOutput` | Otkup Dunje. |
| `sceneEightTakeBanditCutOutput` | Izdaja Neše i Dunje. |
| `sceneEightSpareVidanOutput` | Vidan živ daje trag o Orvenu. |
| `sceneEightKillVidanOutput` | Egzekucija Vidana. |
| `sceneEightDunjaBlueSaltRevealOutput` | Druga kesica i pravi motiv otmice. |
| `sceneEightReturnBlueSaltOutput` | So ostaje Dunji. |
| `sceneEightGiveBlueSaltToTomaOutput` | Toma dobija sastojak i trgovina opstaje. |
| `sceneEightDestroyTomaOperationOutput` | Uništavanje lokalne proizvodnje. |
| `sceneEightTakeShonelicaRewardOutput` | Isplata obećane nagrade. |
| `sceneEightRefuseLateRewardOutput` | Naknadno odbijanje nagrade. |
| `sceneEightShonelicaAllyOutput` | Nešo i Dunja postaju kontakti. |
| `sceneEightLeaveForValleyOutput` | Konačni ulazak u Dolinu. |

# Dodatak B - Proširenja i implementirane dopune

Ovaj dodatak proširuje postojeće Scene 6 i 7 bez brisanja trenutnih ARB tekstova. Većina ranije predloženih ključeva sada postoji u `app_sr.arb`, ali deo tekstova i posledica i dalje ostaje dizajn za buduće poglavlje. Oznake **Implementirani ARB** i **Predloženi ARB** u nastavku treba čitati prema stvarnom stanju fajla; zastarela oznaka „predloženi“ sama po sebi više nije dokaz da ključ ne postoji.

## B.0 Novi globalni flagovi, itemi i uslovi

| **Flag / item** | **Opis** |
|---|---|
| `hp_never_lost_so_far` | True samo ako igrač do ovog trenutka nije nijednom izgubio HP: nije više puta udarao vrata bez uspeha, nije se povredio u borbi sa stražarom, nije ubijao pacova golim rukama, nije bežao nespretno sa Unom, nije primio dodatne rane u vodenici/šumi. |
| `body_fully_stabilized` | True ako je MP popio tamni napitak i stavio zavoj. |
| `has_cave_cache_loot` | True ako je otvoren sanduk u pećini i uzeti su zarđali kratki mač, ružan kožno-gvozdeni oklop i novčić bez kraljevog lica. |
| `has_bobby_pin` | Paklc napravljen od noža + žice + voska ili alternativno dobijen/ukraden od bande. |
| `has_road_bobby_pin` | Alternativni paklc iz krčme/bande. Funkcionalno može otvarati isti set brava kao običan paklc, ali tekst treba da naglasi da nije “tvoj rad”, nego tuđ alat. |
| `knife_recognized_by_band` | Banda je videla nož iz Scene 2 i prepoznala ga kao nož svog mrtvog prijatelja Miloša/Miliše. |
| `band_robbed_player` | Banda je opljačkala MP-a. |
| `band_suspicion_dead_friend` | Banda sumnja da je MP ubio njihovog prijatelja. |
| `tavernkeeper_helped` | MP je stao u odbranu krčmarice. |
| `tavernkeeper_humiliated` | MP se pridružio muškarcima i učestvovao u ponižavanju krčmarice. |
| `jana_child_quest_active` | Jana/Mila quest je prihvaćen. |
| `tavern_yard_searched` | MP je pregledao dvorište krčme; tek posle ovoga pojedinačni tragovi imaju fizički kontekst. |
| `mila_found` | Mila je pronađena. |
| `mila_rescued` | Mila je izvedena iz ugljare živa. |
| `mila_sold_or_abandoned` | MP je svesno ostavio ili prodao Milu. |
| `mila_returned_to_jana` | MP je posle spasavanja stvarno doveo Milu do Jane; tek tada se otvaraju reward izbori. |
| `mila_sold_after_rescue` | MP je spasenu Milu naknadno prodao/vratio Bertu za veću cenu. |
| `mila_sold_to_band` | MP je tokom pregovora prodao Milu Bertu umesto da je spasi. |
| `mila_killed_by_player` | MP je posle spasavanja sam uklonio Milu da ne svedoči. |
| `mila_rescued_by_deception` | MP je izvukao Milu lažju da je kupac stigao; Jana zatim mora da beži iz krčme. |
| `mila_ransomed_from_band` | MP je otkupio Milu kompletnim vrednim lootom. |
| `jana_lied_to_about_mila` | MP se pred Janom pravi da ne zna šta se desilo sa Milom. |
| `jana_hideout_reached` | Jana, Mila i MP su prešli u Janino skrovište; reward/intimne grane se dešavaju tamo, ne u krčmi. |
| `low_empathy_band_path_unlocked` | Otključava se ako je EMP vrlo nizak ili ako je MP ranije pomogao stražaru da ubije Unu, pustio Unu da umre, pridružio se bandi ili tražio ponižavajuću cenu od Jane. |
| `jana_tattoo_seen` | MP je video tetovažu presečenog kruga na Janinom telu. |
| `jana_flashback_unlocked` | Tetovaža je izazvala flešbek povezan sa Tihim glasom. |

## B.1 Scena 6 - dodatak: pokušaj ubistva medveda

### Dizajn logika

Trenutni ARB medveda tretira kao prepreku koju treba preživeti: polako se udaljiš ili ga oteraš nožem. Proširenje dodaje treću opciju, ali je namerno ekstremno restriktivna. Ideja je da igrač ne može “herojski” ubiti medveda kao default fantasy potez. To sme da uspe samo ako je igrač praktično odigrao savršenu fizičku rutu do tog trenutka.

Najvažnije: medved se ne ubija u prvom susretu pre pećine. Prvi susret ostaje lekcija: ne budi glup. Opcija za ubistvo se javlja tek u **drugom susretu**, kada se MP vraća iz pećine sa cache loot-om. Tada medved više nije samo prepreka ka pećini nego poslednji test: da li je telo zaista dovedeno do maksimuma.

### Novi izbor u mapi Scene 6

| **Izbor** | **Uslov / status** | **Predloženi output key** | **Napomena** |
|---|---|---|---|
| Pokušaj da ubiješ medveda | Drugi susret sa medvedom, posle pećine. | `sceneSixChoiceKillBear` → success/fail output | Uspeva samo ako su svi “savršeni” uslovi ispunjeni. |
| Stani mirno i pusti ga da prođe | Drugi susret, ako igrač ne želi borbu. | `sceneSixSecondBearBackDownOutput` | Bez loot heroizma, ali najpametnija opcija. |
| Iskoristi oklop kao mamac | Zahteva `has_cave_cache_loot`. | `sceneSixUseArmorAsBaitOutput` | Gubi se oklop, ali izbegava borba. |

### Uslovi za uspešno ubistvo medveda

Svi uslovi moraju biti true:

- `hp_never_lost_so_far == true`
- `body_fully_stabilized == true`
- `has_cave_cache_loot == true`
- `has_knife == true`
- `has_short_rusted_sword == true`
- `has_crude_iron_leather_armor == true`
- MP nije ubio pacova golim rukama.
- MP nije već ranjen od medveda u opciji “oteraj medveda nožem”.
- MP nije razvaljivao vrata neuspešno više puta pre stabilizacije tela.
- MP nije izgubio HP u sukobu sa stražarom, banditima ili bežanju sa Unom.

Ako bilo šta od toga nije ispunjeno, pokušaj završava neuspehom. U zavisnosti od stanja, neuspeh može biti:
1. trenutna smrt;
2. teško ranjavanje i gubitak dela loot-a;
3. primorano povlačenje ka vodenici.

### Drugi susret sa medvedom

**Predloženi ARB: `sceneSixSecondBearEncounterOutput`**

Vraćaš se iz pećine sa tuđim gvožđem na sebi i tuđim znakom hladnim u džepu.

Šuma te pusti deset koraka.

Onda prestane.

Ptice utihnu istim redosledom kao prvi put. Prvo one daleko. Zatim one bliže. Zatim lišće, kao da i ono zna da ne treba da se pomera.

Medved izlazi iz trske bez žurbe.

Stari, široki, bez jednog uha. Blato na njušci mu se osušilo u tamnu masku. Pogled mu nije besan. To je gore. Gleda te kao stvar koja je već jednom trebalo da razume granicu.

Ovog puta ne stoji između tebe i pećine.

Stoji između tebe i povratka.

### Izbor: Pokušaj da ubiješ medveda

**Predloženi ARB: `sceneSixChoiceKillBear`**

Pokušaj da ubiješ medveda.

#### Success output

**Predloženi ARB: `sceneSixKillBearSuccessOutput`**

Ne misliš da si jači od njega.

To bi bila smrt.

Misliš samo da si ovog jednog dana manje slomljen nego što bi trebalo da budeš.

Napitak još drži svet mirnim. Zavoj drži bok zatvorenim. Oklop iz pećine smrdi na vlagu i staru krv, ali prima prvi udarac umesto tvoje kože. Kratak mač u desnoj ruci nije lep. Nož u levoj nije pošten. Ništa ovde ne traži poštenje.

Medved jurne.

Ne dočekuješ ga kao ratnik. Dočekuješ ga kao čovek koji je već naučio da vrata ne pucaju tamo gde su najtvrđa.

Prvi udarac te baci na kolena. Oklop se ulubi. Rebra ti za trenutak zaborave kako se šire. Ali ne pukneš.

Kada se podigne iznad tebe, vidiš staru ranu ispod vrata, mesto gde dlaka više ne raste. Tu ne udaraš jako.

Tu udaraš tačno.

Mač ulazi kratko, preplitko. Nož završava ono što mač nije mogao.

Medved rikne tako da šuma za trenutak postane samo taj zvuk. Šapa ti prođe pored lica i zaseče kamen iza tebe. Drugi put ne promaši potpuno. Krv ti ispuni usta.

Ali ostaješ unutra, ispod njega, tamo gde njegova snaga nema prostora.

Kada se sruši, zemlja se pomeri.

Ležiš pored njega dugo.

Ne zato što si pobedio.

Nego zato što telo pokušava da odluči da li sme da preživi pobedu.

Kada najzad ustaneš, šuma ponovo počne da diše.

**Efekti**

- `bear_killed = true`
- +CNV large
- +AWR small, jer MP shvata da njegovo telo nije “normalno” posle napitka i zavijanja.
- -HP small čak i u uspehu, ali ne fatalno.
- `crude_armor_damaged = true`
- Otključava se kasniji reputacioni mit: “čovek koji je izašao iz groba i ubio starog medveda”.

#### Fail output - nije savršeno stanje

**Predloženi ARB: `sceneSixKillBearFailInjuredOutput`**

Kreneš kao da je hrabrost isto što i snaga.

Medved te nauči razliku pre nego što stigneš do drugog koraka.

Prvi udarac ne izgleda brzo. Samo se odjednom desi. Oklop, ako ga imaš, ne stigne da postane zid. Nož, ako ga držiš, ne stigne da postane pretnja. Telo koje je već gubilo krv, već se slamalo, već se krpilo na silu, najzad naiđe na nešto što ne pregovara.

Letiš kroz mokro šiblje i udaraš u koren. Svet ti izađe iz pluća.

Medved ne mora da te pojede.

Dovoljno je da te ostavi ovakvog.

Čuješ ga kako odlazi, teško i ravnodušno. Tek tada shvataš da još dišeš.

To nije milost.

To je uvreda.

**Efekti**

- -HP large
- Gubiš nasumični manji loot ili deo novca.
- Ako je Una još u kritičnom stanju, kašnjenje otežava njen oporavak.
- `bear_wounded_player = true`
- Ne možeš ponovo pokušati ubistvo medveda.

#### Fail output - smrt

**Predloženi ARB: `sceneSixKillBearDeathOutput`**

Odluka traje duže od borbe.

Medved stigne do tebe kao pad drveta.

Postoji trenutak u kome još veruješ da ćeš pronaći ugao, slabost, čudo. Onda šapa otvori tvoje rame i sve te misli postanu tuđe.

Kamen.

Lišće.

Topla krv u hladnom blatu.

Poslednje što čuješ nije rika.

Samo šuma koja nastavlja bez tebe.

**Efekti**

- Game over.
- Koristiti ako MP nema stabilizovano telo, nema opremu ili je već izgubio mnogo HP-a.

### Izbor: Iskoristi oklop kao mamac

**Predloženi ARB: `sceneSixUseArmorAsBaitOutput`**

Skidaš ružni oklop iz pećine polako, bez naglih pokreta.

Svaki kaiš koji otpustiš zvuči preglasno.

Bacaš ga u stranu, u trsku gde blato još drži tragove životinjske masti i starog dima iz pećine. Metal udari o kamen. Medvedova glava se okrene.

Ne zato što ga je prevarilo.

Nego zato što mu je dalo razlog da te trenutno ne bira.

Povlačiš se dok njuši tuđi gvožđe, tuđu krv, tuđi znak. Kada potrčiš, potrčiš tek onda kada znaš da te šuma opet čuje.

**Efekti**

- Gubi se `crude_iron_leather_armor`.
- Medved preživljava.
- MP izbegava HP gubitak.
- +AWR small: znak i oklop možda mirišu na nešto što životinja prepoznaje.

## B.2 Scena 7 - proširenje bande u krčmi

### Identitet bande

Banda ne treba da bude samo “tri pijana lika”. Oni su sitni drumski predatori koji žive od haosa epidemije. Nisu veliki zlikovci, ali su opasni jer su dovoljno mali da ih niko ne lovi sistemski.

| **Lik** | **Funkcija** | **Ton** |
|---|---|---|
| Bert | Vođa, najmirniji i najopasniji. Ne viče; odlučuje kada neko nestaje. | Pristojno grub, “razuman” nasilnik. |
| Kele | Pričalica, kockar, nosi tuđi paklc i voli da proverava džepove. | Nasmejan, uvredljiv, brz na nožu. |
| Radan | Težak čovek kod vrata/ugljare. Spor u govoru, brz u rukama. | Fizička pretnja. |
| Miloš / Miliša | Njihov mrtvi prijatelj, potencijalno leš kod zida iz Scene 2. | Nikad nije prisutan živ; prisutan kroz nož, pismo i polovinu prstena. |

### Proširena mapa izbora u krčmi

| **Izbor** | **Uslov** | **Predloženi output key** | **Glavni smisao** |
|---|---|---|---|
| Razgovaraj sa Bertom | Posle prvog ulaza u krčmu. | `sceneSevenTalkToBertOutput` | Otkriva hijerarhiju bande. |
| Pitaj ih za put | Neutralan ulaz. | `sceneSevenAskBandAboutRoadOutput` | Daje poluistinu o Dolini i ugljari. |
| Pij sa njima | Neutralno ili RUT put. | `sceneSevenDrinkWithBandOutput` | Otvara kocku, krađu, bobby pin i pitanje o detetu. |
| Pitaj bandu direktno za Milu | Jana quest active. | `sceneSevenAskBandAboutMilaDirectOutput` | Rizično: odmah diže sumnju. |
| Pusti ih da te pretraže | Ako te okruže ili opljačkaju. | `sceneSevenLetBandSearchYouOutput` | Može aktivirati prepoznavanje noža. |
| Pokušaj da sakriješ nož | Imaš nož iz Scene 2. | `sceneSevenHideKnifeFromBandOutput` | Uspeh zavisi od AWR/CNV. |
| Ukradi Keleov paklc | AWR medium ili distracted band. | `sceneSevenStealBandBobbyPinOutput` | Alternativni paklc ako ga nemaš. |
| Dobij paklc na kocki | Piješ sa njima; imaš novac. | `sceneSevenWinBobbyPinGamblingOutput` | Nisko nasilje, visok rizik gubitka novca. |
| Razgovaraj sa Bertom o poslu | Posle pijenja sa bandom, pre skupljenih tragova, low EMP / RUT put. | `sceneSevenBandQuestIntroOutput` | Bert tek tada nudi posao i otvara band quest. |

## B.3 Konflikt sa bandom: pljačka, prepoznat nož i optužba

### Triggeri za pljačku

Banda može pokušati da opljačka MP-a ako je ispunjen bar jedan uslov:

- MP je stao u odbranu krčmarice, pa ga sačekaju napolju.
- MP je previše direktno pitao za Milu.
- MP je pio sa njima, pa izgubio kontrolu / spustio gard.
- MP ima nizak CNV ili vidljivo loše HP stanje.
- MP je neutralan, ali nosi vredan loot iz pećine.
- MP se priključio bandi, ali je pokušao da ih izda.

### Izbor: Banda te okružuje iza krčme

**Predloženi ARB: `sceneSevenBandAmbushOutput`**

Ne zovu te napolje.

To bi bilo poštenije nego što zaslužuješ.

Samo primetiš da se krčma iza tebe utišala za jedan sto. Vrata se zatvore. Blato iza zgrade proguta zvuk koraka dok ih ne bude tri.

Bert stoji ispred tebe. Kele levo. Radan desno, dovoljno blizu da ne mora da trči.

„Put je uzak”, kaže Bert. „Sećaš se? Rekao sam ti.”

Kele se nasmeje i pokaže dlan.

„Daj šta zvecka. Onda ćemo pričati o tome koliko si hrabar.”

### Izbor: Pokušaj govorom da ih zadržiš

**Predloženi ARB: `sceneSevenTalkDownBandOutput`**

„Da vam je stalo samo do moje kese, Kele bi je već digao dok sam pio. Izveli ste me napolje jer hoćete da znate šta znam.”

Bertove oči se suze.

Nastaviš pre nego što Kele stigne da uživa u tišini.

„Nestala devojčica. Obeležene boce. Mrtav čovek čiji nož šeta na mom pojasu. Opljačkajte me i nećete saznati ništa. Pustite me da odem i možda postanem koristan.”

Radan premesti težinu. Kele pogleda Berta, čekajući dozvolu da bude glup.

Bert mu je ne da.

„Još jedno pitanje o devojčici”, kaže, „i korisnost prestaje.”

Puste te zato što ih nisi uplašio. Samo si na trenutak postao vredniji čitav.

**Efekti**

- Ako `CNV >= medium` ili `RUT >= medium`, banda ne napada odmah.
- Ako `INF seed` od stražarskog priveska ili krčmarice postoji, može se otvoriti pregovor.
- Ako su statovi niski, prelazi na pljačku.

### Izbor: Pusti ih da te pretraže

**Predloženi ARB: `sceneSevenLetBandSearchYouOutput`**

Podigneš ruke.

Kele uživa u tome više nego što bi smeo. Prsti mu idu kroz tvoje džepove, pojas, košulju. Uzima novac ako ga ima. Dodirne čudan ključ i odmah ga pusti, kao da ga je metal ugrizao.

„Šta je ovo?”

„Ne znaš”, kaže Bert tiho.

Kele ga posluša. To zapamtiš.

Onda nađe nož.

Osmeh mu nestane.

Ne polako.

Odjednom.

„Berte.”

Bert mu ga uzme iz ruke. Okrene ga prema svetlu iz zadnjeg prozora krčme. Palcem pređe preko ogrebotine na dršci: tri zareza, pa jedan plići ispod njih.

„Gde si ovo našao?” pita.

Radan napravi korak bliže.

Kele više ne izgleda kao čovek koji hoće da te opljačka.

Izgleda kao čovek koji je upravo našao grob.

### Izbor: „Našao sam ga kod mrtvog čoveka.”

**Predloženi ARB: `sceneSevenKnifeTruthOutput`**

„Našao sam ga kod mrtvog čoveka.”

Kele te udari pre nego što Bert digne ruku.

Nije dovoljno jako da te obori. Dovoljno da ti usta ispune ukus gvožđa.

„Ime”, kaže Bert.

Ne znaš ga.

I to je najgori mogući odgovor.

Ako imaš polovinu prstena, vadiš je polako.

„Imao je ovo.”

Bertovo lice se ne promeni, ali prsti mu se stegnu oko noža.

„M.”

Kele pljune u blato.

„Miliša.”

Tako ime prvi put dobije telo.

**Efekti**

- Ako igrač ima polovinu prstena ili pročitano pismo: banda ne ubija odmah.
- Otključava se pitanje: šta se desilo dole?
- Ako nemaš nikakav dokaz, prelazi u agresivnu optužbu.

### Izbor: Pokaži ljubavno pismo

**Predloženi ARB: `sceneSevenShowLetterToBandOutput`**

Vadiš pismo.

„Ovo je bilo kod njega.”

Kele posegne, ali Bert mu ga istrgne pre nego što ga ovaj izgužva. Čita sporo. Usne mu se pomeraju kod reči koje nisu za drumske ljude.

Ne dolazi ako si bio u redu.

„Budala”, kaže Kele. Glas mu pukne na pola puta. „Rekao sam mu da ne ide za njom.”

Bert presavije pismo pažljivije nego što si očekivao.

„Ako si ga ubio, večeras umireš.”

„Da sam ga ubio, ne bih vam dao ovo.”

To nije dokaz.

Ali je dovoljno velika sumnja da odloži nož.

**Efekti**

- +AWR small
- `band_suspicion_dead_friend` ostaje, ali banda privremeno ne ubija MP-a.
- Otključava se mogućnost da banda poveruje da je Miliša ubijen u crkvenoj sobi / zbog reda / zbog bolesti.
- Ako je RUT visok, možeš koristiti pismo za ucenu.

### Izbor: Slaži da si ga kupio

**Predloženi ARB: `sceneSevenLieBoughtKnifeOutput`**

„Kupio sam ga.”

Kele se nasmeje.

„Od koga?”

Tu bi trebalo da postoji ime.

Ne postoji.

Bert te posmatra bez treptanja.

„Miliša nije prodavao noževe. Prodavao je tuđe ključeve, lažne priče i sebe kada zagusti. Nož nikad.”

Laž ostane između vas kao prosuto ulje.

Jedna iskra biće dovoljna.

**Efekti**

- Uspeva samo ako `CNV high` i `AWR high`: MP može brzo dodati uverljiv detalj, npr. “od žene kod suhog potoka”.
- Ako fail: banda napada ili te teško prebija.
- Ako imaš `RUT high`, možeš prebaciti u pretnju umesto odbrane.

### Izbor: Reci da si ga ubio

**Predloženi ARB: `sceneSevenClaimKilledFriendOutput`**

„Ubio sam ga.”

To nije odgovor.

To je kamen bačen u bunar.

Kele prvi krene. Bert ga ne zaustavi. Radan zatvori prostor. Trojica ne napadaju kao stražar. Nema dužnosti u njima. Samo navika.

Ako si hteo da vidiš da li te se plaše, dobijaš odgovor.

Ne dovoljno.

**Efekti**

- Ako MP nema `has_cave_cache_loot` i visoke borbene uslove: smrt.
- Ako ima oklop/mač i visok RUT/CNV: otvara brutalni duel, ali krčma kasnije vidi MP-a kao ubicu.
- +RUT large ako preživi.
- Jana i krčmarica gube poverenje.

### Izbor: Iskoristi Tihi ključ kao zastrašivanje

**Predloženi ARB: `sceneSevenShowStrangeKeyToBandOutput`**

Ne vadiš nož.

Vadiš tamni ključ.

Na trenutak izgleda glupo. Ključ nije oružje.

Onda Bert vidi znak.

Ne prepoznaje ga kao čovek koji zna. Prepoznaje ga kao pas koji oseti staru zamku pod lišćem.

„Skloni to”, kaže.

Kele se nasmeje, pa prestane kada vidi Bertovo lice.

„Šta je?”

Bert ne odgovara njemu.

Tebi kaže:

„Neki dugovi se ne naplaćuju ljudima koji nose takve stvari.”

**Efekti**

- Zahteva `has_strange_key`.
- +AWR medium: znak ima reputaciju i van MP-jevog sećanja.
- Banda odustaje od pljačke, ali kasnije možda obaveštava nekoga.
- `quiet_voice_interest_in_player += 1`

### Neuspeh u razgovoru: banda te ubija

**Predloženi ARB: `sceneSevenBandKillsYouOutput`**

Pokušaš da pronađeš rečenicu koja će te ostaviti živim.

Nađeš samo vazduh.

Bert uzdahne, skoro razočarano.

„Vidiš”, kaže Keleu, „zato se prvo pita, pa onda seče. Nekad ljudi stvarno nemaju ništa korisno.”

Radan te uhvati za rame.

Nož ne vidiš.

Samo osetiš kako se svet iznenada suzi na jedno toplo mesto ispod rebara.

Krčma je blizu. Svetlo je blizu.

Niko ne izlazi.

**Efekti**

- Game over.

## B.4 Alternativni bobby pin / paklc iz bande

Ovo rešava problem ako igrač nije napravio paklc u Sceni 3, a kasnije želi čist način da otvori kovčeg/sanduk. Banda ima svoj alat jer su drumski lopovi, obijači kola i krčmarskih soba.

### Izbor: Ukradi Keleov paklc

**Predloženi ARB: `sceneSevenStealBandBobbyPinOutput`**

Kele priča rukama.

To mu je slabost.

Svaki put kada se nasmeje, kaput mu se otvori dovoljno da vidiš unutrašnji šav. Tamo, u uskoj kožnoj traci, stoji tanak komad metala savijen pod poznatim uglom.

Ne isti kao tvoj.

Bolji.

Čekaš da baci novčić na šank. Svi pogledaju gde pada.

Tvoja ruka ode tamo gde niko ne gleda.

Paklc sklizne iz trake kao kost iz kuvane ribe.

Kele nastavi da se smeje još tri daha.

Onda stane.

Ne zna zašto.

Ti znaš.

**Uslovi**

- `AWR medium` ili `CNV medium`
- Banda mora biti distracted: pijenje, kocka, svađa sa krčmaricom ili priča o Mili.
- Ako fail: aktivira se pljačka/tuča.

**Efekti**

- +LOOT: `road_bobby_pin`
- +AWR small
- Ako Kele kasnije primeti, `band_suspicion += 1`

### Izbor: Dobij paklc na kocki

**Predloženi ARB: `sceneSevenWinBobbyPinGamblingOutput`**

Kele nema dovoljno srebra da isprati opkladu.

Zato baci nešto drugo.

Tanak paklc, izgreban na vrhu, uvijen u prljavu traku kože.

„Vredi više od novca ako si zaključan tamo gde ne treba da budeš”, kaže.

Bert ga pogleda kao da ga mrzi što je to rekao naglas.

Bacaš.

Kocke se zaustave.

Ovog puta soba ne vara tebe.

**Efekti**

- Gubiš ili dobijaš novac u zavisnosti od RNG/statova.
- Ako pobediš: +LOOT `road_bobby_pin`
- Ako izgubiš: gubiš novac ili manji item.
- Ako imaš visok AWR, možeš primetiti da su kocke opterećene.

### Upotreba alternativnog paklca

`road_bobby_pin` može otvoriti:

- sanduk u pećini iz Scene 6 ako igrač do Scene 6 nema svoj paklc;
- zaključanu apotekarsku kutiju u proširenom Jana/Mila questu;
- zadnja vrata krčme ako igrač želi stealth pristup ugljari;
- bandinu torbu sa ukradenim stvarima ako su te opljačkali.

Ako igrač koristi `road_bobby_pin`, tekst treba da se razlikuje od originalnog paklca:

**Predloženi generic output: `useRoadBobbyPinOutput`**

Ovaj paklc nije tvoj rad.

To se odmah oseti. Bolje leži u bravi, lakše sluša pritisak, kao da je već prošao kroz mnogo tuđih vrata i naučio njihovu sramotu.

Ne znaš ko ga je prvi savio.

Znaš samo da Kele nije bio prvi čovek koji ga je koristio.

## B.5 Jana/Mila quest - detaljna razrada

### Quest overview

**Naziv questa:** `Dete u ugljari`

**Tema:** pomoć nije čista ako prvo moraš da pregovaraš sa svetom koji je navikao da ljudima određuje cenu.

**Osnovni tok:**

1. Ulazak u krčmu.
2. Prvi odnos prema krčmarici i bandi.
3. Jana uvodi nestanak Mile.
4. Jana daje osnovni okvir: Mila je poslednji put viđena iza štale, ali nešto krije.
5. Igrač izvlači Janinu skrivenu istinu: Mila je videla obeležene boce.
6. Igrač prvo pretražuje dvorište krčme (`tavern_yard_searched`), čime se na sceni uvode plava traka, pepeo duvana i tragovi kola.
7. Istraga zatim skuplja uvodne tragove: plava traka, pepeo duvana, tragovi kola. Redosled nije strogo linearan.
8. Kada igrač ima najmanje 2 od 3 uvodna traga, otvara se štala kao završni dokaz da je Mila živa odvedena ka ugljari.
9. Posle štale otvara se zaključana ugljara / bandino skladište.
10. Razrešenje: spasavanje, pregovor, izdaja, prodaja, dvostruka igra.
11. Povratak Jani ili moralni lom.
12. Wrap-up: svaki ne-smrtni scenario dobija izlaz ka Dolini.

**Implementaciono pravilo za trenutni build:** `sceneSevenAcceptedChildQuest` pokreće istragu i odmah dozvoljava direktno pitanje bandi za Milu, jer za to MP-u nije potreban fizički trag. Fizički tragovi se ne prikazuju dok igrač ne pretraži dvorište (`tavern_yard_searched`), pošto dvorište daje kontekst za plavu traku, pepeo duvana i tragove kola. Štala (`stable_searched`) je zaključana dok nema bar dva od tri uvodna traga (`blue_ribbon_inspected`, `pipe_ash_inspected`, `cart_tracks_inspected`). Ugljara se otvara tek posle štale, zato što štala daje poslednji emocionalni i logički dokaz da Mila nije samo “negde nestala”, nego je živa pomerena u zadnji deo krčme.

### Jana - prošireni uvod

**Predloženi ARB: `sceneSevenJanaExtendedIntroOutput`**

Jana ne liči na ženu koja čeka spas.

Liči na ženu koja je već prebrojala sve ljude u sobi i zaključila da joj nijedan ne pripada.

Crveni šal nosi nisko preko ramena. Nije ukras. Previše je pažljivo namešten, kao zastor na prozoru kroz koji ne želiš da neko gleda. Na licu ima boje, ali ne dovoljno da sakrije umor. Oči su joj našminkane tamno, ne da bi bile lepše, nego da bi ljudi teže videli koliko je dugo budna.

„Ako si došao da pitaš koliko koštam, pitaj kad mi dete bude živo”, kaže.

Ne kaže to glasno.

Ne mora.

U krčmi postoje rečenice koje svi čuju i kada se šapuću.

### Razgovor sa Janom - dodatne opcije

| **Izbor** | **Uslov** | **Efekat** |
|---|---|---|
| „Kada si je poslednji put videla?” | Quest start. | Otkriva štalu, sumrak, plavu traku. |
| „Zašto misliš da je nisu samo odvela deca?” | Quest start. | Jana priznaje da se Mila plašila kola sa crkvenim znakom. |
| „Ko bi imao razlog da je skloni?” | AWR medium. | Jana pogleda bandu pre nego što odgovori. |
| „Zašto ne tražiš pomoć od krčmarice?” | Ako krčmarica nije ponižena. | Otkriva vezu Jana-krčmarica. |
| „Zašto ti ne veruju?” | RUT/Neutral. | Jana govori o statusu žene koju svi koriste kao izgovor da joj ne veruju. |
| „Šta mi nisi rekla?” | CNV medium ili AWR medium. | Jana priznaje da je Mila videla obeležene boce. |

**Predloženi ARB: `sceneSevenAskJanaLastSeenOutput`**

„Kada si je poslednji put videla?”

Jana odmah odgovori. Prebrzo. Kao da tu rečenicu ponavlja u sebi da ne bi pukla.

„Iza štale. Pred sumrak. Nosila je plavu traku u kosi jer je rekla da je tako manje vide ljudi koji gledaju odozgo.”

„Koji ljudi?”

Jana pogleda prema šanku.

„Deca daju čudna imena onome čega se plaše.”

**Predloženi ARB: `sceneSevenAskJanaHiddenTruthOutput`**

„Šta mi nisi rekla?”

Jana dugo ćuti.

Zatim skine pogled sa tvog lica i spusti ga na sto.

„Videla je boce.”

„Kakve boce?”

„One koje niko ne pije pred drugima. Crkveni vosak na grlu. Znak čiste vode. A unutra...” Glas joj se istanji. „Nešto što su prevozili noću.”

Pogleda te ponovo.

„Mila zna da čita samo tri slova. Ali zna da prepozna laž kada odrasli požure da je sakriju.”

### Krčmarica - ako si joj pomogao

**Predloženi ARB: `sceneSevenTalkToTavernkeeperHelpedOutput`**

Krčmarica obriše isti deo šanka tri puta pre nego što progovori.

„Nisi morao da staneš između njih i mene.”

„Znam.”

„To ne znači da ti verujem.”

Spusti krpu. Ispod nje, urezana u drvo, vidi se mala mapa zadnjeg dvorišta: štala, ugljara, stari bunar, bočna kapija.

„Ali znači da ću ti reći gde ne treba da stojiš ako želiš da ostaneš živ.”

Prstom dodirne ugljaru.

„Tamo se vrata zaključavaju spolja. Ako je dete unutra, nećeš ih otvoriti ramenom bez buke. Kele nosi paklc. Bert nosi ključ. Radan nosi dovoljno mesa da ključ možda nije potreban ako ga prvi oboriš.”

Pogleda ka pukotini ispod šanka.

„A ako misliš da se ovo završava na jednom detetu, još si bolji nego što ova soba zaslužuje. Vodim knjižicu jer ljudi kao Bert uvek ostave brojeve pre nego što ostave tela. Imena, sobe, kola, dugovi. Dovoljno da pokaže da iza njih postoji put, a ne samo tri pijanca za šankom.”

**Efekti**

- `tavernkeeper_helped = true`
- Otključava stealth put do ugljare.
- Otkriva da Kele ima paklc.
- Uvodi knjižicu dugova pre nego što se pojavi izbor da je MP uzme kao dokaz.
- Krčmarica može dati stari kuhinjski nož, komad tkanine ili lažni izgovor da odvuče bandu.
- Ako MP kasnije spasi Milu: +INF seed u krčmi.

### Veći quest od krčmarice

**Naziv questa:** `Dugovi ispod šanka`

Krčmarica ne traži samo da se dete nađe. Ako joj pomogneš, ona vidi priliku da preseče bandin uticaj.

**Predloženi ARB: `sceneSevenTavernkeeperBiggerQuestIntroOutput`**

„Dete je jedno”, kaže krčmarica. „Ne kažem da je malo. Kažem da nije prvo.”

Krčmarica izvadi tanku knjižicu iz pukotine ispod šanka. Stranice su masne od prstiju i piva.

„Imena. Dugovi. Sobe koje su plaćene za ljude koji nikada nisu prespavali. Kola koja su stajala iza krčme bez robe ujutru.”

Gleda te preko knjižice.

„Ako izvučeš malu, Bert će reći da je to nesporazum. Ako uzmeš ovo i boce iz ugljare, moraće da beži ili da ubija pred svima. To je jedini trenutak kada ovakvi ljudi naprave grešku.”

**Quest grane**

| **Grana** | **Opis** | **Ishod** |
|---|---|---|
| Izvuci Milu i odvedi je Jani | Najbrži moralni put. | Mila živa, ali banda može ostati aktivna. |
| Izvuci Milu + ukradi knjižicu dugova | Teži stealth/social put. | Krčmarica može kasnije širiti istinu. |
| Izvuci Milu + ukradi obeležene boce | AWR/lore put. | Povezuje krčmu sa bolešću i crkvenim transportom. |
| Namesti bandu pred gostima | Visok CNV/INF. | Banda gubi kontrolu nad krčmom bez direktne borbe. |
| Spali dokaze | RUT/pragmatično. | Banda slabi, ali istina o bolesti se gubi. |

### Potraga za Milom - istražni čvorovi

Trenutna app verzija tretira potragu kao mali istražni čvor, ne kao jednosmerni niz. Prvi korak nije pojedinačni trag, nego pregled dvorišta (`tavern_yard_searched`). Tek taj output postavlja fizički prostor: vrata štale, dečji otisak, plavu traku, pepeo kod vrata i tragove kola u blatu. Posle toga uvodni tragovi su:

- plava traka (`blue_ribbon_inspected`);
- pepeo duvana (`pipe_ash_inspected`);
- tragovi kola (`cart_tracks_inspected`).

Igrač treba da poveže najmanje **2 od 3** pre nego što opcija štale postane dostupna. To daje dovoljno dokaza da se ne skoči direktno na ugljaru, ali ne traži savršeno čišćenje ekrana. Štala je završni dokaz i zato je obavezna pre otvaranja ugljare.

#### Čvor 1: dvorište

Postojeći ARB već ima dečji otisak, pepeo duvana i plavu traku. U trenutnoj implementaciji taj tekst se koristi kao reveal dvorišta pre nego što se prikažu pojedinačne opcije za plavu traku, pepeo i tragove kola.

**Predloženi ARB: `sceneSevenInspectBlueRibbonOutput`**

Plava traka je zakačena za ekser toliko visoko da dete nije moglo slučajno da je ostavi.

Neko ju je skinuo iz kose.

Nežno ili grubo, to ne znaš.

Ali znaš da je ostavljena tamo gde bi majka mogla da je pronađe ako bude dovoljno očajna da traži u blatu.

**Predloženi ARB: `sceneSevenInspectPipeAshOutput`**

Pepeo nije iz ognjišta.

Previše je sitan i siv. Duvan za lulu, jeftin, pomešan sa nečim slatkastim da prekrije vlagu.

Isti miris ima Keleov rukav kada ti je prišao za šankom.

**Predloženi ARB: `sceneSevenInspectCartTracksOutput`**

Tragovi kola nisu duboki kao kod punog tereta.

To znači da su došla teška, otišla lakša.

Ili su došla prazna, pa odvezla nešto što ne zauzima mnogo mesta.

Dete, recimo.

Ili sanduk pun boca.

#### Čvor 2: štala

**Predloženi ARB: `sceneSevenSearchStableOutput`**

Štala miriše na mokru slamu i životinje koje su odavno odvedene ili pojedene.

U uglu, iza polomljenog sedla, vidiš tri kratke ogrebotine u drvetu. Nisu duboke. Dete ih je moglo napraviti kopčom, noktom ili zubom nečega što je nosilo oko vrata.

Ispod ogrebotina je jedna reč, više pritisnuta nego napisana:

MAMA

Slova nisu ravna.

Ali su živa.

**Efekti**

- +EMP
- +AWR
- Potvrđuje da je Mila bila živa u štali posle nestanka.
- U trenutnoj app logici otključava sledeću fazu: pristup ugljari (`coal_shed_unlocked` tek nakon izbora otvaranja/razvaljivanja vrata).

#### Čvor 3: zadnja vrata / zaključana ugljara

Ako igrač ima paklc:

**Predloženi ARB: `sceneSevenUnlockCoalShedWithBobbyPinOutput`**

Paklc uđe u bravu kao igla u staru ranu.

Brava je jeftina, ali nervozna. Neko ju je skoro menjao. Ne da čuva ugalj. Ugalj ne beži.

Treći pritisak na zubac donese tihi klik.

Iza vrata neko zadrži dah.

Ako igrač nema paklc, ali ima krčmaričin ključ:

**Predloženi ARB: `sceneSevenUnlockCoalShedWithTavernKeyOutput`**

Krčmaričin ključ ne ide glatko.

To ti odmah kaže da brava nije njena.

Ipak, stara vrata poznaju staru vlast bolje nego novi metal. Uz dovoljno pritiska, ključ uhvati ivicu mehanizma i otvori ono što nije trebalo da otvori.

Ako igrač nema ništa:

**Predloženi ARB: `sceneSevenForceCoalShedDoorOutput`**

Nasloniš rame na vrata.

Odmah znaš da će biti buke.

Drvo je suvo, ne kao crkvena vrata. Popustiće.

Ali sve u krčmi će čuti kako popušta.

**Efekti**

- Otvara direktni sukob sa bandom.
- Ako HP nije stabilan: -HP small.

### Mila - pronalazak

**Predloženi ARB: `sceneSevenFindMilaExtendedOutput`**

Mila sedi iza džakova uglja, vezana konopcem koji joj je prevelik za zglobove, ali dovoljno čvrst da joj kožu ostavi crvenom.

Ne plače.

To te pogodi više nego da plače.

Deca prestanu da plaču onda kada shvate da zvuk ne menja odrasle.

Kada te vidi, ne pita da li si došao po nju.

Pita:

„Da li mama zna da nisam pobegla?”

To je prvo što joj je važno.

Ne da li će živeti.

Nego da li je majka mislila da je ostavljena namerno.

**Izbori kod Mile**

| **Izbor** | **Efekat** |
|---|---|
| „Zna. Traži te.” | +EMP, Mila stiče poverenje. |
| „Ćuti ako hoćeš da preživiš.” | +CNV/+RUT, Mila sluša, ali se plaši. |
| „Šta si videla?” | +AWR, otkriva boce i čoveka sa čistim čizmama. |
| Odveži je odmah | Human put, ali može izazvati buku. |
| Prvo pogledaj vrata | AWR put, primećuje zasedu. |
| Ostavi je vezanu dok smisliš plan | RUT/pragmatično; Mila gubi poverenje. |

**Predloženi ARB: `sceneSevenAskMilaWhatSheSawOutput`**

„Šta si videla?”

Mila pogleda ka vratima.

Tek kada si siguran da neće odgovoriti, šapne:

„Boce.”

„Kakve boce?”

„One za blagoslov. Ali nisu ih nosili sveštenici.”

Proguta knedlu.

„Jedan čovek je imao čiste čizme. Svi ovde imaju blato. On nije.”

Rečenica ti ostane u glavi.

Ljudi sa čistim čizmama koriste glavno kamenje.

Mara je to rekla.

Ili će tek reći.

Nekako sećanje zna redosled bolje od tebe.

### Rescue putevi

#### Put A: direktna borba

Trenutna app logika: direktna borba protiv cele krčmarske bande je fatalna. Opcija može da postoji kao loš, impulsivan izbor, ali ne sme da bude put kojim MP “pobije sve” i herojski iznese Milu. Bert, Kele i Radan imaju prednost prostora, broja, iskustva i pripremljenosti; ako igrač pokuša frontalni obračun, scena ide na `GameOverView` kroz `sceneSevenBandKillsYouOutput`.

Stari tekst `sceneSevenRescueMilaFightExtendedOutput` ostaje u ARB-u kao raniji/draft rescue tekst, ali nije trenutni uspešan put u aplikaciji.

**Predloženi ARB: `sceneSevenRescueMilaFightExtendedOutput`**

Ne čekaš da se vrata otvore do kraja.

Prvi uđe Kele, sa osmehom već spremnim. Osmeh mu nestane kada mu čelo udari u ivicu police.

Radan dolazi drugi. Za njega nema lepog rešenja. Samo ružno dovoljno brzo. Udarite u džakove, ugalj eksplodira u crn oblak, Mila nestane iza kašlja i prašine.

„Dole!”, vikneš.

Ovog puta dete posluša pre nego što razume.

Bert ostaje na vratima.

Naravno da vođa ostaje tamo gde se može odlučiti da li je borba vredna gubitka.

„Zbog tuđeg deteta?” pita.

Ne odgovaraš.

To je odgovor koji ga najviše vređa.

#### Put B: stealth / paklc

Zahteva bobby pin/road_bobby_pin ili krčmaričinu pomoć.

**Predloženi ARB: `sceneSevenRescueMilaStealthOutput`**

Vrata se otvore bez zvuka dovoljno velikog da postane događaj.

Mila te vidi i odmah stavi obe ruke preko usta.

Pametno dete.

Konopac presečeš polako, vlakno po vlakno, da ne pukne naglo. Napolju Kele priča neku priču o čoveku koji je sam sebi prodao čizme. Svi se smeju.

Taj smeh vas pokriva.

Vodiš Milu iza drva, ispod prozora, kroz prolaz koji ti je krčmarica pokazala prstom po šanku.

Tek kada krčma zatvori vrata za vama, Mila počne da drhti.

#### Put C: prevara

Zahteva CNV/AWR, može i RUT.

**Predloženi ARB: `sceneSevenRescueMilaDeceptionOutput`**

„Kupac je stigao”, kažeš.

Bert te pogleda dovoljno dugo da shvatiš da će te ubiti ako trepneš pogrešno.

„Koji kupac?”

„Čiste čizme. Stojeći kamen. Rekao je da ne plaća robu koju su dirale pijane ruke.”

Kele opsuje.

Radan pogleda u svoje čizme kao da su ga upravo optužile.

Bert ne veruje potpuno.

Ali dovoljno ljudi u sobi zna dovoljno delova priče da laž dobije noge.

„Gde?”

Pokazuješ pogrešan izlaz.

Kada odu da provere, imaš manje od minuta.

Presečeš Mili konopac i šapneš pre nego što potrči:

„Ne idi ka ognjištu. Reci Jani da je krčma izgubljena. Mora da te uzme i beži.”

#### Put D: otkup ili prodaja

Stari “pregovaraj za Milin život” je preširok i moralno nejasan. U app logici sada postoje dve odvojene opcije.

**Implementirani ARB: `sceneSevenPayBandForMilaOutput`**

Ako je MP bio maksimalno štedljiv i lootovao kovčeg kod medveda, može da ponudi praktično sve što nosi: sitan novac, tanak prsten, čudan novčić, rđavi mač i stari oklop. Bert prihvata jer mu se odjednom više isplati da proda problem nego da ga čuva.

**Efekti**

- `mila_ransomed_from_band = true`
- Mila preživljava.
- MP gubi ozbiljan loot.
- Banda ostaje aktivna i može kasnije tražiti još ako Mila progovori.

**Implementirani ARB: `sceneSevenSellMilaToBandOutput`**

Ako MP ide mračnim putem, pregovor nije “daj mi dete živo”, nego “plati me ili ću je ubiti i niko neće imati svedoka”. Bert plaća jer kupuje kontrolu nad grehom.

**Efekti**

- `mila_sold_to_band = true`
- `mila_sold_or_abandoned = true`
- `jana_lied_to_about_mila = true`
- EMP veliki pad, RUT veliki rast.
- Ovo je band/dark ending, ne rescue.

#### Put D2: prevara vodi u Janino skrovište

Ako MP slaže da je kupac stigao, to može da radi kao bekstvo, ali onda nema smisla da se odmah posle toga prodaje Mila Bertu. U tom putu MP mora reći Mili da Jana ne sme da ostane u krčmi. Jana beži sa Milom do svog skrovišta, i tek tamo se razmiruju dugovi.

**Implementirani ARB: `sceneSevenBringMilaToHideoutOutput`**

Skrovište je podrum ispod izgorele bačvarske šupe. Tu reward izbori i intimna grana mogu da se dogode umesto u krčmi.

**Implementirani ARB: `sceneSevenDemandIntimatePaymentHideoutOutput`**

Mračna varijanta “više od novca” se dešava u skrovištu, bez grafičkog opisa i bez Mile kao neposrednog svedoka. Fokus ostaje na ceni, tišini i flešbeku.

**Implementirani ARB: `sceneSevenJanaConsensualHideoutOutput`**

Ako je put neeksploatativan, uzajamna intimna scena se takođe seli u skrovište.

#### Put E: izdaja / ostani uz bandu

Postojeći ARB ima osnovu; proširenje daje dug quest.

### Obavezna odluka posle spasavanja Mile

Kada MP uspešno izvuče Milu iz ugljare, scena ne sme odmah da skoči na reward kod Jane. Spasavanje je fizički uspeh, ali moralni ishod još nije zaključen. Zato trenutna app logika ubacuje fiksni međukorak: šta MP radi sa detetom dok ga niko još nije video sa Janom.

| **Izbor** | **Uslov** | **Efekat** |
|---|---|---|
| Odvedi Milu nazad Jani | `mila_rescued == true`, `mila_returned_to_jana == false` | `mila_returned_to_jana = true`; tek posle ovoga se otvaraju reward izbori kod Jane. |
| Prodaj Milu nazad Bertu | Mila je spasena, ali još nije vraćena Jani; nije dostupno ako je rescue bio laž o kupcu. | `mila_sold_after_rescue = true`, `mila_sold_or_abandoned = true`, `jana_lied_to_about_mila = true`; EMP veliki pad, RUT veliki rast, INF/reputacija pada. |
| Postaraj se da Mila nikome ne kaže | Mila je spasena, ali još nije vraćena Jani; nije dostupno ako je rescue bio laž o kupcu, jer je MP već rekao Mili da pošalje Janu u bekstvo. | `mila_killed_by_player = true`, `mila_sold_or_abandoned = true`, `jana_lied_to_about_mila = true`; ekstreman pad EMP i trajna moralna posledica. |

#### Posle-spasavanja prodaja Bertu

**Implementirani ARB: `sceneSevenSellMilaAfterRescueOutput`**

Ovo nije isto kao band ruta gde MP nikad nije ni pokušao da spasi dete. Ovde je gori pad: MP je već zadobio Milino poverenje, izveo je iz užeta i onda odlučio da je samo promenio cenu.

Jana posle toga može da pita šta se desilo sa Milom. MP se pravi da ne zna: dvorište je bilo prazno, tragovi isprani, noć puna laži. Ovaj izbor treba da ostavi posledicu u naredne dve lokacije: ljudi pamte lice putnika koji je pitao za nestalo dete, pa zatim otišao sa novcem i praznim rukama.

#### Posle-spasavanja ubistvo Mile

**Implementirani ARB: `sceneSevenKillMilaOutput`**

Ovo je najmračnija lična grana, jer MP ne prodaje dete sistemu nego sam uklanja svedoka. Tekst mora ostati ne-grafički. Fokus je na odluci, tišini i tome da Jana dobija laž umesto tela ili istine.

Efekat treba da bude “ultra loša karma”: EMP ekstremno dole, RUT ekstremno gore, reputaciona šteta u naredne dve lokacije, i moguć kasniji flashback ili guilt trigger kada se pomene nestalo dete.

## B.6 Quest ako staneš na stranu bande

### Unlock

Quest se otključava ako:

- MP je pio sa bandom (`band_drank_with == true`),
- MP još nije skupio istražne tragove u dvorištu/štali (`investigationClueCount == 0`),
- Jana/Mila quest je aktivan, ali band quest još nije,
- `low_empathy_band_path_unlocked == true` ili je MP već pokazao da mu banda moralno nije problem: pridružio se ponižavanju krčmarice, pomogao stražaru, pustio Unu da umre, tražio od Jane “više od novca” ili ranije izdao Milu.

U app verziji ovo se ne prikazuje kao “Prihvati Bertov posao”, jer taj tekst zvuči kao da posao već postoji. Prvo se pojavljuje fiksniji izbor `Razgovaraj sa Bertom`; tek posle `sceneSevenBandQuestIntroOutput` igrač vidi konkretne grane: prihvati posao, prihvati da bi ih izdao ili opljačkaj sve.

### Naziv questa: `Čist tovar`

Banda ne traži samo da ćutiš. Ako vidi da si koristan, nudi ti posao.

**Predloženi ARB: `sceneSevenBandQuestIntroOutput`**

Bert ne slavi kada shvati da ćeš pomoći detetu.

To ga čini opasnijim.

Ljudi koji uživaju u zlu često pogreše od uzbuđenja. Bert samo računa.

„Dobro”, kaže. „Onda možda nisi sentimentalan. Možda samo hoćeš da znaš ko plaća bolje.”

Kele ti pruži čašu.

„Imamo posao.”

Radan zatvori vrata krčme ramenom.

Ne naglo.

Samo dovoljno da znaš da je izbor već postao manji.

Bert nastavi:

„Devojčica je videla tovar. Krčmarica ima knjižicu. Jana ima usta. Ti imaš lice čoveka koji je izašao iz sela gde ljudi više ne proveravaju grobove.”

Nagne se bliže.

„Takva lica se plaćaju.”

### Ciljevi quest-a

| **Cilj** | **Opis** | **Moralna cena** |
|---|---|---|
| Ućutkaj Janu | Ubedi je, zaplaši je, plati joj ili je slomi da ne traži Milu. | -EMP, +RUT |
| Uzmi krčmaričinu knjižicu | Ukradi ili uništi evidenciju dugova i nestalih ljudi. | Gubi se dokaz protiv bande. |
| Premesti obeležene boce | Pomeri sanduke sa crkvenim voskom pre dolaska kupca. | Povezuje MP-a sa epidemijskim tragom. |
| Reši se Mile | Predaj je kupcu, pusti bandu da je odvede, ili izdaj bandu u poslednjem trenutku. | Najveća grana. |
| Lažiraj krivicu | Namesti krčmarici ili Jani da su izmislile priču zbog novca. | Dugoročna reputaciona šteta. |

### Grana 1: stvarno staješ uz bandu

**Predloženi ARB: `sceneSevenBandQuestCommitOutput`**

„Šta dobijam?”

Bert se nasmeje prvi put otkako ga znaš.

„Eto. To je pitanje odraslog čoveka.”

Izvadi mali kožni smotuljak: dva srebrnjaka, paklc, komad voska sa crkvenim pečatom i drveni žeton sa urezanim znakom puta.

„Novac za sada. Alat za večeras. I znak da te naši ljudi ne oderu pre nego što pitaju ko si.”

Kele digne čašu.

„Za novog prijatelja.”

Krčmarica na drugom kraju sobe okrene glavu.

Ne vidiš joj lice.

Možda je bolje.

**Efekti**

- +LOOT: `road_bobby_pin`
- +LOOT: band token
- +RUT large
- -EMP medium
- Otključava se band network kasnije u Dolini.
- Jana/Mila quest prelazi u mračnu granu.
- Trenutna app logika ne vraća igrača u generičku sekvencu “pričaj sa Milom, banda prilazi, izvuci se”. Banda je već dovela MP-a do Mile i zna da je tu. Posle ove grane jedini smisleni neposredni izbor je `sceneSevenChoiceHandMilaBuyer`.

### Grana 2: prihvati posao da bi ih izdao

**Predloženi ARB: `sceneSevenBandQuestDoubleAgentOutput`**

Uzimaš čašu.

Ne piješ odmah.

Bert to primeti, ali ne kaže ništa.

„Dobro”, kažeš. „Pokažite mi tovar.”

Kele se nasmeje. Radan izgubi interesovanje. Bert ostane na tebi još jedan trenutak.

Možda zna.

Možda samo dovoljno dugo živi sa izdajnicima da mu svako lice liči na budući problem.

Ali vrata se otvore.

A iza vrata je put do Mile.

**Implementirani ARB: `sceneSevenDoubleAgentRescueMilaOutput`**

Dovedu te do Mile zato što misle da si već kupljen.

Samo zato ovo uopšte može da uspe.

Bert se okrene ka sanducima. Kele gleda tvoje ruke, ne dete. Radan čuva vrata jer je čuvanje vrata onaj deo razmišljanja koji razume.

Izdaju napraviš tako da liči na poslušnost: podigneš jednu obeleženu bocu, pustiš je da sklizne, i dok Kele psuje zbog prosutog, presečeš Mili konopac iza reda džakova.

„Bočna kapija”, šapneš. „Ne ognjište. Ne glavna soba. Trči kad se pomerim.”

Onda se pomeriš.

Ne herojski. Ne čisto. Samo dovoljno rano da njihov plan zakasni za jedan dah.

**Efekti**

- +CNV medium
- `band_infiltration_active = true`
- Ako uspeš: specifičan double-agent rescue, bez generičkog “banda prilazi” čvora.
- Ako fail: banda te ubija ili teško ranjava.

### Grana 3: izdaj i Janu i bandu

**Predloženi ARB: `sceneSevenRobEveryoneOutput`**

U haosu je najlakše biti principijelan čovek.

Drugi najlakši izbor je biti brži od svih.

Uzimaš bandin smotuljak. Uzimaš krčmaričinu knjižicu. Iz ugljare uzimaš ono što zvecka i ono što otvara brave.

Milu ostavljaš tamo gde je još diše.

Janu ostavljaš tamo gde još veruje da neko može da se vrati.

Bert će misliti da ga je izdala krčmarica. Krčmarica će misliti da je Jana progovorila. Jana će znati samo da se vrata nisu otvorila.

Dok izlaziš na zadnji put, shvataš da ti je torba teža.

A ti lakši.

To je znak da si izgubio nešto što nije imalo težinu.

**Efekti**

- +RUT very large
- -EMP very large
- +LOOT: novac, paklc, možda dokument.
- Mila ostaje izgubljena / kasnije mrtva.
- Dugoročno: Jana ili krčmarica mogu poslati nekoga za tobom ako prežive.

### Grana 4: predaja Mile kupcu

Ovo je najtamniji put i treba ga koristiti pažljivo. Ne opisivati eksploataciju deteta. Fokus je na moralnom užasu odluke, ne na senzacionalizmu.

**Predloženi ARB: `sceneSevenHandMilaToBuyerOutput`**

Kupac ne izgleda kao čudovište.

To je najgore.

Čizme su mu čiste. Nokti uredni. Kaput suv iako kiša još pada po krovu ugljare. Kada pogleda Milu, ne pogleda dete.

Pogleda problem koji menja vlasnika.

Bert primi novac.

Kele ne priča.

Radan drži vrata.

Mila te gleda samo jednom.

Ne moli.

Već je naučila da molbe traže ljude, a u ovoj sobi ih nema dovoljno.

Kupac kaže:

„Pametno. Svedoci su skupi dok su živi.”

Tada shvatiš da nikada nećeš znati da li je to bila pohvala ili pretnja.

**Efekti**

- +RUT extreme
- -EMP extreme
- +money large
- `mila_sold_or_abandoned = true`
- Jana quest trajno korumpiran.
- Kasniji flešbek može biti o “deci koju su vodili čisti ljudi”.

## B.7 Razgovor sa krčmaricom ako si pomogao bandi da je ponižava

Ako je MP ponizio krčmaricu, ona ne sme samo “oprostiti” jer quest treba da postoji. Može dati quest, ali iz pozicije mržnje i ucene.

**Predloženi ARB: `sceneSevenTavernkeeperAfterHumiliationOutput`**

Krčmarica te pogleda tek kada muškarci odu dovoljno daleko da mogu da se prave da nisu slušali.

„Treba ti soba?” pita.

Glas joj je ravan.

„Informacija.”

„Onda si već platio pogrešnim ljudima.”

Okrene se da ode, pa stane.

„Ali možda si baš zato koristan.”

Pogleda Janu u crvenom šalu, zatim zadnja vrata.

„Njeno dete je videlo nešto. Banda hoće da nestane. Ja hoću da znam šta je videlo pre nego što ga prodaju, zakopaju ili vrate dovoljno uplašeno da ćuti.”

„Zašto bih ti pomogao?”

„Ne bi meni.”

Njene oči se najzad vrate na tvoje.

„Pomogao bi sebi da saznaš zašto ljudi sa crkvenim voskom plaćaju drumskim psima.”

**Efekti**

- Quest se otvara bez poverenja.
- Krčmarica ne daje pomoć besplatno.
- Može tražiti da MP prvo vrati ukradene novčiće ili javno ponizi Kelea.
- Ako MP uspe: ona ostaje hladna, ali korisna.

## B.8 Zamena / proširenje scene “Traži više od novca” - tetovaža, flešbek i post-nut clarity

Ovaj deo ostaje **mračan, odrasli i ne-grafički**. Ne opisuje eksplicitno seksualni čin. Fokus je na moralnoj ceni, tetovaži, flešbeku i psihološkoj jasnoći posle telesnog čina. Jana je odrasla osoba, ali put “traži više od novca” treba da bude jasno prikazan kao ružan i moralno skup, pogotovo ako je motiv ucena/dug.

### Varijanta A: mračni RUT put - traži intimnu naplatu

**Predloženi ARB: `sceneSevenDemandIntimatePaymentExpandedOutput`**

Pustiš da srebro ostane između vas.

„Više od novca.”

Jana se ukoči.

Nije iznenađena.

To je gore.

Iznenađenje bi značilo da svet još nije uspeo da joj objasni sve načine na koje pomoć postaje dug. Ovako samo spusti pogled na Milu, koja je zaspala sklupčana pored ognjišta, jednom rukom stežući Janin šal kao da je konopac nazad iz noćne more.

„Kad ona zaspi dublje”, kaže Jana.

U tome nema poziva.

Samo zatvaranje unutrašnjih vrata.

Kasnije, soba iznad krčme miriše na dim, mokru vunu i jeftin sapun. Sveća gori nisko, pa se senke pomeraju preko zidova kao ljudi koji ne žele da budu viđeni. Jana skida crveni šal poslednji, ne zato što joj treba, nego zato što je jedini deo nje koji još liči na izbor.

Ne govori mnogo.

Ni ti.

Postoje trenuci kada telo pokušava da bude glasnije od savesti. Toplina, blizina, dah koji se lomi o vrat, prsti koji traže oslonac u nečemu što nije nežnost. Sve je stvarno, i baš zato ne uspeva da postane uteha.

Nežnost ne dolazi. Ne na način na koji bi mogla da spase bilo šta. Dolazi samo ritam, sve brži i sve tvrđi, kao da oboje pokušavate da pobegnete iz sopstvene kože i nalazite samo tuđu.

Onda, u trenutku kada telo hoće da potopi misao, vidiš znak.

Visoko na njenom kuku, napola skriven starim ožiljkom i ivicom tkanine: krug presečen tankom linijom.

Nije ukras.

Nije slučajnost.

Svet se izoštri tako naglo da ti se želudac okrene.

Fizički nadražaj i psihički udar sudare se u istoj milisekundi. Telo ti se zgrči u brutalnom spazmu, ali um ne ode za njim. Um ostane zakucan za znak.

U tačno onom trenutku kada provaljena brana zaborava puca i hladna sećanja počinju nasilno da ti se ubrizgavaju u svest, tvoje telo odgovara sopstvenom provalom — slepom, životinjskom, ponižavajuće živom.

Dve erupcije u istom dahu – dok ti u glavi odzvanja jeziva zakletva tvog reda, ti se grčevito prazniš u njenom mesu, razapet između apsolutnog terora i sirove ekstaze.

Flešbek ne dođe kao slika.

Dođe kao komanda.

Crveni šal na podu.

Pepeo u plitkoj činiji.

Ženski glas, mlađi od Janinog, ali sa istim umorom u kostima:

„Ne odgovaraj kada šapuće.”

Tvoja ruka crta presečeni krug u pepelu. Ne kao neko ko uči znak. Kao neko ko ga ponavlja po hiljaditi put.

Druga ruka - nije tvoja, ili jeste - zatvara ti šaku preko pepela.

„Ako se setiš pre vremena, vratiće te nazad.”

Onda sećanje pukne.

Soba se vrati.

Jana te gleda bez pitanja. To je najgore od svega. Ne zato što ne vidi da si se promenio, nego zato što je naučila da muškarci često donesu svoje duhove u njen krevet i ostave ih njoj da ćuti pored njih.

Posle svega, jasnoća dođe hladna.

Ne kao krivica. Krivica je previše ljudska.

Ovo je praznina u kojoj odjednom vidiš red stvari: znak na ključu, znak na tkanini kod pećine, znak na njenoj koži. Neko nije samo prolazio kroz ova mesta. Neko ih je obeležavao ljudima.

A ti si možda bio jedan od njih.

Jana navuče šal nazad preko ramena.

„Videla sam taj izraz i ranije”, kaže.

„Gde?”

„Na ljudima koji shvate da nisu prvi put uradili nešto što mrze.”

**Efekti**

- +AWR large
- +RUT medium/large
- -EMP medium
- `jana_tattoo_seen = true`
- `jana_flashback_unlocked = true`
- Jana ne stiče poverenje; odnos je hladan ili trajno oštećen.
- Otključava kasnije pitanje: zašto Jana ima znak presečenog kruga?
- Ako je Mila spasena bez traženja nagrade pre toga, ova opcija treba da deluje kao namerni pad igrača, ne kao “nagrada”.

### Varijanta B: manje mračna, uslovno uzajamna bliskost

Ovo postoji samo ako:
- MP je spasao Milu;
- odbio novac;
- nije ponižavao Janu;
- nije pomagao bandi;
- EMP je visok;
- Jana sama otvara razgovor kasnije, ne kao dug.

**Predloženi ARB: `sceneSevenJanaConsensualIntimacyOutput`**

Ne tražiš ništa.

Zato te Jana kasnije pronađe dok krčma spava.

„Ne mogu da zaspim”, kaže.

„Ni ja.”

„Nisam pitala za pomoć.”

„Znam.”

Stoji na vratima dovoljno dugo da oboje možete da promenite smisao trenutka. Kada uđe, ne zatvara vrata odmah. To uradi tek kada vidi da se ne pomeraš prema njoj kao čovek koji misli da mu se nešto duguje.

Bliskost koja dođe posle nije čista.

Ništa večeras nije čisto.

Ali nije računica. Nije nagrada. Nije cena za dete koje diše ispod ćebeta u susednoj sobi. To je dvoje odraslih ljudi koji na kratko pokušavaju da ne budu samo ono što im je svet uradio.

Kasnije, dok sveća pada niže, vidiš znak na njenom kuku.

Krug presečen linijom.

Dah ti stane.

Jana to oseti.

„Znaš ga”, kaže.

Ne pita.

Flešbek se otvori mekše nego prošli put, ali dublje.

Crveni šal. Pepeo. Glas koji govori da se na šapat ne odgovara. Tvoja ruka crta znak, pa ga briše pre nego što neko uđe.

Kada se vratiš u sobu, Jana sedi pored tebe i gleda u pod.

„Nisam ga birala”, kaže.

„Ko ti ga je dao?”

„Ljudi koji su mislili da telo lakše pamti od jezika.”

**Efekti**

- +AWR large
- +EMP small ili neutral
- Jana može postati informator o ljudima sa presečenim krugom.
- Otključava se neeksploatativni lore put.
- Ne koristiti ako je MP prethodno tražio “više od novca”.

## B.9 Novi završeci Jana/Mila questa

**Wrap-up pravilo:** Posle svakog ne-smrtnog završetka Scene 7 igrač mora dobiti izlaz ka sledećoj lokaciji. Trenutna implementacija koristi postojeći travel ekran: izbor `mpTravelChoiceValley` vodi na `mpTravelRoute`, upisuje `mpTravelValleyOutput` u istoriju i postavlja `mpTravelDestinationChosen = true`. Ovo važi za odbijanje Janinog questa, za dobre reward ishode, za band quest, kao i za mračne ishode u kojima MP proda ili ubije Milu i zatim laže Janu da ne zna šta se desilo. Krčma se uvek zatvara pre puta ka Dolini.

### Ending 1: Mila spasena, novac odbijen, krčmarica pomognuta

**Predloženi ARB: `sceneSevenBestMilaEndingOutput`**

Mila zaspi sa licem u Janinom krilu.

Jana ne spava.

Krčmarica spusti činiju supe na sto bez reči, zatim još jednu ispred tebe. To je prva stvar u ovoj krčmi koju ti niko nije naplatio.

„Bert neće zaboraviti”, kaže ona.

„Ni ja.”

„Dobro. Onda ste isti u jednoj korisnoj stvari.”

Jana pogleda knjižicu dugova, plavu traku i dete koje diše.

„Šta sad?”

Krčmarica zaključa vrata.

„Sad čekamo da ljudi koji misle da poseduju put shvate da put ima i drugu stranu.”

**Efekti**

- +EMP large
- +INF seed
- Krčmarica i Jana mogu postati saveznice.
- Otključava se kasniji quest protiv mreže obeleženih boca.

### Ending 2: Mila spasena, ali banda ostaje

**Predloženi ARB: `sceneSevenMilaSavedBandSurvivesOutput`**

Mila je živa.

To je dovoljno za Janu.

Nije dovoljno za sobu.

Bert više nije za šankom. Keleov smeh je nestao iz krčme. Radanova stolica ostala je prevrnuta, kao obećanje da će se neko vratiti da je ispravi tuđom glavom.

Krčmarica ne kaže da si uradio pravu stvar.

Kaže:

„Zaključaj vrata kad spavaš.”

U ovakvom mestu to je skoro isto.

**Napomena za pragmatični reward put:** Ako MP vrati Milu i uzme novac, trenutna app verzija prikazuje `sceneSevenReturnChildTakeRewardOutput`, zatim dodaje opšti završni tekst `sceneSevenMilaSavedBandSurvivesOutput`, da i ovaj ishod ima posledicu u sobi pre odlaska ka Dolini.

### Ending 3: Mila živa, ali MP je ucenio Janu

**Predloženi ARB: `sceneSevenMilaReturnedCorruptRewardOutput`**

Mila spava.

Jana ne.

Novac je i dalje na stolu, netaknut. Izgleda sitno u poređenju sa onim što si tražio umesto njega.

„Ljudi vole da misle da se zlo prepoznaje”, kaže Jana tiho. „Rogovi. Smrad. Crne oči.”

Pogleda te.

„Lakše bi bilo da je tako.”

Ne odgovaraš.

Nema odgovora koji ne traži da budeš bolji nego što si bio.

### Ending 4: MP se pridružio bandi

**Predloženi ARB: `sceneSevenBandEndingOutput`**

Krčma ostane iza tebe osvetljena i mala.

U torbi imaš novac. U rukavu paklc. U džepu žeton puta.

Iza jednog zida Jana uči kako zvuči tišina posle poslednje nade.

Iza drugog, krčmarica broji šta joj je ostalo od mesta koje je nekad bilo njeno.

Bert hoda pored tebe kao čovek koji ne žuri jer zna da će put čekati.

„Prvo pravilo”, kaže. „Ne nosi tuđu krivicu ako možeš nekome da je prodaš.”

Kele se nasmeje.

Ti ne.

Još uvek.

**Efekti**

- +RUT large
- Band network opens.
- Jana/Mila humanitarian path closes.
- Later guilt/AWR event possible if MP finds child-related evidence.

## B.10 Predloženi novi ARB key spisak

Ovo nije kompletna lokalizacija, nego radni spisak za budući `app_sr.arb`.

| **Predloženi key** | **Namena** |
|---|---|
| `sceneSixSecondBearEncounterOutput` | Drugi susret sa medvedom nakon pećine. |
| `sceneSixChoiceKillBear` | Izbor: pokušaj ubistva medveda. |
| `sceneSixKillBearSuccessOutput` | Uspešan ekstremni kill. |
| `sceneSixKillBearFailInjuredOutput` | Neuspeh bez game over-a. |
| `sceneSixKillBearDeathOutput` | Neuspeh sa smrću. |
| `sceneSixUseArmorAsBaitOutput` | Alternativno žrtvovanje oklopa. |
| `sceneSevenTalkToBertOutput` | Razgovor sa vođom bande. |
| `sceneSevenBandAmbushOutput` | Banda okružuje MP-a. |
| `sceneSevenLetBandSearchYouOutput` | Pljačka i pretres. |
| `sceneSevenKnifeTruthOutput` | MP kaže da je našao nož kod mrtvog. |
| `sceneSevenShowLetterToBandOutput` | Pismo kao dokaz. |
| `sceneSevenLieBoughtKnifeOutput` | Laž o poreklu noža. |
| `sceneSevenClaimKilledFriendOutput` | Provokacija da je MP ubio njihovog prijatelja. |
| `sceneSevenShowStrangeKeyToBandOutput` | Tihi ključ kao zastrašivanje. |
| `sceneSevenBandKillsYouOutput` | Game over od bande. |
| `sceneSevenStealBandBobbyPinOutput` | Krađa paklca od Kelea. |
| `sceneSevenWinBobbyPinGamblingOutput` | Dobijanje paklca na kocki. |
| `useRoadBobbyPinOutput` | Generički tekst za upotrebu alternativnog paklca. |
| `sceneSevenJanaExtendedIntroOutput` | Proširen Janin uvod. |
| `sceneSevenAskJanaLastSeenOutput` | Jana opisuje kada je poslednji put videla Milu. |
| `sceneSevenAskJanaHiddenTruthOutput` | Jana otkriva da je Mila videla boce. |
| `sceneSevenTalkToTavernkeeperHelpedOutput` | Krčmarica pomaže ako si je branio. |
| `sceneSevenTavernkeeperBiggerQuestIntroOutput` | Veći quest krčmarice. |
| `sceneSevenInspectBlueRibbonOutput` | Plava traka kao trag. |
| `sceneSevenInspectPipeAshOutput` | Duvan povezuje Kelea. |
| `sceneSevenInspectCartTracksOutput` | Tragovi kola. |
| `sceneSevenSearchStableOutput` | Štala i Milin trag. |
| `sceneSevenUnlockCoalShedWithBobbyPinOutput` | Stealth otvaranje ugljare. |
| `sceneSevenUnlockCoalShedWithTavernKeyOutput` | Otvaranje krčmaričinim ključem. |
| `sceneSevenForceCoalShedDoorOutput` | Bučno razvaljivanje vrata. |
| `sceneSevenFindMilaExtendedOutput` | Proširen pronalazak Mile. |
| `sceneSevenAskMilaWhatSheSawOutput` | Mila govori o bocama i čistim čizmama. |
| `sceneSevenRescueMilaFightExtendedOutput` | Stari/draft borbeni rescue tekst; trenutna app logika frontalnu borbu sa bandom tretira kao fatalnu. |
| `sceneSevenRescueMilaStealthOutput` | Stealth rescue. |
| `sceneSevenRescueMilaDeceptionOutput` | Rescue prevarom. |
| `sceneSevenChoicePayBandForMila` | Otkup Mile kompletnim vrednim lootom. |
| `sceneSevenPayBandForMilaOutput` | Banda prihvata loot i pušta Milu. |
| `sceneSevenChoiceSellMilaToBand` | Mračan pregovor: prodaj Milu Bertu. |
| `sceneSevenSellMilaToBandOutput` | MP preti da će ubiti svedoka i prodaje kontrolu Bertu. |
| `sceneSevenChoiceBringMilaToJana` | Posle rescue-a: odvedi Milu nazad Jani. |
| `sceneSevenBringMilaToJanaOutput` | Međukorak pre reward izbora kod Jane. |
| `sceneSevenBringMilaToHideoutOutput` | Posle deception rescue-a Jana mora da beži sa Milom u skrovište. |
| `sceneSevenChoiceSellMilaAfterRescue` | Posle rescue-a: prodaj Milu nazad Bertu. |
| `sceneSevenSellMilaAfterRescueOutput` | MP menja cenu, dobija novac i laže Janu. |
| `sceneSevenChoiceKillMila` | Posle rescue-a: ukloni Milu kao svedoka. |
| `sceneSevenKillMilaOutput` | Najmračniji ne-grafički ishod sa reputacionom posledicom. |
| `sceneSevenBandQuestIntroOutput` | Quest ako staneš uz bandu. |
| `sceneSevenBandQuestCommitOutput` | Prava band ruta. |
| `sceneSevenBandQuestDoubleAgentOutput` | Double-agent ruta. |
| `sceneSevenChoiceDoubleAgentRescueMila` | Poseban izbor za izdaju bande iznutra. |
| `sceneSevenDoubleAgentRescueMilaOutput` | Rescue iz band-job grane bez generičkog prilaska bande. |
| `sceneSevenRobEveryoneOutput` | Izdaja svih. |
| `sceneSevenHandMilaToBuyerOutput` | Najmračniji band ending. |
| `sceneSevenTavernkeeperAfterHumiliationOutput` | Krčmarica posle poniženja. |
| `sceneSevenDemandIntimatePaymentExpandedOutput` | Mračna ne-grafička intimna scena sa tetovažom. |
| `sceneSevenDemandIntimatePaymentHideoutOutput` | Mračna ne-grafička intimna scena u Janinom skrovištu. |
| `sceneSevenJanaConsensualIntimacyOutput` | Uslovno uzajamna, neeksploatativna varijanta. |
| `sceneSevenJanaConsensualHideoutOutput` | Uslovno uzajamna varijanta u Janinom skrovištu. |
| `sceneSevenBestMilaEndingOutput` | Najbolji Jana/Mila ending. |
| `sceneSevenMilaSavedBandSurvivesOutput` | Mila spasena, banda preživela. |
| `sceneSevenMilaReturnedCorruptRewardOutput` | Mila vraćena, ali MP ucenjuje Janu. |
| `sceneSevenBandEndingOutput` | MP izlazi kao bandin saveznik. |


# Dodatak A - Snapshot postojećih ARB narativnih ključeva

Trenutni broj MP story ključeva u `app_sr.arb`: 465 za opseg `introScene` + `sceneOne`–`sceneEight`, uključujući 86 implementiranih `sceneEight` ključeva.

Ovaj dodatak je snapshot stanja lokalizacije, ne zaključavanje dizajna. Deo ranijih “predloženih” ključeva iz Dodatka B sada je implementiran u ARB fajlovima i u app logici, naročito za Scenu 6 i Scenu 7.

| **Prefix** | **Ukupno u app_sr.arb** |
|------------|-------------------------|
| introScene | 3                       |
| sceneOne   | 29                      |
| sceneTwo   | 15                      |
| sceneThree | 19                      |
| sceneFour  | 21                      |
| sceneFive  | 81                      |
| sceneSix   | 78                      |
| sceneSeven | 133                     |
