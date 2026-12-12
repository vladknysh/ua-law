# Who gets each hryvnia: the Budget Code's splits of taxes and fees

`UaLaw/Rules/BudgetShares.lean` encodes every percentage split the Budget Code (Бюджетний кодекс, 2456-17, archive
edition 01.01.2026) makes of one revenue source between the state budget (ст. 29: general fund ч. 2, special fund
ч. 3) and local budgets: the general funds of hromadas and the City of Kyiv (ст. 64) and of oblasts (ст. 66), the
special funds of local budgets (ст. 69^1) and their development budgets (ст. 71). It then proves, per source and per
territory type, that the shares add up to exactly 100%, or how much is left with no stated home. Two temporary
overrides from розділ VI that run in 2026 are modelled on top.

`node tools/rules-budgetshares.ts` reads the 93 rows of `table` straight from the Lean file. Each row carries the
source, the territories it covers, the level (state, hromada, oblast), the fund (general, special), the share in basis
points, how the text states it, the article, the paragraph anchor and a quote. The check fails unless the quote is found
word for word in that paragraph, the paragraph sits under that article, and

* `.pct`: the quote states exactly one percentage, equal to the row's;
* `.full`: the quote states no percentage and says "у/в повному обсязі", and the row is 100%;
* `.rest`: the quote states no percentage and says "крім" (the source minus what the other rows take). Its number is
  pinned only by the Lean sum theorem.

It also checks 4 stated local totals ("55 відсотків ... у тому числі"), 5 override quotes and 3 spending shares in
розділ VI (each must sit under the right пункт), and 7 context quotes, each with the Lean snippet that encodes it.
Current run: 112 checks pass. A changed number (26% to 27%), a wrong anchor, a wrong article (66 for 69^1), a wrong
umbrella (10% to 9%), a wrong spending share (45% to 40%) and a wrong пункт (59 for 60) were each caught.

Anchors are paragraph anchors in the official HTML: `ст. 29 #n574` is zakon.rada.gov.ua/laws/show/2456-17#n574.
Build: `PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.BudgetShares` (seconds; no `sorry`, no `native_decide`).
13 theorems.

**Measured** means proved by Lean from the hand encoding, with the words it rests on found verbatim by the checker.
**Inferred** is a conclusion the text does not state. **Assumption** is a modelling choice the text does not make.

## Territory types and other assumptions

* Two territory types: a hromada inside an oblast, and the City of Kyiv. Kyiv has no oblast above it and its budget
  takes the revenues of ст. 64 and 69^1, none of ст. 66 (ст. 67 ч. 1 п. 1^1 #n3885). Village, settlement and city
  hromadas get the same shares, so they are one type.
* Crimea and Sevastopol are left out. Every state revenue paid there goes to the Crimean budget in full (ст. 67^1
  ч. 2 п. 1 #n2001), so the splits do not apply.
* Where ст. 71 п. 6 sends land-sale money to "місцевих бюджетів" without a level, the row sits on the hromada level
  (assumption). Ст. 71 п. 6 names a level only for Crimea (35% to the Crimean budget, 55% to its hromadas).
* The general versus special fund split of the state's share is the Code's. The annual budget law may move a state
  revenue between the two funds (ст. 29 ч. 5 #n649); the State Budget Law for 2026 is not read.
* Martial law lasts through 2026 (assumption), so розділ VI пункти 22^7 and 60 apply all year.

## The shares (measured)

State = state budget, H = hromada (in Kyiv: the city budget), O = oblast; gen / spec = general / special fund.
"Oblast territory" is a hromada inside an oblast.

| Source | Oblast territory | Kyiv | Anchors |
|---|---|---|---|
| ПДФО (except deposit interest) | State gen 25, H gen 60, O gen 15 | State gen 60, H gen 40 | 29 #n574; 64 #n1017, #n2145; 66 #n1053 |
| Profit tax, private enterprises | State gen 90, O gen 10 | State gen 90, H gen 10 | 29 #n575; 64 #n2148; 66 #n2208 |
| Profit tax, state-owned enterprises | State gen 100 (in full) | same | 29 #n575 |
| Forest rent (main felling timber) | State gen 37, State spec 26, H gen 37 | same | 29 #n576, #n3252; 64 #n1019 |
| Water rent (not local water bodies) | State gen 45, State spec 10, O gen 45 | State gen 45, State spec 10, H gen 45 | 29 #n577, #n3074; 64 #n1021; 66 #n1057 |
| Water rent for hydropower | State spec 45 + 10, O gen 45 | State spec 45 + 10, H gen 45 | 29 #n4207, #n3074; 64 #n1021; 66 #n1057 |
| Subsoil rent, minerals of national significance | State gen 70, H gen 5, O gen 25 | State gen 70, H gen 5 + 25 | 29 #n578; 64 #n3265, #n1023; 66 #n1059 |
| Subsoil rent, amber | State gen 70, H gen 30 | same | 29 #n578; 64 #n3631 |
| Subsoil rent, minerals as Активи природних ресурсів | State gen 35, State spec 50, H gen 3, O gen 12 | State gen 35, State spec 50, H gen 3 + 12 | 29 #n4678, #n4688; 64 #n4698, #n4696; 66 #n4699 |
| Subsoil rent, oil and gas onshore | State gen 95, H gen 3, O gen 2 | State gen 95, H gen 3: **98** | 29 #n3014; 64 #n3017; 66 #n3020 |
| Subsoil rent, oil and gas onshore, Assets | State gen 47, State spec 50, H gen 2, O gen 1 | State gen 47, State spec 50, H gen 2: **99** | 29 #n4680, #n4688; 64 #n4697; 66 #n4700 |
| Subsoil rent, oil and gas on the shelf | State gen 100 (in full) | same | 29 #n3014 |
| Subsoil rent, oil and gas on the shelf, Assets | State gen 50, State spec 50 | same | 29 #n4681, #n4688 |
| Special subsoil permits, Assets | State gen 50, State spec 50 | same | 29 #n4682, #n4689 |
| Production sharing, onshore | State gen 90, O spec 5, H spec 5 | State gen 90, H spec 5: **95** | 29 #n628; 71 #n1986 |
| Production sharing, onshore, Assets | State gen 45, State spec 50, O spec 2.5, H spec 2.5 | State gen 45, State spec 50, H spec 2.5: **97.5** | 29 #n4685, #n4690; 71 #n4701 |
| Production sharing, shelf | State gen 100 (in full) | same | 29 #n628 |
| Production sharing, shelf, Assets | State gen 50, State spec 50 | same | 29 #n4686, #n4690 |
| Environmental tax | State gen 45, H spec 25, O spec 30 | State gen 45, H spec 55 | 29 #n2075; 69^1 #n2805 |
| Environmental tax on CO2; on radioactive waste | State spec 100 (in full) each | same | 29 #n2075 |
| Environmental damage recovered | State spec 30, H spec 50, O spec 20 | State spec 30, H spec 70 | 29 #n640; 69^1 #n2295 |
| Agricultural and forestry losses | H spec 75, O spec 25 | H spec 100 | 69^1 #n2293 |
| Fuel excise, domestic and imported | H gen 13.44, State spec the rest (86.56) | same | 64 #n3869; 29 #n2886, #n2888 |
| Rent for state agricultural land (ЗК 120^1) | State gen 90, H gen 10 | same | 29 #n4381; 64 #n4390 |
| Sale of state non-agricultural land before delimitation | State gen 10, local spec 90 | same | 29 #n629; 71 #n1181 |
| Buyout of agricultural land (ЗК розділ X п. 6^1) | State gen 10, local spec 90 | same | 29 #n629; 71 #n1181 |
| Executive fee | State gen 50, State spec 50 | same | 29 #n606, #n2095 |
| Fees for Ministry of Justice register extracts | State gen 85, State spec 15 | same | 29 #n2082, #n2089 |
| State aviation fund | State gen 20, State spec 80 | same | 29 #n616, #n2854 |
| Concession payments, state property | State gen 90, State spec 10 | same | 29 #n625, #n4199 |
| Interior Ministry services (road traffic, dangerous goods) | State spec 30, H gen 70 | same | 29 #n4335; 64 #n4342 |
| Casino and slot-hall licences | H gen 50, State spec the rest (50) | same | 64 #n4059; 29 #n4035 |
| Road-safety fines recorded automatically | State spec 40, H gen 10: **50** | same | 29 #n3253; 64 #n4055 |
| Road Transport Law fines (ст. 60 абз. 14 to 17) | State spec 50: **50** | same | 29 #n3553 |
| КУпАП 122^2 ч. 2 and 132^1 ч. 2 fines | State spec 50: **50** | same | 29 #n3555 |
| Service part of the ID-document fee | State spec 30: **30** | same | 29 #n4523 |

Proved: `sums_or_gaps` (every source on every territory is 100%, or short by exactly the amount in `gaps`),
`no_overshoot` (nothing goes over 100%), `pit_split`, `kyiv_oblast_share`, `umbrellas_check`, `agri_losses_oblast`,
`fines_residual`, `table_size`, `srcs_cover` (38 sources).

## Overrides in force in 2026 (measured)

| Override | What it does | Proved |
|---|---|---|
| розділ VI п. 60 #n4363, #n4367 | ПДФО on military, police and similar pay: the local shares (60 + 15, Kyiv's 40) go to the state's special fund "в повному обсязі", from 1 January 2024 to 31 December of the year martial law ends. Spent 45% / 45% / 10% (#n4368, #n4369, #n4370). | `military_pit_2026`: 100% on both territories, local share 0. `military_use_sums`: 45 + 45 + 10 = 100. |
| розділ VI п. 22^7 #n4274 | The aviation fund's 20% general-fund share goes to the special fund in full while martial law lasts. | `aviation_2026`: 20 + 80, both special. |

`overrides_keep_sums`: with both applied, every other source sums exactly as in the base Code.

Read and not modelled, because they expired or do not split a revenue between budgets: п. 41 (fuel and vehicle excise
to the special fund at 50% in 2018 and 75% in 2019), п. 51 (2021), п. 59 (2024: several ст. 29 ч. 3 revenues to the
general fund in full), п. 60 пп. 1 (October to December 2023, 50% / 50%), п. 62 (during martial law the regional
development fund is shared 70% by population and 30% by tax capacity instead of by gross regional product; a split of
spending, still 70 + 30; inferred from #n4658, #n4659), п. 63 (Assets refunds).

## Findings

None of the sources sums to more than 100% (`no_overshoot`), and no split is stated twice with different numbers: where
a share appears in two places (the local total and its parts in ст. 69^1 and 71, Kyiv's and the oblasts' copies of a
share in ст. 64 and 66, the state's 25% / 60% of ПДФО against the local 60% + 15% / 40%), the numbers agree. What the
Code does leave open:

1. **Kyiv gets the oblast's share of mineral rent, but not of oil and gas rent or production sharing** (measured,
   `kyiv_oblast_share`). For minerals the Code gives Kyiv the oblast's 25% and 12% in its own clauses (ст. 64 п. 4
   #n1023, #n4696: "що зараховуються до міських бюджетів міст Києва та Севастополя"). For oil and gas the oblast's 2%
   and 1% (ст. 66 п. 4^1 #n3020, #n4700) and for production sharing the oblast's 5% and 2.5% ("до бюджету Автономної
   Республіки Крим або обласного бюджету", ст. 71 #n1986, #n4701) have no Kyiv twin. On Kyiv territory these sources
   sum to 98%, 99%, 95% and 97.5%. Audit 24 qualified the production-sharing half: ст. 71 first sends the whole local total ("10 відсотків",
   "5 відсотків") "між місцевими бюджетами адміністративно-територіальних одиниць, на території яких розташована
   відповідна ділянка надр", and Kyiv, with no oblast above it, could take all of it (one reading; `umbrellas_check`
   models the other). The oil and gas rent gap (ст. 66) holds on every reading. By ст. 29 ч. 1 #n572 the remainder falls to the state budget, in a fund the Code does not
   name (inferred). Practical weight: likely none, since no oil, gas or production-sharing field is known inside the
   city (guess); it is a drafting asymmetry, not lost money.
2. **Three kinds of fines and one fee are stated only in part** (measured, `fines_residual`). Automatically recorded
   road-safety fines: 40% to the state's special fund (ст. 29 ч. 3 п. 13^5 #n3253) and 10% to the hromada where the
   camera stands (ст. 64 п. 37^2 #n4055), so 50% is unstated. Road Transport Law fines (п. 6^3 #n3553) and КУпАП
   122^2 / 132^1 fines (п. 6^4 #n3555): 50% to the special fund, the other 50% unstated. The general fund's catch-all
   for sanctions (ст. 29 ч. 2 п. 23 #n596) excludes "штрафів, визначених пунктами 6^3, 6^4, 6^9, і 13^5". Two readings
   (inferred): if "the fines defined by п. 13^5" means only the 40% that п. 13^5 names, the remaining half falls into
   the general fund through п. 23 and each source closes at 100%; if it means that kind of fine, п. 23 excludes it whole
   and the remaining half reaches the state only through ст. 29 ч. 1, with no fund named. Law 2042-IX of 15.02.2022 amended
   п. 13^5 and added ст. 64 п. 37^2 (editorial notes #n3251, #n4054); the catch-all does not say which reading is
   meant.
3. **The ID-document service fee: 30% special fund, 70% unstated, and the catch-all may also claim the 30%**
   (measured for the 30%; the rest inferred). Ст. 29 ч. 3 п. 13^12 #n4523 sends 30% of the service part of the fee for
   passports and other identity documents to the special fund. The general fund's catch-all for administrative-service
   fees (ст. 29 ч. 2 п. 24 #n597) excludes п. 7^6 and ст. 64 п. 36 and 36^5, but not п. 13^12. Read literally, п. 24
   covers the whole fee, including the 30% that п. 13^12 already sends to the special fund. Read by intent, the 70%
   goes to the general fund via п. 24, or to the hromada when a local service centre issues the document (ст. 64 п. 36,
   "плата за надання інших адміністративних послуг, що справляється за місцем надання послуг"). The text does not say
   which.

## Design notes

* **The quote lives in the Lean row** (as in Deadlines). A share cannot change in Lean or in the text alone; the
  checker parses the rows from the .lean file.
* **Basis points, not percent.** 13,44% (fuel excise) and 2,5% (production sharing, Assets) must be exact; Nat sums
  in basis points keep `decide` trivial.
* **"The rest" is a row kind, not a gap.** Fuel excise and casino licences state the local share and give the state
  "the tax, except what ст. 64 takes" ("крім"). Those rows hold the remainder, and the checker insists their quote
  states no number, so the 100% they reach is the Code's own closure, not the model's.
* **Residuals are listed, not hidden.** A source that falls short has an entry in `gaps` with the missing amount; the
  sum theorem proves both that the listed gap is exact and that every other source is exactly 100%.
* **One source per exclusion.** The Code carves sources by "крім" (water for hydropower, oil and gas, amber, the
  Assets of the US-Ukraine Reconstruction Investment Fund agreement, the shelf). Each carve-out is its own source, so a
  share that covers several (the 10% of ст. 29 ч. 3 п. 13^3 #n3074 covers both water sources; the 50% of п. 13^14
  #n4688 covers every Assets subsoil rent, oil and gas included) appears in each. That reading of п. 13^3 and п. 13^14
  is inferred: their own exclusions do not take hydropower or oil and gas out, and with them each source closes at
  exactly 100%.
* **Overrides are functions on rows.** `in2026` maps the base table (п. 22^7 moves a fund; п. 60 moves the local
  shares of ПДФО on military pay to the state's special fund) instead of restating numbers, so the 2026 shares cannot
  drift from the base ones.
* **Not modelled:** revenues that go whole to one budget without a percentage (single tax, property tax, retail
  excise, ПДФО on deposit interest, and the rest of ст. 29, 64, 64^1 and 66); the split of precious-metal scrap money
  between the institution and its budget (ст. 29 #n627, 64 #n2174, 64^1 #n3752, 66 #n2229), which is not a split
  between budgets; spending splits (ст. 24^1, 24^2, 30, 103^1); equalisation (ст. 98, 99).

## Audit 24 (independent, adversarial)

No claim refuted. Kyiv gap: qualified (oil and gas rent real; production sharing depends on the reading of ст. 71).
Fines stated in part: confirmed; the Code uses "визначених пунктом N" both for a portion (ст. 30 #n3258) and for a
kind, so neither reading wins. ID-document fee: confirmed; Law 3278-IX (2023) split the Interior Ministry fee 30/70 and
excluded both from п. 24, while Law 4225-IX (2025) added п. 13^12 with no complement (oversight, inferred). Not yet
modelled: ст. 29 ч. 3 п. 10 (#n643), 50% of rent for other property of state-funded institutions, excluded from the
catch-all ч. 2 п. 34 (#n607): the same reading question as the fines.
