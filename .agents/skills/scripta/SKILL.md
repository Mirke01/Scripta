---
name: scripta
description: "Scripta: mracni srednjovekovni text-based RPG sa filozofskim i dark elementima, dve paralelne kampanje (Princeza Valerija i muski protagonista bez secanja), izbori i posledice, Firebase Auth/Firestore i arhitektura projekta."
---

# Scripta — Master Project Skill

Ovaj skill čuva kompletan kontekst, arhitekturu, narativne kanone i trenutni napredak na igri **Scripta** kako bi razvoj između sesija bio potpuno kontinuiran.

---

## 1. Status Projekta i Istorijat Sesija

- **30.12.2026 — Reformulacija projekta za MVP (Kretanje gotovo od nule)**:
  - Korisnik je prethodno uspešno objavio **Ancient Ludo** (*Čoveče ne ljuti se*, više produkcionih verzija) i **Ancient Sudoku** (v1.0.0 u zatvorenom testiranju), a sada fokus prebacuje na znatno ambiciozniji projekat **Scripta**.
  - Postojeći kod u repozitorijumu sadrži rane iteracije MP poglavlja 1 (`introScene` + `sceneOne`–`sceneEight`) i skicu FP poglavlja 1 (`fp_oppening_scene_view`, `fp_tutorial_view`, `fp_base_view`), **ali se igra konceptualno i mehanički preformuliše gotovo od nule**.
  - Uspostavljena su **4 ključna upravljačka fajla u korenu projekta**:
    1. `Trazena_Unapredjenja_Scripta.txt` — korisnikov backlog ideja, izmena i bagova.
    2. `Plan_Price_i_Checkpointi_Scripta.md` — glavni plan checkpointa za svih 5 poglavlja (trenutno fokus isključivo na Chapter 1) i detaljna biblija priče za oba protagoniste.
    3. `Graf_Odluka_i_Balans_Scripta.md` — vizuelni Mermaid graf svih odluka i njihovih posledica + tabela balansa težine igre.
    4. `Mehanike_Igrice_Scripta.md` — centralni dokument za mehanike igre koje se osmišljavaju od nule i kojih se čvrsto pridržavamo kroz prvih 5 poglavlja.
  - **Autentifikacija**: nadograđen `AuthService` / `FirebaseAuthProvider` sa **Google Sign-In** podrškom (Web popup + Android/iOS `google_sign_in`), **Email/Lozinka** prijavom i registracijom, resetom zaboravljene lozinke i trajnom sesijom (`Persistence.LOCAL` + tihi oporavak sesije). Korisnik je izabrao **Predlog 2 — „Oltar u Kripti”** (filmski dark-RPG stil sa česticama žara, dimljenim opsidijan panelom i Google prijavom na samom vrhu), koji je implementiran u `CryptAltarAuthLayout`, `LoginView` i `RegisterView`.
  - **Potvrđene dizajnerske odluke korisnika (30.12.2026)**:
    - **Struktura kampanja**: Dve odvojene kampanje (Valerija i MP) koje su u **Chapteru 1 potpuno nezavisne** (igrač bira koga igra i kojim redosledom), ali u kasnijim poglavljima postaju **međusobno isprepletane** (Valerijine odluke utiču na MP kampanju + uvodimo zaključavanje kasnijih poglavlja dok se ne pređe odgovarajuće poglavlje drugog lika).
    - **Odnos prema postojećem MP kodu**: Zadržava se veći deo dosadašnjih MP scena 1–8 (`introScene` + `sceneOne`–`sceneEight`) i prilagođava novim mehanikama.
    - **Valerijin koren u Chapteru 1**: Ključna figura njenog detinjstva je stariji mentor (deda / stric / prastric) od kog je još kao dete usvojila filozofiju o slobodi, ljudskom potencijalu, važnosti stvaralaštva i odbojnost prema crkvi i dogmi.

---

## 2. Žanr, Ton i Vizuelni Identitet

- **Žanr**: Text-based RPG vođen izborima (*choices-driven*), sa dubokom pričom, srednjovekovnim (*medieval*) ambijentom, mračnim (*dark low-fantasy / grim*) tonovima i snažnim filozofskim podtekstom.
- **Vizuelni identitet (prema `assets/images/scripta_logo.png`)**:
  - **Pozadina**: Duboki opsidijan i ugalj (`#070504`, `#0D0A08`, `#14100C`).
  - **Akcenti**: Užareni bakar, plameni ćilibar i staro zlato (`#E8771A`, `#D96814`, `#FFAB40`).
  - **Tekst**: Topli pergament / kost (`#F2E3C6`, `#D8C7A8`) za maksimalnu čitljivost dugih narativnih pasusa.
  - **Simbolika logotipa**: Gotsko slovo **S** u ritualnom kompas-krugu, sa **mačem** na levoj i **plamenom** na desnoj strani.

---

## 3. Kanonska Priča i Stroga Pravila Naracije (Spoiler Gates)

### Dva igriva karaktera (Playable Characters)
1. **Princeza Valerija**:
   - Odrasta u krutom srednjovekovnom feudalnom sistemu koji od nje zahteva poslušnost, odgovornost i tradicionalnu ulogu princeze.
   - U sebi gaji **filozofiju radikalne slobode** (inspirisana Ničeovom filozofijom samoprevazilaženja i odbacivanja nametnutog morala + politički radikalizam) i nastoji da pokida lance tradicionalizma.
2. **Muški protagonista (Čovek bez sećanja)**:
   - Budi se na početku igre u zaključanom podrumu crkve potpuno bez sećanja.
   - **Skrivena istina**: On je operativac/atentator tajne organizacije čiji se agenti pre odlaska na misiju dobrovoljno podvrgavaju **ritualu zaborava**, kako u slučaju hvatanja ne bi mogli da odaju organizaciju.
   - Kroz igru mu se, na osnovu specifičnih događaja i donetih odluka (*choices-driven* okidači), vraćaju segmenti sećanja sve dok ne sklopi sliku da je njegova misija **atentat na princezu Valeriju** (pri čemu dalji postupci zavise od odluka igrača).

### Tajna organizacija
- Ideološki srodna (ali ne identična) templarima iz *Assassin's Creed* serijala: po svaku cenu žele da održe **mir, stabilnost i red** u kraljevstvu.
- Koriste agente za eliminaciju političkih protivnika i ideoloških pretnji njihovoj viziji poretka — glavna meta im je princeza Valerija (tačan okidač/razlog dogovara se kroz razvoj priče).

### STROGA PRAVILA OTKRIVANJA (OBAVEZNO POŠTOVATI)
- **Zabrana ranog otkrivanja organizacije**: Igraču se **ne sme** prerano otkriti postojanje, ime ni struktura tajne organizacije.
- **Zabrana ranog otkrivanja uzroka amnezije**: Igrač na početku **ne sme** znati zašto je muški protagonista izgubio pamćenje niti da je prošao kroz ritual zaborava — sve se otkriva postepeno kroz fragmente i odluke.

---

## 4. Tehnička Arhitektura i Fajlovi

- **Framework**: Flutter (Dart SDK `^3.11.4`), Web + Android podrška.
- **Lokalizacija**: Flutter `gen-l10n` (`lib/l10n/app_sr.arb`, `app_en.arb`, `app_es.arb`).
- **Cloud i servisi**:
  - Firebase projekat: `scripta-development` (`lib/firebase_options.dart`, Android paket `com.scripta.scripta`).
  - Napomena za Android Google Sign-In: `android/app/google-services.json` trenutno ima prazan `oauth_client: []`; pre Android Google prijave na uređaju potrebno je dodati SHA-1/SHA-256 otisak u Firebase Console i preuzeti osvežen `google-services.json`.
  - AdMob: `google_mobile_ads` integrisan u projekat.
- **Pravilo za stare fajlove**: `MP_prica_sa_app_sr.md` i postojeće scene u `lib/views/mp_chapter1_views/` i `lib/views/fp_chapter1_views/` predstavljaju raniju verziju pre reformulacije. Ne tretirati ih kao kanon tamo gde odstupaju od `Plan_Price_i_Checkpointi_Scripta.md` i `Mehanike_Igrice_Scripta.md`.
