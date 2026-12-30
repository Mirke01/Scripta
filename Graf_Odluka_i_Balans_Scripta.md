# Scripta — Vizuelni Graf Odluka i Balans Igre

Ovaj fajl služi za:
1. **Vizuelno praćenje toka priče** — gde svaka odluka vodi, koje grane otvara ili zatvara i kakve posledice ostavlja.
2. **Kontrolu balansa i kvaliteta igre** — jasan pregled da li je poglavlje previše lako, previše kažnjavajuće (previše *Game Over* ishoda), previše linearno ili dobro izbalansirano.

> **Kako gledati graf u VS Code-u ili na GitHub-u**:
> Mermaid blokovi ispod automatski se iscrtavaju kao vizuelni dijagrami na GitHub-u, kao i u VS Code Markdown Preview-u (`Ctrl+Shift+V` uz ekstenziju *Markdown Preview Mermaid Support*).

---

## 1. Legenda čvorova i grana

| Boja / Tip čvora | Značenje u dizajnu igre |
| :--- | :--- |
| **Zeleno (`optimal`)** | Nagrađujući ishod — igrač je povezao tragove, mudro procenio situaciju ili ostvario čist napredak. |
| **Ćilibar (`tradeoff`)** | Moralna siva zona / kompromis — napredak uz plaćenu cenu (resurs, reputacija, sumnja, unutrašnji nemir). |
| **Crveno (`danger`)** | Teška posledica — ozbiljna rana, gubitak saveznika, razotkrivanje ili ulazak u znatno težu granu. |
| **Tamnocrveno (`gameOver`)** | Smrt / potpuni neuspeh misije (*Game Over*). |
| **Ljubičasto (`memory`)** | Prelomni narativni čvor — okidač sećanja (MP), filozofski prelom (Valerija) ili trag tajne organizacije. |
| **Sivo (`hub`)** | Neutralna početna scena / checkpoint kroz koji prolazi glavni tok. |

---

## 2. Pregled Balansa po Poglavljima (Indikator težine i zanimljivosti)

*Ova tabela se ažurira nakon dodavanja svake nove scene/odluke. Cilj: izbeći „lažne izbore” i održati zdravu razmeru između kompromisa, nagrada za pažljivo čitanje i smrtonosnih grešaka.*

| Poglavlje | Kampanja | Ukupno odluka | Optimalni ishodi | Kompromisi (Siva zona) | Teške posledice | Game Over grane | Okidači sećanja / Prelomi | Status balansa |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **Chapter 1** | Princeza Valerija | 0 | 0 | 0 | 0 | 0 | 0 | *Čeka definisanje mehanika i scena* |
| **Chapter 1** | Muški protagonista | 0 | 0 | 0 | 0 | 0 | 0 | *Čeka definisanje mehanika i scena* |
| **Chapter 2** | Oba lika | 0 | 0 | 0 | 0 | 0 | 0 | *Nije započeto* |
| **Chapter 3** | Oba lika | 0 | 0 | 0 | 0 | 0 | 0 | *Nije započeto* |
| **Chapter 4** | Oba lika | 0 | 0 | 0 | 0 | 0 | 0 | *Nije započeto* |
| **Chapter 5** | Oba lika | 0 | 0 | 0 | 0 | 0 | 0 | *Nije započeto* |

---

## 3. Graf Odluka — Chapter 1: Princeza Valerija

```mermaid
flowchart TD
    classDef hub fill:#1E1915,stroke:#C59B6D,stroke-width:2px,color:#F2E3C6
    classDef optimal fill:#133321,stroke:#3FA36C,stroke-width:2px,color:#E6F7ED
    classDef tradeoff fill:#3B260E,stroke:#E8771A,stroke-width:2px,color:#FFEAD5
    classDef danger fill:#3D1414,stroke:#D94848,stroke-width:2px,color:#FFE3E3
    classDef gameOver fill:#1F0505,stroke:#FF2E2E,stroke-width:3px,color:#FF9E9E
    classDef memory fill:#2A173B,stroke:#9D65D6,stroke-width:2px,color:#F0E4FF

    V_START(["CH1 Start: Princeza Valerija"]):::hub
    V_TBD["[ Prazan graf — ovde upisujemo svaku odluku, uslov i rezultat ]"]:::tradeoff

    V_START -.-> V_TBD
```

---

## 4. Graf Odluka — Chapter 1: Muški Protagonista (Čovek bez sećanja)

```mermaid
flowchart TD
    classDef hub fill:#1E1915,stroke:#C59B6D,stroke-width:2px,color:#F2E3C6
    classDef optimal fill:#133321,stroke:#3FA36C,stroke-width:2px,color:#E6F7ED
    classDef tradeoff fill:#3B260E,stroke:#E8771A,stroke-width:2px,color:#FFEAD5
    classDef danger fill:#3D1414,stroke:#D94848,stroke-width:2px,color:#FFE3E3
    classDef gameOver fill:#1F0505,stroke:#FF2E2E,stroke-width:3px,color:#FF9E9E
    classDef memory fill:#2A173B,stroke:#9D65D6,stroke-width:2px,color:#F0E4FF

    M_START(["CH1 Start: Podrum crkve (Bez sećanja)"]):::hub
    M_TBD["[ Prazan graf — ovde upisujemo svaku odluku, okidač sećanja i rezultat ]"]:::memory

    M_START -.-> M_TBD
```

---

## 5. Detaljni Registar Odluka i Rezultata (Po scenama)

*Ovde beležimo konkretne brojčane/narativne efekte svake odluke čim definišemo mehanike u `Mehanike_Igrice_Scripta.md`.*

- *(Trenutno prazno — spremno za unos prvih scena Chaptera 1)*
