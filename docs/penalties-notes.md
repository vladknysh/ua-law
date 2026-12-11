# Penalty ladders: KUpAP and KK

Question: does a graver form of an offence ever carry a lighter penalty than the form it builds on?
A part that refers back to an earlier part ("Ті самі дії, вчинені повторно протягом року …", "Дії, передбачені
частиною першою цієї статті, що спричинили …") is a graver form of it. `tools/penalties.ts` reads every sanction of
both codes, pairs each such part with the part it refers to (a "ladder"), and compares the two.

Sources: the Rada archive in build/ogd. Кодекс України про адміністративні правопорушення (8073-10), edition
15.11.2026; Кримінальний кодекс України (2341-14), edition 28.11.2026. Anchors are paragraph anchors:
`#n656` is zakon.rada.gov.ua/laws/show/8073-10#n656.

```sh
node tools/penalties.ts           # extract, check, write build/penalties.json and UaLaw/Rules/Penalties.lean
node tools/penalties.ts --check   # quote check of Penalties.lean against the archive
PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.Penalties
```

## Counts (measured)

| | KUpAP | KK |
|---|---|---|
| Articles in force read | 701 | 540 |
| Parts read | 1,683 | 1,438 |
| Parts with a sanction | 1,030 | 975 |
| Sanction items extracted | 1,602 | 2,264 |
| Items with a quantity the extractor could not read | 0 | 0 |
| Ladders checked | 323 | 623 |
| of which: explicit ("передбачені частиною …") | 270 | 387 |
| of which: "ті самі / та сама / те саме" (previous part) | 32 | 197 |
| of which: "Повторне протягом року …" (previous part) | 21 | 0 |
| of which: the offence named again ("Крадіжка, вчинена повторно") | 0 | 39 |
| Flagged mechanically | 8 | 1 |
| Survived the hand review | **6** | **1** |

Lean (`UaLaw/Rules/Penalties.lean`) holds the sanction of all 1,337 parts that sit on a ladder and proves, by
`decide +kernel`: the 937 unflagged ladders are monotone, the 7 exceptions and the 2 dismissed flags are not,
and those three lists have exactly these lengths. `--check` confirms that each of the 2,648 items' quotes sits word
for word in the paragraph its anchor names, that its numbers read back from the quote alone, and that the
extractor, run again on the archive, gives the same items for every part.

## Exceptions (survived the hand review)

1. **KUpAP 96¹ ч. 2 ← ч. 1** (#n656 → #n658). Project documentation drawn up in breach of building rules.
   ч. 1: "від двох до трьох тисяч неоподатковуваних мінімумів доходів громадян" on the chief architect or engineer.
   ч. 2, the same act by a person already fined for it within a year: "від однієї тисячі п'ятисот до однієї тисячі
   семисот неоподатковуваних мінімумів доходів громадян". The repeat offender pays 1,500 to 1,700 instead of 2,000
   to 3,000. (ч. 1 reads "від двох до трьох тисяч"; read as 2 to 3,000 instead, the maximum still drops.)
2. **KUpAP 96¹ ч. 5 ← ч. 3** (#n660 → #n664). Officials breaking deadlines for urban planning conditions and expert
   reports: "від п’ятисот до шестисот" НМДГ. The same by an official already fined within a year: "від двохсот до
   двохсот п'ятдесяти" НМДГ.
3. **KUpAP 96¹ ч. 5 ← ч. 4** (#n662 → #n664). Officials breaking the rules for building permits, declarations and
   certificates: "від п’ятисот до шестисот" НМДГ; repeat within a year: "від двохсот до двохсот п'ятдесяти" НМДГ.
4. **KUpAP 114 ч. 2 ← ч. 1** (#n824 → #n826). Disobeying the lawful orders of a ship's captain: "попередження або
   накладення штрафу в розмірі двадцяти п’яти неоподатковуваних мінімумів". Repeat within a year: "штрафу в розмірі
   двадцяти неоподатковуваних мінімумів". 25 becomes 20.
5. **KUpAP 122 ч. 5 ← ч. 4** (#n3440 → #n2601). Speeding by more than 50 km/h: "штрафу в розмірі ста" НМДГ. ч. 5
   covers violations of ч. 1 to 4 "що спричинили створення аварійної обстановки": "штрафу в розмірі вісімдесяти
   п’яти неоподатковуваних мінімумів доходів громадян або позбавлення права керування транспортними засобами на
   строк від шести місяців до одного року". The court may pick the 85 НМДГ fine for the graver form; the licence
   ban is the heavier alternative, so the inversion is in the fine only.
6. **KUpAP 140 ч. 4 ← ч. 1** (#n1112 → #n1118). Officials breaking road maintenance safety rules: "штрафу на
   посадових осіб у розмірі шістдесяти" НМДГ. The same breach that created an emergency or damaged vehicles or
   property: officials fined "в розмірі п’ятдесяти неоподатковуваних мінімумів доходів громадян або адміністративний
   арешт на строк від п'яти до десяти діб". 60 becomes 50 (arrest is the heavier alternative).
7. **KK 232³ ч. 4 ← ч. 3** (#n3788 → #n3790). Insider trading on energy markets. ч. 3 (repeat, group by prior
   agreement, grave consequences): "штрафом від шістдесяти п’яти тисяч до сімдесяти п’яти тисяч". ч. 4 (organised
   group, covers ч. 1 to 3): "штрафом від шістдесяти тисяч до сімдесяти тисяч". Neither part has imprisonment, so the
   fine is the whole penalty: the top fine drops from 75,000 to 70,000 НМДГ. In ч. 4 the ban on holding posts is no
   longer optional ("або без такого" is gone), which is the only respect in which ч. 4 is heavier.

## Dismissed flags

* **KUpAP 107² ч. 4 ← ч. 2 and ← ч. 3** (#n2712, #n2714 → #n2716). Mechanically, the smallest fine in ч. 4 (5 НМДГ)
  is below ч. 2 and ч. 3 (10 НМДГ). But ч. 2 and ч. 3 fine only "уповноважених осіб" (10 to 15), and ч. 4 fines
  them "від десяти до двадцяти"; its 5 to 10 is the citizens' fine, and citizens answer under ч. 1 (3 to 5). Not a
  lighter penalty for anyone. The extractor's payer classes have no "authorised person", hence the flag.

## The check

KUpAP, for each ladder (basic part, graver part):

* Fines in НМДГ (and multiples of a price, "у десятикратному розмірі від вартості проїзду"): the graver part's
  largest and smallest amount must not be below the basic part's. Per payer (громадяни, посадові особи, фізичні
  особи - підприємці, юридичні особи) when every payer of the basic part is named again; otherwise over all payers.
* Every other kind both parts have (arrest days, community work hours, licence ban months, …): the same, for its term.
* A kind of the basic part that the graver part lacks must be replaced by a kind ranked above it in art. 24
  (#n113 to #n2788: попередження, штраф, оплатне вилучення, конфіскація, позбавлення права, громадські роботи,
  виправні роботи, суспільно корисні роботи, адміністративний арешт, арешт з утриманням на гауптвахті).
  **Assumption**: art. 24 lists the kinds mildest first. It does not say so. Six ladders drop a kind other than a
  warning and pass only because of this order: KUpAP 51 ч. 4 (from ч. 1 and ч. 2: community and correctional work
  go, arrest stays), 123 ч. 3 (the fine goes, licence ban and arrest stay), 130 ч. 6 (community work and the boat
  licence ban go, arrest stays; its offenders have no licence to lose), 185¹⁰ ч. 2 (correctional work goes, arrest
  stays), 191 ч. 2 (оплатне вилучення becomes конфіскація).

KK: the longest imprisonment (life above any term); a ladder where the basic part has imprisonment and the graver
part has none is flagged. Where neither part has imprisonment, the largest fine (162 KK ladders have no imprisonment in the basic part).
Minimums and other kinds are not compared, as asked.

## What the extractor cannot read

* **Graver forms that restate the offence instead of referring back.** KUpAP 96 ч. 5 and ч. 9 (building without
  notice, by consequence class), KK 407 ч. 2 and ч. 5 (absence without leave, by length and setting) and similar
  parts are a scale by object or duration, written out in full. They are not on a ladder.
* **Parts that refer back to the persons, not the act** ("Відмова особами, зазначеними у частині першій …",
  KUpAP 156¹, 164¹⁹, 166⁴) and to an act as the object of another offence ("Погроза вчинення дій, передбачених
  частиною першою", KK 444; "заклики до вчинення діянь", KK 442; "Видання наказу про вчинення дій", KK 146¹). These are
  different offences, not graver forms, and are skipped on purpose.
* **Exclusions read as references**: "крім порушення, передбаченого частиною шостою" (KUpAP 41 ч. 5, 115 ч. 3, 123,
  161¹) is skipped.
* **Payers** are classed by keywords (громадян, водіїв, посадових, підприємців, юридичних). 204 KUpAP parts fine
  more than one payer. "Уповноважені особи", "батьки", "головний архітектор" fall in the default class "any"; when
  the classes differ between two parts the fines are compared over all payers, which is what produced the two
  dismissed flags. It can also hide a drop for one payer when another payer's fine rises.
* **Elided thousands**: "від однієї до двох тисяч" is read as 1,000 to 2,000 (15 KUpAP parts, 2 KK parts:
  KK 201² ч. 1, KK 239 ч. 1). **Inferred** from the grammar; the extractor marks these items `elided` in
  build/penalties.json.
* **"На той самий строк"** copies the term of the alternative before it (KK: "обмеженням волі на строк до п'яти
  років або позбавленням волі на той самий строк").
* **Hryvnias**: no sanction in either code states a fine in hryvnias (searched both texts), so no conversion was
  needed. Relative fines (a multiple of a fare or a parking fee) occur in KUpAP 135 and 152¹ only and are compared
  only with each other.
* **Conditional tiers** inside one sanction ("п’ятисот НМДГ - у разі перевищення … від 5% до 10%; однієї тисячі НМДГ
  - у разі …", KUpAP 132¹ ч. 2) become one range from the lowest to the highest tier.
* **General-part uses of "тягне за собою"** (KUpAP art. 9, 15, KK art. 14) carry no sanction and are dropped.
* The comparison is between the parts' own sanctions. Rules from the general part (KUpAP art. 33 to 35 on
  aggravating circumstances, KK art. 65 to 69 on sentencing) are not modelled.
