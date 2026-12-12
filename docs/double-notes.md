# One act, two non-criminal fines

Question: where КУпАП (or the Customs Code) fines a person for an act and the Tax Code (or a financial-sanction law)
fines the taxpayer for the same act, can one natural person pay both fines? What do the two add up to in 2026? And
does the lighter regime ever reach the graver conduct?

`UaLaw/Rules/DoubleSanction.lean` holds each amount as one row with its article, anchor and quote, as in Deadlines and
Ages. `tools/rules-double.ts` checks that each of the 34 row quotes is found word for word in its paragraph, under its
article, states exactly the row's numbers and names exactly the row's unit. It checks 40 more quotes for the facts
behind the verdicts, each tied to the Lean snippet that encodes it, and 5 absences (below). A planted error (a 2 to 3
band changed to 2 to 4, a unit swapped, 200 % changed to 100 %) fails the check.

```sh
node tools/rules-double.ts                                      # quote check, exits 1 on any miss
PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.DoubleSanction # 23 theorems, no sorry, no native_decide
```

Sources, all from the Rada archive in build/ogd: КУпАП (8073-10, edition 15.11.2026), Податковий кодекс (2755-17,
28.11.2026), Митний кодекс (4495-17, 23.10.2026), Закон "Про застосування реєстраторів розрахункових операцій"
(265/95-вр, 26.06.2026), Закон 3817-IX on alcohol, tobacco and fuel (register 3817-20, 01.11.2026), the Constitution
(254к/96-вр), the 2026 budget law 4695-IX (register 4695-20). Anchors are paragraph anchors on
zakon.rada.gov.ua/laws/show/<register number>.

**Measured** means proved in Lean from the hand encoding, with the words it rests on found verbatim by the checker.
**Inferred** is a reading the text does not state in so many words. **Assumption** is a modelling choice.

## The units (measured)

* НМДГ in a fine is 17 UAH (ПК розділ XX підрозділ 1 п. 5, #n8032: "використовується сума в розмірі 17 гривень").
  The same paragraph sets the qualification amount (50 % of the прожитковий мінімум, ПК 169.1.1 #n3917), which in
  2026 is 1,664 UAH (4695-IX ст. 7 #n29: 3,328 UAH). Only the КУпАП 164 note on "доходу у великих розмірах" (#n3189)
  uses it here: 1,000 НМДГ = **1,664,000 UAH**. Every fine uses 17 UAH, as in docs/thresholds-notes.md.
* МЗП 2026: 8,647 UAH (4695-IX ст. 8 #n34). 3817-IX ст. 73 (#n2083) takes the МЗП "на 1 січня звітного (податкового)
  року, в якому виявлено порушення"; assumption: found in 2026.

## The rules on double liability (measured)

* Constitution ст. 61 (#n4371): "Ніхто не може бути двічі притягнений до юридичної відповідальності одного виду за
  одне й те саме правопорушення." ПК 112.4 (#n17923) says the same for tax offences.
* ПК 111.1 (#n2356 to #n2358) names the kinds: "фінансова", "адміністративна", "кримінальна". КУпАП and МК fines are
  administrative (МК 458 #n3708: "Порушення митних правил є адміністративним правопорушенням"); ПК, 265/95-вр ст. 17
  (#n182) and 3817-IX ст. 73 (#n2084) impose "фінансові санкції". So every pair below joins two different kinds, and
  ст. 61 bars none of them (`kinds`, `constitution_61_bars_none`, `none_barred`).
* ПК 111.3 (#n17914): financial liability "за податкове правопорушення не звільняє фізичну особу чи посадових
  (службових) осіб юридичної особи у передбачених законом випадках від юридичної відповідальності інших видів". This
  is an express statement that the two kinds are meant to add up. It speaks of a tax offence, so the model applies it
  where the financial fine is in the Tax Code (`expressAllowance`). Inferred: a 265/95-вр or 3817-IX fine is not a
  "податкове правопорушення" in the sense of ПК 109.1 (#n2351), which ties it to acts this Code provides for.
* МК 282 ч. 3 (#n2364): for misuse of customs benefits by enterprises, ПК 123 applies "незалежно від притягнення їх
  посадових осіб до адміністративної відповідальності, передбаченої цим Кодексом". A second express link.
* ПК 113.8 (#n17959): one financial sanction per tax offence. It does not touch an administrative fine.
* КУпАП ст. 9 (#n61) yields only to criminal liability; КУпАП ст. 2 (#n33) sends customs offences to the МК. Neither
  says anything about a financial fine.

## The pairs

"ФОП" is a фізична особа - підприємець: one natural person who is a "громадянин" in КУпАП and МК 459 and the taxpayer or
"суб'єкт господарювання" in the financial laws. Amounts are 2026 UAH, the КУпАП side for a natural person.

| # | Act | КУпАП or МК (administrative) | Financial | One person fined twice? | Verdict |
|---|---|---|---|---|---|
| 1 | Income report not filed or late | КУпАП 163^4 (#n1332, #n1333): officials and "громадян - суб'єктів підприємницької діяльності"; 34 to 51 (#n1333), repeat 51 to 85 (#n1335) | ПК 119.1 (#n2389): the tax agent; 1,020 (#n2390), repeat 2,040 (#n2392) | Yes, a ФОП paying income to individuals | Designed (ПК 111.3) |
| 2 | Tax records not kept | КУпАП 163^1 (#n1314): "керівниками та іншими посадовими особами"; 85 to 170 (#n1315), repeat 170 to 255 (#n1317) | ПК 121.1 (#n2409): the taxpayer; 1,020 (#n2410), repeat 2,040 (#n2412) | Depends on the reading (below) | Strict: separate persons. Loose: designed |
| 3 | Tax not paid on time | КУпАП 163^2 (#n1320): officials only; 85 to 170 (#n1321), repeat 170 to 255 (#n1323) | ПК 124.1 (#n2425): the taxpayer; 5 % of the debt to 30 days late (#n2426), 10 % beyond (#n17984) | No: КУпАП 163^2 never reaches a ФОП | Separate persons |
| 4 | Sale not rung through the cash register | КУпАП 155^1 (#n1222, #n1223): "на осіб, які здійснюють розрахункові операції" 34 to 85, officials 85 to 170; repeat 85 to 170 and 170 to 340 (#n1225) | 265/95-вр ст. 17 п. 1 (#n182, #n183): the business; 100 % of the sale (#n348), 150 % for each later one (#n349) | Yes, a ФОП at their own till | **Candidate** |
| 5 | Alcohol or tobacco sold without a licence | КУпАП 164 ч. 1 (#n1388): anyone; 17,000 to 34,000 (#n1389), graver (repeat or large income) 34,000 to 85,000 (#n1391); plus confiscation | 3817-IX ст. 73 ч. 2 п. 13 (#n2097): the business; 200 % of the goods' value, at least 3 МЗП = 25,941 | Yes, a ФОП retailer | **Candidate** |
| 6 | Fuel sold at retail without a licence | КУпАП 164 ч. 1, as above | 3817-IX ст. 73 ч. 2 п. 22 (#n2106): 45 МЗП = 389,115 | Yes | **Candidate** |
| 7 | Excise warehouse not registered in the fuel system | КУпАП 164 (#n3187): storing or selling fuel or spirit through it; 17,000 to 34,000 (#n3188) plus confiscation | ПК 128^1.2 (#n15517): the warehouse keeper; 1,000,000 (#n15518), repeat 2,000,000 (#n15520) | Yes if the keeper is a ФОП (ПК 14.1.224 #n714: "суб’єкт господарювання") | Designed (ПК 111.3) |
| 8 | Customs benefit used for another purpose | МК 485 ч. 1 (#n4574): citizens, or officials of an enterprise (МК 459 #n3712); 50 to 150 % of the unpaid customs payments (#n3816) | ПК 123.4 (#n17978): the taxpayer; 100 % of the sums (#n17979), 200 % if intentional (#n17981) | Yes, a ФОП importer | Designed (МК 282 ч. 3 for enterprises, ПК 111.3) |

Measured: `kupap_2026`, `financial_2026`, `same_person`, `verdicts`, `candidates`. The "who" column is the hand reading
of each article's subject, checked word for word; for a ФОП it is inferred (КУпАП 155^1 "осіб, які здійснюють
розрахункові операції" includes a ФОП at their own till; МК 459 "громадяни" includes a ФОП importer).

### The КУпАП 163^1 reading

"Відсутність податкового обліку, порушення керівниками та іншими посадовими особами підприємств ... встановленого
законом порядку ведення податкового обліку" (#n1314). Read strictly, "керівниками та іншими посадовими особами" is the
subject of both clauses and a ФОП is never fined: the pair falls on separate persons. Read loosely, "Відсутність
податкового обліку" has no named subject and reaches anyone, a ФОП included: then a ФОП with no records pays up to 170
UAH under КУпАП and 1,020 UAH under ПК 121.1. Either way ПК 111.3 covers it, so it is never a candidate.

### Not paired

* КУпАП 163^4's first clause, "Неутримання або неперерахування до бюджету сум податку на доходи фізичних осіб"
  (#n1332), had its Tax Code twin in ПК 127, repealed by 466-IX (#n2441). The Tax Code now reaches it only through the
  general assessment fines of ст. 123, so it is not paired here.
* 265/95-вр ст. 18 (currency exchange) against КУпАП 155^1 ч. 3 and 4: banks and their agents only, no ФОП.

## Combined maximum for one ФОП, 2026 (measured)

`combined_fixed`, `combined_cash`, `combined_licence_alcohol`, `combined_customs`, `examples_2026`. Fines only:
confiscation under КУпАП 164 and МК 461 is left out.

| Pair | Basic form | Graver form |
|---|---|---|
| 1 Income report | 51 + 1,020 = **1,071** | 85 + 2,040 = **2,125** |
| 2 Tax records (loose reading only) | 170 + 1,020 = **1,190** | 255 + 2,040 = **2,295** |
| 4 Cash register, sale of S | 85 + S (a 1,000 UAH sale: **1,085**) | 170 + 1.5 S (**1,670**) |
| 5 Alcohol or tobacco, goods worth V | 34,000 + max(2 V, 25,941) (V = 10,000: **59,941**) | 85,000 + the same (**110,941**) |
| 6 Retail fuel | 34,000 + 389,115 = **423,115** | 85,000 + 389,115 = **474,115** |
| 7 Excise warehouse | 34,000 + 1,000,000 = **1,034,000** | 34,000 + 2,000,000 = **2,034,000** |
| 8 Customs benefit, U kept | 1.5 U + U (U = 100,000: **250,000**) | 1.5 U + 2 U (**350,000**) |

Assumption for pair 8: the unpaid customs payments and the sums kept by the benefit are the same base.

## The lighter regime reaching the graver conduct (measured)

* **Repeat under КУпАП, first offence under ПК** (`graver_admin_below_basic_fin`). A repeat within the year is graver,
  yet КУпАП fines it at most 85 UAH (163^4) or 255 UAH (163^1), while the Tax Code fines the first offence 1,020 UAH.
* **Licences** (`graver_admin_below_basic_fin`, `licence_alcohol_large`). КУпАП 164 ч. 2 covers the graver forms,
  repeat or "доходу у великих розмірах" (from 1,664,000 UAH), at most 85,000 UAH. 3817-IX fines the basic act of retail
  fuel without a licence 389,115 UAH, and alcohol at least 200 % of the goods: from 3,328,000 UAH once the income is
  large (assumption: the goods sold are worth at least the income).
* **Excise warehouse**. КУпАП 164 (#n3187) fines storing or selling fuel through an unregistered warehouse, which is
  graver than ПК 128^1.2's bare "Відсутність ... реєстрації". The graver conduct costs at most 34,000 UAH; the lesser
  one 1,000,000 UAH.
* **Customs** (`customs_intent_lighter`). МК 485 needs intent ("з метою"), but its top, 150 %, is below ПК 123.5's
  200 % for the same intentional misuse.
* **Thresholds, not findings** (`cash_threshold`, `nonpayment_threshold`). At the till, the repeat КУпАП fine (170
  UAH) is below the first financial sanction exactly when the sale is above 170 UAH. For non-payment the official's
  repeat fine (255 UAH) is below the company's 5 % once the late debt reaches 5,100.20 UAH. Pair 3 falls on separate
  persons, so this compares the two regimes, not one bill.

None of these is a defect by itself: the two regimes punish different people or different kinds, and the Tax Code's
fines are sized for the business. They show that КУпАП's ladders (repeat, large income) do not track the size of the
financial fine for the same act.

## Deliberate design and candidates

**Designed** (a text says the second fine is meant):

* Pairs 1, 7 and 8, and pair 2 under the loose reading: the financial fine is in the Tax Code, and ПК 111.3 says it
  "не звільняє фізичну особу" from other kinds. Pair 8 also has МК 282 ч. 3.
* Pairs 2 (strict reading) and 3 fine two different persons: the company pays ПК, its official pays КУпАП. ПК 111.3
  names exactly this ("посадових (службових) осіб юридичної особи").
* 265/95-вр ст. 26 (#n224) is the same design for the cash register: the business pays ст. 17, "Посадові особи та
  працівники торгівлі" answer "до адміністративної відповідальності згідно із законом".

**Candidates** (`candidates`): one natural person, two fines for one act, and no text either bars it or says it is
meant.

1. **Cash register, ФОП at the till** (pair 4). 265/95-вр ст. 17 fines the ФОП as a business; КУпАП 155^1 fines "осіб,
   які здійснюють розрахункові операції", which a ФОП ringing their own sale is. ст. 26 links the two fines only for
   officials and workers. ПК 111.3 is about tax offences, and 265/95-вр is a separate law (inferred). The checker
   confirms that 265/95-вр ст. 17, 20 and 25 and КУпАП 155^1 say nothing about the other fine.
2. **Alcohol or tobacco without a licence, ФОП retailer** (pair 5). КУпАП 164 ч. 1 and 3817-IX ст. 73 ч. 2 п. 13
   both fine the same sale. 3817-IX ст. 73 ч. 1 (#n2082) says only "притягаються до відповідальності згідно із
   законом"; the checker confirms ст. 73 has no "незалежно від" or "не звільняє" link and КУпАП 164 does not mention
   the financial fine. КУпАП 164 also confiscates the money earned, so the ФОП can lose the takings and pay twice their
   value on top.
3. **Retail fuel without a licence, ФОП** (pair 6). Same texts, п. 22.

Constitution ст. 61 does not settle any of the three: the kinds differ. Whether ПК 111.3 reaches 265/95-вр and 3817-IX
fines (both are applied by the tax authorities, and 3817-IX ст. 73 ч. 4 #n2135 has them collected "у порядку,
визначеному Податковим кодексом України") is the open question that would turn them into designed doubles. Not checked
against court practice.

## Absences the verdicts rest on (measured by the checker)

* 265/95-вр ст. 17, 20, 25: no "незалежно від притягнення", no "не звільняє ... відповідальності", no "адміністративна
  відповідальність".
* 3817-IX ст. 73: the same.
* КУпАП 155^1 and 164: no mention of a financial fine, the Tax Code or 265/95-вр.
* ПК ст. 127 still repealed.

## Audit 28 (independent, adversarial)

No claim refuted. Corrections:
- The reason ПК 111.3 does not reach 265/95-вр and 3817-IX fines is not ПК 109.1 (its "(у випадках, прямо
  передбачених цим Кодексом)" qualifies "винне", not the scope). It is ПК 14.1.265 #n779, 109.2 #n2352 and the title of
  art. 112 #n2361, which set "податкове правопорушення" apart from "порушення іншого законодавства". The 109.1 context
  row in tools/rules-double.ts carries the old rationale; read it with this note.
- ПК 111.1 #n2356 and 111.2 para. 2 #n17913 apply the financial, administrative and criminal kinds to breaches of
  "іншого законодавства, контроль за дотриманням якого покладено на контролюючі органи": a general design text that
  covers 265/95-вр and 3817-IX, though not a "не звільняє" clause tying the two fines together.
- Pair 4 has a territorial limit: 265/95-вр розділ II п. 14 #n484 exempts sales on occupied and combat territories from
  that law but not from КУпАП 155^1, so only one fine falls there. A temporary ФОП rate (п. 15 #n490) expired 31.07.2025.
- "No pair is barred" holds for Ukrainian texts only. From memory, not checked here: the ECHR's ne bis in idem case
  law (Protocol 7 art. 4; Engel, Zolotukhin, A and B v Norway) looks at substance, not at what a state calls the kinds,
  and could bar pairing a large КУпАП 164 fine with a 3817-IX fine.
- Amounts: 5 random rows and the pair 5 and 6 maxima (59,941; 423,115 UAH) recomputed and confirmed.
