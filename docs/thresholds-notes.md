# Where the administrative code ends and the Criminal Code begins

Question: where the same act is an administrative offence below a value and a crime above it, do the two codes meet
exactly? No value should fall in neither code (a gap), and none in both (an overlap).

`UaLaw/Rules/Thresholds.lean` encodes each pair as two predicates on a value in kopecks, `admin v` and `crime v`, and
proves where they meet. `tools/rules-thresholds.ts` checks that each of the 80 quotes the module relies on is found
word for word in the paragraph it cites, under the article it names, and that each quote that sets a number is tied
to the exact Lean line that encodes it (change either side alone and the check fails). It also sweeps КУпАП for every
paragraph outside the sanctions that sets a value line in НМДГ or прожиткових мінімумів (24 today) and fails if one
appears that is not in its reviewed list, and checks that КК 249 still has no note defining "істотна шкода".

```sh
node tools/rules-thresholds.ts                                   # quote check, exits 1 on any miss
PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.Thresholds     # 32 theorems, no sorry, no native_decide
```

Sources, all from the Rada archive in build/ogd: КУпАП (8073-10, edition 15.11.2026), КК (2341-14, edition
28.11.2026), Митний кодекс (4495-17, edition 23.10.2026), Податковий кодекс (2755-17, edition 28.11.2026), the 2026
budget law 4695-IX (register 4695-20, edition 24.06.2026). Anchors are paragraph anchors: `КУпАП #n293` is
zakon.rada.gov.ua/laws/show/8073-10#n293. The module is not imported from `UaLaw.lean` yet.

**Measured** means proved in Lean from the hand encoding, with the words it rests on found verbatim by the checker.
**Inferred** is a conclusion the text does not state. **Assumption** is a modelling choice the text does not make.

## The base unit (measured)

* ПК розділ XX підрозділ 1 п. 5 (#n8032): a reference to НМДГ in another law means 17 UAH, "крім норм
  адміністративного та кримінального законодавства в частині кваліфікації адміністративних або кримінальних
  правопорушень", where НМДГ is "на рівні податкової соціальної пільги, визначеної підпунктом 169.1.1 ... для
  відповідного року".
* ПК 169.1.1 (#n3917): that benefit is "50 відсоткам розміру прожиткового мінімуму для працездатної особи (у
  розрахунку на місяць), встановленому законом на 1 січня звітного податкового року".
* 4695-IX ст. 7 (#n26, #n29): from 1 January 2026, "працездатних осіб - 3328 гривень". The law sets no later step
  for 2026.

So in 2026 one НМДГ for qualifying an offence is **1,664 UAH** (`N_2026`), on both sides of every НМДГ threshold
below: the same rule covers administrative and criminal qualification, so no pair mixes bases. The 17 UAH figure is
for fines only (`fine_unit`). Three pairs count in "прожиткових мінімумів для працездатних осіб" instead: **3,328
UAH**, again the same on both sides.

## How the codes resolve an overlap (measured)

КУпАП ст. 9 (#n61): administrative liability arises "якщо ці порушення за своїм характером не тягнуть за собою
відповідно до закону кримінальної відповідальності". Митний кодекс ст. 458 ч. 2 (#n3709) says the same for customs
offences. `resolve` encodes this. It removes every overlap, but where the overlap is total it leaves the
administrative article with no case to apply to. Each overlap below is reported as the text has it, and then what
the priority rule makes of it.

## Assumptions

* "від A" includes A. "не перевищує A" includes A. "перевищує A", "понад A", "більше A" exclude A. "у N і більше
  разів перевищує" includes N times.
* "до B" in "від A до B" is ambiguous; both readings are modelled (`UpTo.incl`, `UpTo.excl`) wherever it decides the
  verdict.
* Values are whole kopecks. Only the value line is modelled; other elements (intent, purpose) are flags where they
  change the verdict and are otherwise taken as met on both sides.

## Pairs with a value line on both sides

### 1. Petty theft: КУпАП 51 and КК 185, 190, 191. Overlap or exact, by reading; plus an overlap inside КУпАП 51

* КУпАП 51 ч. 1 (#n293): theft, fraud, appropriation or embezzlement "якщо вартість такого майна ... не перевищує 0,5
  неоподатковуваного мінімуму". ч. 2 (#n295): "становить від 0,5 до двох неоподатковуваних мінімумів". 2026: **832
  UAH** and **3,328 UAH**.
* КК 185 ч. 1 (#n1210) "Таємне викрадення чужого майна (крадіжка)", 190 ч. 1 (#n3974), 191 ч. 1 (#n1274): no value
  at all. The КК has no lower line for theft anywhere: the notes to 185 (#n1221 to #n1223) set only "значна шкода"
  (from 100 НМДГ), "великі розміри" (250) and "особливо великі" (600). The only other way out is ст. 11 ч. 2 (#n60),
  "через малозначність", which is a judgment, not a value.
* КУпАП 51 got its present wording from Law 3886-IX of 18.07.2024 (#n298). The КК 185 history note (#n1224) ends at
  3342-IX of 23.08.2023: that law did not touch ст. 185. (Measured from the two notes; the text of 3886-IX itself is
  not in the archive.)

Verdict:
* Read literally (`TheftReading.literal`), every theft up to 2 НМДГ is in both codes (`theft_literal_overlap`), and
  with КУпАП ст. 9 КУпАП 51 never applies (`theft_literal_admin_dead`). **Overlap from 0.01 to 3,328 UAH.**
* Read as practice must read it for КУпАП 51 to mean anything (`carveOut`: "дрібне" theft is taken out of the КК),
  every theft of positive value is in exactly one code (`theft_carveOut_exact`). The boundary 3,328 UAH falls in
  КУпАП 51 if "до двох" includes 2, and in the КК if not (`theft_boundary`). Either way exactly one.
* Inside КУпАП 51, **832 UAH exactly is in ч. 1 and in ч. 2** (`theft_parts_overlap`), whichever way "до" is read.
  ч. 1 is a fine "від п’ятдесяти до ста" НМДГ (#n294), ч. 2 "від ста до трьохсот" (#n296). Not a gap between the
  codes, but the same theft carries two different sanctions.

### 2. False asset declarations: КУпАП 172^6 ч. 4 and КК 366^2. No reading of "від A до B" works at both lines

* КУпАП 172^6 (#n2925): liability for false information in a declaration "настає у випадку, якщо такі відомості
  відрізняються від достовірних на суму від 150 до 750 прожиткових мінімумів для працездатних осіб".
* КК 366^2 ч. 1 (#n3762): "від 750 до 2500 прожиткових мінімумів"; ч. 2 (#n3764): "понад 2500".
* 2026: 150 ПМ = **499,200 UAH**, 750 ПМ = **2,496,000 UAH**, 2500 ПМ = **8,320,000 UAH** (`decl_amounts`).

Verdict:
* If "до" includes its bound, **2,496,000 UAH exactly is in both** КУпАП 172^6 and КК 366^2 ч. 1
  (`decl_incl_overlap`). ст. 9 sends it to the КК.
* If "до" excludes its bound, 750 ПМ meets exactly, but **8,320,000 UAH exactly is in neither**: not under ч. 1 ("до
  2500", excluded), not under ч. 2 ("понад 2500"), and not under КУпАП (`decl_excl_gap`). A false declaration off by
  exactly 2500 ПМ would carry no liability at all.
* `decl_no_uniform_reading`: under either uniform reading one of the two boundaries fails. Only a mixed reading
  ("до" exclusive in КУпАП, inclusive in the КК) meets exactly from 150 ПМ up (`decl_mixed_exact`).
* Below 150 ПМ neither code applies (`decl_floor`). That floor is deliberate, not a defect.

The КК side reaches its present shape through 4496-IX of 17.06.2025 (#n3770, history note; not quote-checked). Both
sides use the same unit and the same words "від ... до", so the defect is in the wording, not in the numbers.

### 3. Betting on a match one takes part in: КУпАП 172^9.1 and КК 369^3 ч. 3. Exact

* КУпАП 172^9.1 (#n2904): unlawful benefit "в розмірі, що не перевищує двадцяти прожиткових мінімумів".
* КК 369^3 ч. 3 (#n3327): "у розмірі, що перевищує двадцять прожиткових мінімумів".
* 2026: 20 ПМ = **66,560 UAH**. Exactly one code at every value (`bet_exact`); 66,560 UAH itself is administrative.

### 4. Vote buying: КУпАП 212^10 ч. 2 and КК 160 ч. 3. Exact for money and goods; overlap for food, drink, tobacco

* КУпАП 212^10 ч. 2 (#n3398): handing out money or goods with campaigning "за умови, що їх вартість не перевищує
  0,06 неоподатковуваного мінімуму".
* КК 160 ч. 3 (#n1066): handing out "неправомірної вигоди" with campaigning. The note (#n1070): that benefit is
  "продукти харчування, спиртні напої та тютюнові вироби, незалежно від їх вартості", and other goods "вартість яких
  перевищує 0,06 неоподатковуваного мінімуму".
* 2026: 0.06 НМДГ = **99.84 UAH** (`gift_amount`).

Verdict: for money and other goods, exactly one code at every value (`gift_other_exact`). For **food, drink or
tobacco worth up to 99.84 UAH, both codes apply** (`gift_food_overlap`): КУпАП 212^10 ч. 2 says "товарів" without
excluding food, and the КК takes food at any value. With ст. 9 the КК wins, so КУпАП 212^10 ч. 2 never reaches food
(`gift_food_admin_dead`). Inferred: the overlap looks intended on the КК side (the note singles food out) and
unrepaired on the КУпАП side.

### 5. Social contributions (ЄСВ): КУпАП 165^1 ч. 3, 4 and КК 212^1. No gap; overlap by text from 1000 НМДГ

* КУпАП 165^1 ч. 3 (#n1509): non-payment "у сумі, що не перевищує трьохсот" НМДГ; ч. 4 (#n1511): "у сумі більше
  трьохсот". ч. 4 has no upper line.
* КК 212^1 ч. 1 (#n1458): "Умисне ухилення"; the note (#n1465): значний розмір is "в тисячу і більше разів".
* 2026: 300 НМДГ = **499,200 UAH**, 1000 НМДГ = **1,664,000 UAH**.

Verdict: ч. 3 and ч. 4 meet exactly (`esv_parts_exact`), so КУпАП covers every amount (`esv_no_gap`). From 1,664,000
UAH up, intentional evasion is in both codes; ст. 9 gives it to the КК (`esv_overlap`). Non-intentional non-payment
stays administrative at any amount. The split is by intent and amount together, and it is clean.

### 6. Use of state property for private ends: КУпАП 184^1 and КК 364. Gap

* КУпАП 184^1 (#n1826): an official using state money, premises, vehicles or other state property "в особистих чи
  інших неслужбових цілях", "якщо це завдало державі шкоди на суму, що не перевищує п'яти неоподатковуваних
  мінімумів".
* КК 364 ч. 1 (#n2536): abuse of office "з метою одержання будь-якої неправомірної вигоди", "якщо воно завдало
  істотної шкоди"; note 3 (#n2544): істотна шкода is "в сто і більше разів" НМДГ. КК 367 (#n2578), negligence, uses
  the same 100 НМДГ.
* 2026: 5 НМДГ = **8,320 UAH**, 100 НМДГ = **166,400 UAH**.

Verdict: **harm from 8,320.01 to 166,399.99 UAH is in neither code** (`stateUse_gap`), whether or not the official
acted for a benefit. Read by hand: no other КУпАП article names state property (searched "державного майна",
"неслужбових цілях"); the former anti-corruption article 172^2 is repealed (#n1713). Appropriation is a different
act (КК 191 ч. 2). What the codes leave open here may still be disciplinary or civil liability; that is outside
both codes.

### 7. Breach of a subsoil permit's special conditions: КУпАП 57 ч. 4. Gap above 300 НМДГ

* КУпАП 57 ч. 4 (#n352): "Порушення особливих умов спеціального дозволу на користування надрами, якщо це не
  пов'язано з отриманням доходу у великих розмірах"; large is "у триста і більше разів" НМДГ (#n354).
* No КК article names a permit's special conditions. КК 240 (#n1617, #n1619) needs danger to life, health or the
  environment, or illegal extraction.
* 2026: 300 НМДГ = **499,200 UAH**.

Verdict: **a breach that brings 499,200 UAH of income or more is in neither code** (`subsoil_gap`). The carve-out
sends it nowhere. Measured: КУпАП 57 was last changed by 2608-VI of 19.10.2010 (history note #n355), and КК 202 was
repealed by 4025-VI of 15.11.2011 (#n1359). The same 4025-VI rewrote КУпАП 164 and 166^8 and added 164^16, each with
"доходу у великих розмірах" as a graver administrative part (history notes #n1395, #n1502). Guess, not checked
(the repealed text is not in the archive): the carve-out in 57 ч. 4 once pointed at КК 202, and 57 was not updated
when 202 went. Caveat: an extraction beyond the permit could be "незаконне видобування" under КК 240 ч. 2; a breach of
other conditions could not.

### 8. Unpaid maintenance: КУпАП 183^1 and КК 164. The administrative line sits above the criminal one

* КУпАП 183^1 ч. 1 (#n3067): non-payment leading to arrears that "перевищує суму відповідних платежів за шість
  місяців"; ч. 2 (#n3101), for a child with a disability or a listed illness: "за три місяці".
* КК 164 (#n1092) with its note (#n1096): "злісне ухилення" leading to arrears that "сукупно складають суму виплат за
  три місяці". Read as at least three months.

Verdict (`alimony_inverted`): the amounts do not separate the codes; intent does. For an ordinary child, arrears
from three to six months are in neither code if the parent merely fails to pay, and in the КК only if the evasion is
malicious. Above six months both apply to malicious evasion and ст. 9 gives it to the КК. Not a gap in the sense of
this audit (the elements differ), but the inversion is worth knowing: the administrative line (six months) is twice
the criminal one (three).

## Pairs where the administrative article names no value

Here the administrative article reaches every value and the crime starts at a threshold. There is never a gap; the
overlap runs from the threshold up, and the priority rule turns it into an exact meeting at the threshold
(`open_meet`). The thresholds, all "у N і більше разів" (so the threshold itself is criminal), with 2026 amounts
(`open_amounts`):

| Administrative | Criminal | Threshold | 2026 |
|---|---|---|---|
| МК 483, concealment from customs control | КК 201^3 (#n4065), goods other than excise goods and electricity | 5000 НМДГ | 8,320,000 UAH |
| МК 483 | КК 201^4 (#n4073), excise goods except electricity | 750 НМДГ | 1,248,000 UAH |
| КУпАП 65, illegal logging | КК 246 (#n3513), "істотна шкода", or "інша істотна шкода" | 20 НМДГ | 33,280 UAH |
| КУпАП 85 ч. 1, 2, hunting | КК 248 (#n1666), material harm | 250 НМДГ | 416,000 UAH |
| КУпАП 163^1 to 163^4, tax accounting and payment orders | КК 212 (#n1455), intentional evasion | 3000 НМДГ | 4,992,000 UAH |
| КУпАП 53^1, land seizure | КК 197^1 (#n1330) | 100 НМДГ | 166,400 UAH |
| КУпАП 51^2, intellectual property | КК 176 (#n1161) | 20 НМДГ | 33,280 UAH |
| КУпАП 164^12 ч. 5, misuse of budget funds | КК 210 (#n1438) | 1000 НМДГ | 1,664,000 UAH |
| КУпАП 47, unauthorised use of subsoil | КК 240 (#n3847), local minerals | 30 НМДГ | 49,920 UAH |

Notes, each read by hand:
* Electricity is carved out of both КК 201^3 and 201^4 (#n4059, #n4067): smuggling electricity is a customs offence
  at any value. Measured; whether intended is not in the text.
* Timber (КК 201^1, #n3501) has no value in ч. 1: smuggling the listed timber is a crime at any value, so under МК
  458 ч. 2 МК 483 never applies to it.
* The tax pair is not a clean value split: КУпАП 163^1 to 163^4 punish accounting and payment-order failures, not
  evasion. No administrative article punishes intentional evasion below 3000 НМДГ; below that line it is a Tax Code
  sanction, which is outside both codes.
* КК 246 also counts "інша істотна шкода" to the environment, with no amount: a case under 20 НМДГ can still be a
  crime.

## What could not be settled

* **Fishing, КУпАП 85 ч. 3, 4 and КК 249.** КК 249 (#n1669) needs "істотну шкоду" and defines no amount (the checker
  confirms ст. 249 has no note). Without a number there is no boundary to test.
* **Drugs, КУпАП 44 and КК 309.** КУпАП 44 covers "невеликих розмірах" and leaves the size to the health ministry
  (#n2443); КК 305's note (#n2122) does the same for large sizes. The order with the tables is not in the archive.
  The structure matches theft: КК 309 ч. 1 (#n2148) has no lower line, so read literally every small amount is in
  both codes and КУпАП 44 never applies.
* **Excise goods.** КУпАП 164^5 has a value line (500 НМДГ, #n1432) only for its own graver part; КК 204 (#n1375)
  has none (it turns on illegal manufacture). No boundary to test.
* **Which year's minimum for a declaration.** КУпАП 172^6 and КК 366^2 count in прожиткових мінімумів without a
  date. For 2026 it does not matter (one value all year). For a 2025 declaration filed in 2026 it would; the codes
  do not say.
* **Which theft reading the courts use.** The text supports both; the module proves the consequence of each.
* Other КУпАП value lines found by the sweep and set aside after reading (`REVIEWED` in the checker): graver
  administrative parts or administrative floors with no criminal twin (135^1, 155^2, 161^1, 162^3, 163, 163^7, 164,
  164^5, 164^15, 164^16, 166^8, 166^16, 166^17), and ст. 40 on compensation.
