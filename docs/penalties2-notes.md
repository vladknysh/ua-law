# Penalty ladders: the Customs Code and the Tax Code

The same question as docs/penalties-notes.md asks of KUpAP and KK, for the two codes with their own penalty chapters:
does a graver form of an offence ever carry a lighter penalty than the form it builds on?
`tools/penalties2.ts` reads every sanction of the Customs Code's customs offences and the Tax Code's financial
sanctions, pairs each sanction that refers back to an earlier one (a "ladder"), and compares the two.

Sources: the Rada archive in build/ogd. Митний кодекс України (4495-17), edition 23.10.2026, arts. 468 to 485
(глава 68, up to "Розділ XІX"). Податковий кодекс України (2755-17), edition 28.11.2026, arts. 116 to 128^1 (глава 11,
up to "ГЛАВА 12. ПЕНЯ"). Anchors are paragraph anchors: `#n3770` is zakon.rada.gov.ua/laws/show/4495-17#n3770, and
Tax Code anchors are on zakon.rada.gov.ua/laws/show/2755-17.

```sh
node tools/penalties2.ts           # extract, check, write build/penalties2.json and UaLaw/Rules/Penalties2.lean
node tools/penalties2.ts --check   # quote check of Penalties2.lean against the archive
PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.Penalties2
```

The module is not imported from UaLaw.lean yet; build it by name as above.

## Counts (measured)

| | Customs Code | Tax Code |
|---|---|---|
| Articles read | 21 | 21 in force (115, 125, 127 are repealed) |
| Parts (MK) or points (PK) read | 42 | 78 |
| Sanctions | 42 | 94 |
| Sanction items extracted | 60 | 141 |
| Ladders checked | 14 | 34 |
| of which: explicit ("Дії, передбачені частиною першою", "Діяння, передбачені пунктом 123.2") | 5 | 15 |
| of which: "Ті самі дії", "Ті самі порушення" (the sanction before it) | 0 | 10 |
| of which: "передбачених абзацом першим цього пункту" | 0 | 3 |
| of which: still not done after the fine ("після спливу 30 календарних днів, наступних за останнім днем граничного строку сплати штрафу") | 0 | 4 |
| of which: a longer delay band ("більше ніж на десять діб" after "не більше ніж на десять діб") | 8 | 0 |
| of which: named by hand (the offence restated, see below) | 1 | 2 |
| Compared in at least one unit, nowhere lighter | 14 | 30 |
| No unit in common, so not compared | 0 | 1 |
| Flagged mechanically | 0 | 3 |
| Survived the hand review | **0** | **0** |

Lean (`UaLaw/Rules/Penalties2.lean`) holds the sanction of the 78 sanctions on a ladder (124 items) and proves, by
`decide +kernel`: the 44 monotone ladders share a unit and are nowhere lighter, the one ladder with no unit in common
is neither comparable nor flagged, the 3 dismissed flags are flagged, the list of exceptions is empty, and the lists
have exactly these lengths. `--check` confirms that each item's quote sits word for word in the paragraph its anchor
names, that its numbers read back from the quote alone, and that the extractor, run again, gives the same items.
A planted error (474 ч. 2 lowered from 500 to 50 НМДГ in the Lean file) fails both the proof and `--check`.

## Exceptions

None. In both codes every graver form that refers back to a basic form is punished at least as heavily, in every
unit the two sanctions share.

## Dismissed flags

All three are the Tax Code's follow-on fines: a fine for a report still not filed some time after the fine for not
filing it fell due. The follow-on fine is on top of the first one for the same report, so the total never drops. The
mechanical check compares the follow-on fine alone, which is why it flags.

1. **PK 120.3 абз. 9 ← 120.3** (#n11180 → #n16820). Transfer pricing reports. The basic fines (#n11181 to #n14010)
   include "1000 розмірів прожиткового мінімуму для працездатної особи, встановленого законом на 1 січня податкового
   (звітного) року, - у разі неподання звіту у розрізі країн міжнародної групи компаній" (#n14009). The follow-on, for
   "Неподання ... після спливу 30 календарних днів, наступних за останнім днем граничного строку сплати штрафу
   (штрафів), передбаченого цим пунктом" (#n16819): "5 розмірів прожиткового мінімуму ... за кожен календарний день
   неподання ..., але не більше 300 розмірів прожиткового мінімуму" (#n16820). In plain words: a group that never files
   its country-by-country report pays 1,000 ПМ, then up to 300 ПМ more. The cap of the second fine is lower than the
   first fine, but it is added to it.
2. **PK 120.4 абз. 5 ← 120.4** (#n14013 → #n16822). The basic fines cap at "300 розмірів" for controlled
   transactions left out of the report (#n14014) and at "1000 розмірів" for a group member left out of the
   country-by-country report (#n14015). The follow-on, for "Неподання платником податків уточнюючого звіту про
   контрольовані операції після спливу 30 календарних днів ..." (#n16821): "одного розміру прожиткового мінімуму ... за
   кожен календарний день ..., але не більше 300 розмірів" (#n16822). The flag compares 300 with the 1,000 cap, which
   belongs to the other report. For the controlled transactions report both caps are 300, and the second is added.
3. **PK 120.7 абз. 12 ← 120.7** (#n16837 → #n16848). Controlled foreign companies. Not filing the report: "штрафу в
   розмірі 100 розмірів прожиткового мінімуму" (#n16837). Still not filed 30 days after the fine fell due (#n16847):
   "п’яти розмірів прожиткового мінімуму ..., за кожен календарний день неподання ..., але не більше 300 розмірів"
   (#n16848). One day of the follow-on (5 ПМ) is below 100 ПМ, so the minimum drops; but the 5 ПМ a day come on top of
   the 100.

## Not compared: no unit in common

* **PK 120^1.3 абз. 2 ← 120^1.3** (#n14024 → #n14026 to #n14033). An error in a tax invoice found on the buyer's
  complaint: "штрафу в розмірі 170 гривень та зобов’язання виправити такі помилки". Not fixing it within 10 days of the
  tax notice: from "10 відсотків суми податку на додану вартість, зазначеної в такій податковій накладній" up to "100
  відсотків". Hryvnias against a share of the invoice's VAT: which is larger depends on the invoice (the percentage
  wins once the VAT in it passes 1,700 UAH, inferred: 10% of 1,700 is 170). The follow-on is also added to the first
  fine, so it cannot be lighter in total.

## Compared in part only

These ladders were compared in the unit they share; the other unit was not compared.

* **PK 118^1.5 ← 118^1.4** (#n21696 → #n21704): 0,5 МЗП against "5 відсотків розміру залишку ..., але не менше
  розміру однієї мінімальної заробітної плати та не більше 200 розмірів". Compared in МЗП through the floor and cap
  (1 to 200 against 0,5); the 5% of the account balance is not.
* **PK 118^2.4 ← 118^2.3** (#n23695 → #n23699): 0,5 МЗП against 5% of the seller's remuneration, "але не менше
  одного розміру мінімальної заробітної плати". Compared in МЗП (at least 1 against 0,5).
* **PK 120.3 абз. 9** and **120.4 абз. 5** (above): the basic percentages of controlled transactions and of revenue
  are not compared; only the ПМ amounts and caps are.

## Ladders named by hand

Graver forms that restate the offence instead of referring back. Listed in `HAND` in tools/penalties2.ts and checked
like the others; all three pass.

* **PK 120^1.2 ← 120^1.1**: no registration of a tax invoice at all (#n10591, "50 відсотків суми податкових
  зобов’язань з податку на додану вартість") against late registration (#n14016 to #n14689, 10 to 50 per cent by delay).
* **PK 120^1.2 абз. 4 ← 120^1.1 абз. 7**: the same pair for exempt and zero-rated supplies: "5 відсотків обсягу
  постачання ..., але не більше 3400 гривень" (#n16867) against "2 відсотків обсягу постачання ..., але не більше 1020
  гривень" (#n16853).
* **MK 483 ч. 1 ← 472 ч. 1**: moving goods with concealment or false documents (#n3808) against not declaring them
  (#n3763). Both "від 50 до 100 відсотків вартості"; in 472 the confiscation may be left out ("або без такої"), in 483
  it may not.

Not made a ladder: PK 118^1.7, "Систематичне умисне ... або інше істотне порушення" of the CRS rules (#n21711, 1% of
the agent's revenue, absorbing the other fines of art. 118^1). It is graver than each of 118^1.1 to 118^1.6 by its
terms, but it names none of them and shares no unit with them (МЗП against a percentage of revenue).

## The check

For each ladder (basic sanction, graver sanction):

* **Fines in the same unit and base only.** Units: НМДГ (Customs Code), hryvnias, МЗП and ПМ "встановленого законом на
  1 січня", and percentages. A percentage is compared only with a percentage of the same base: the value of the goods,
  unpaid customs duties, the tax (any of "суми податку", "податкового зобов’язання", "податкового боргу",
  "грошового зобов’язання"), the VAT in the invoice, the excise in the excise invoice, the supply volume, misused sums
  ("у подвійному розмірі сум" is 200 per cent of them), and so on (`BASES`). Units are never converted: МЗП and ПМ
  change every 1 January, and a percentage depends on the case.
* The graver sanction's largest and smallest amount in that unit must not be below the basic one's: per payer
  (самозайняті особи, юридичні особи, PK 117.1) when every payer of the basic sanction is named again, else over all.
* **Floors and caps** of a percentage ("але не менш як 1700 гривень", "але не більше 200 розмірів") are amounts in
  their own unit: from the floor (or 0) to the cap (or no limit). An amount "за кожний календарний день" runs from
  one day's amount to its cap, or has no upper limit.
* A confiscation the basic sanction makes mandatory must stay mandatory; a warning must not appear in the graver one.
* **Tiers** inside one sanction (PK 120^1.1: 10 to 50 per cent by days of delay; PK 124.1: 5 or 10 per cent) count
  as one range from the lowest tier to the highest.

## Assumptions and what the extractor cannot read

* **Delay bands (Customs Code 470, 481)**: a longer delay is read as a graver form of the band below it, where its
  lower bound repeats that band's upper bound ("більше ніж на десять діб" after "не більше ніж на десять діб").
  **Inferred**: the code does not call them graver forms. 470 ч. 4 (goods, more than 20 days) and ч. 5 (vehicles, 20 to
  30 days) both build on ч. 3 (10 to 20 days); ч. 6 (vehicles, more than 30 days) on ч. 5.
* **The same base under different words**: PK 124.2 fines a percentage "від суми несплаченого (несвоєчасно
  сплаченого) грошового зобов’язання", 124.1 "погашеної суми податкового боргу", 124.1^1 "від суми такого акцизного
  податку". All three are read as the overdue tax (inferred from the acts they describe).
* **PK 120.6, the cap "не більше суми, що дорівнює одному з двох значень, що є меншим за розміром, - або 300
  розмірів ..., або 0,5 відсотка суми контрольованих операцій"** (#n16831) is read as an uncapped daily amount plus
  two separate amounts. 120.6 is on no ladder, so no verdict depends on it.
* **Sanctions by reference**: PK 124.4 ("сплачує штрафи в розмірах, установлених пунктом 124.1") and PK 120.5's
  last paragraphs ("за яке застосовується штраф, визначений абзацом сьомим пункту 120.6") state no amount of their own
  and are not sanctions here. PK 112.8.8 (#n17939) sends to 120.2 the same way.
* **Exclusions are not references**: "крім зазначених у частинах першій та/або третій цієї статті" (MK 471 ч. 2),
  "крім товарів, зазначених у частині другій" (MK 473 ч. 1), "(крім діянь, передбачених пунктом 123.2^1)" (PK 123.2).
* **General rules are not modelled**: PK 113.6 halves a fine when a mitigating circumstance exists (112^1), and MK
  arts. 486 onwards govern procedure. The comparison is between the sanctions as written.
* **Outside the two chapters**: the Tax Code has a few more sanctions (section XX: fines for unpaid advance payments
  of profit tax, #n12977, and of the military levy, #n22847; art. 50.1's self-assessed 3 and 5 per cent). None is a
  graver form of another, so they are not read.

## Budget Code (2456-17)

Arts. 116 to 119 state no sanction by amount. Art. 116 lists 40 kinds of "порушення бюджетного законодавства"; art. 117
lists "заходи впливу": a warning, suspending operations with budget funds, suspending or cutting allocations, returning
the funds, suspending a local budget decision, and taking funds from a local budget. None has an amount or a graver
form, so there is nothing to compare. (Art. 121^1 fines suppliers under state contracts, "штраф у розмірі 20 відсотків
вартості неякісних ... товарів", a contract penalty with no graver form.)
