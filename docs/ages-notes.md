# Age thresholds: who gains or loses a capacity or a duty, and when

`UaLaw/Rules/Ages.lean` encodes the ages at which a person gains or loses a legal capacity or duty across twelve acts:
the Civil Code (ЦК, 435-15, archive edition 05.08.2026), the Family Code (СК, 2947-14, 05.08.2026), the Criminal Code
(КК, 2341-14, 28.11.2026), the Code of Administrative Offences (КУпАП, 8073-10, 15.11.2026), the Labour Code (КЗпП,
322-08, 04.11.2026), the Law on Protection of Childhood (2402-14, 06.08.2026), the Law on Military Duty and Military
Service (2232-12, 06.08.2026), the Law on Mobilisation Preparation and Mobilisation (3543-12, 31.07.2026), the
Constitution (254к/96-вр, 01.01.2020), the Electoral Code (396-20, 22.10.2026), the Law on Civil Service (889-19,
11.12.2026) and the Law on Road Traffic (3353-12, 23.10.2026). It then proves each act's numbers, how they interact,
and where two acts give different answers.

`node tools/rules-ages.ts` reads the 55 rows of `table` straight from the Lean file. A row is one age (`r`) or a band
"від N до M" (`r2`), with the article, the paragraph anchor and a quote. The check fails unless the quote is found word
for word in that paragraph, the paragraph sits under that article, and the ages the quote states (as `agesOf` in the
checker reads them: a number in digits or words followed by "років"/"року" or glued to "-річного") are exactly the
row's. 23 more quotes back the non-numeric facts (which crimes КК 22 lists, which categories a licence bracket names,
who may change which part of a name), each with the Lean snippet that encodes it, and three checks back absences (КК
22 does not list fraud; СК 149 gives a 14 year old with parental consent only the patronymic; 2402-14 ст. 21 names no
hiring age below 15). Current run: 81 checks pass. A changed number (КЗпП 15 to 14), a wrong article (СК 23 for 22), an
edited quote, a band entered as one age, and a category dropped from a Lean bracket were each caught.

`agesOf` cannot tell an age from a duration ("протягом трьох років" reads as 3) and reads "15-17-річного" as 17, so
quotes are cut to hold only the ages they are about. ConstNumbers (voting, MP, President) and Deferral (mobilisation)
already quote some of the same paragraphs; this module repeats them so the ages sit in one table.

Anchors are paragraph anchors in the official HTML: `ЦК 34 #n214` is zakon.rada.gov.ua/laws/show/435-15#n214. Build:
`PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.Ages` (seconds; no `sorry`, no `native_decide`). 26 theorems.

**Measured** means proved by Lean from the hand encoding, with the words it rests on found verbatim by the checker.
**Inferred** is a conclusion the text does not state. **Assumption** is a modelling choice the text does not make.

## The ages (measured)

| Act | What | Age | Where | Quote |
|---|---|---|---|---|
| ЦК | малолітня (partial capacity) | under 14 | 31 #n188 | "яка не досягла чотирнадцяти років (малолітня особа)" |
| ЦК | неповнолітня (incomplete capacity), disposes of earnings | 14 to 18 | 32 #n194, #n195 | "у віці від чотирнадцяти до вісімнадцяти років (неповнолітня особа)" |
| ЦК | full capacity, majority | 18 | 34 #n214 | "яка досягла вісімнадцяти років (повноліття)" |
| ЦК | full capacity by marriage | any age at marriage | 34 #n215 | "яка не досягла повноліття, вона набуває повної цивільної дієздатності з моменту реєстрації шлюбу" |
| ЦК | full capacity granted to a worker, an entrepreneur | 16 | 35 #n219, #n221 | "яка досягла шістнадцяти років і працює за трудовим договором" |
| ЦК | full capacity granted to a parent | 14 (неповнолітня) | 35 #n219 | "неповнолітній особі, яка записана матір'ю або батьком дитини" |
| ЦК | own liability for harm | 14 to 18 | 1179 #n5520 | "(у віці від чотирнадцяти до вісімнадцяти років) відповідає за завдану нею шкоду самостійно" |
| ЦК | name change: freely / with consent | 16 / 14 | 295 #n1613, #n1614 | "досягла шістнадцяти років, має право на власний розсуд"; "досягла чотирнадцяти років ... за згодою батьків" |
| СК | малолітня / неповнолітня | under 14 / 14 to 18 | 6 #n48, #n49 | "до досягнення нею чотирнадцяти років"; "від чотирнадцяти до вісімнадцяти років" |
| СК | going to court alone | 14 | 18 #n96 | "який досяг чотирнадцяти років, має право на безпосереднє звернення до суду" |
| СК | marriage age | 18 | 22 #n128 | "встановлюється у вісімнадцять років" |
| СК | marriage by a court's decision | 16 | 23 #n133 | "особи, яка досягла шістнадцяти років, за рішенням суду" |
| СК | name change: freely / patronymic with consent | 16 / 14 | 149 #n712, #n1611 | "має право змінити своє по батькові за згодою батьків" |
| СК | chooses her own home when parents live apart | 14 | 160 #n770 | "дитини, яка досягла чотирнадцяти років, визначається нею самою" |
| КК | criminal liability | 16 | 22 #n101 | "виповнилося шістнадцять років" |
| КК | criminal liability for listed crimes | 14 to 16 | 22 #n102 | "у віці від чотирнадцяти до шістнадцяти років ... лише за" |
| КУпАП | administrative liability | 16 | 12 #n68 | "шістнадцятирічного віку" |
| КУпАП | measures of influence instead (except listed offences) | 16 to 18 | 13 #n70, #n71 | "віком від шістнадцяти до вісімнадцяти років" |
| КУпАП | parents fined for a child's offence | 14 to 16 | 184 #n1819 | "неповнолітніми віком від чотирнадцяти до шістнадцяти років" |
| КЗпП | "неповнолітні" | under 18 | 187 #n1033 | "особи, що не досягли вісімнадцяти років" |
| КЗпП | hiring; with a parent's consent; students on light work | 16; 15; 14 | 188 #n1036, #n1037, #n1038 | "молодше шістнадцяти років"; "досягли п'ятнадцяти років"; "чотирнадцятирічного віку" |
| КЗпП | domestic worker | 16 | 173^2 #n1920 | "не досягла 16-річного віку" |
| КЗпП | heavy, harmful, underground work | 18 | 190 #n1043 | "молодше вісімнадцяти років на важких роботах" |
| 2402-14 | child | under 18 | 1 #n10 | "особа віком до 18 років (повноліття)" |
| 2402-14 | hiring; with a parent's consent | 16; 15 | 21 #n228 | "становить 16 років"; "досягли 15-річного віку" |
| 2402-14 | business | 16 | 22 #n243 | "досягли 16-річного віку, мають право займатися підприємницькою діяльністю" |
| 2232-12 | registration as a conscript | the year one turns 17 | 14 #n1730 | "виповнюється 17 років" |
| 2232-12 | basic military service | 18 to 25 | 15 #n1758 | "виповнилося 18 років, та старші особи, які не досягли 25-річного віку" |
| 2232-12 | conscript register | to 25 | 37 #n2099 | "віком до 25 років" |
| 2232-12 | reserve, first category / limit (rank and file) / top officers | 35 / 60 / 65 | 28 #n594, #n595, #n607 | "до 35 років"; "до 60 років"; "до 65 років" |
| 2232-12 | service limit in a special period | 60 | 22 #n2476 | "до 60 років" |
| 2232-12 | contracts from 60 in martial law | 60 | 20 #n2425 | "особи віком від 60 років" |
| 2232-12 | one-year contracts in martial law | 18 to 25 | 23 #n1870 | "віком від 18 до 25 років" |
| 3543-12 | carry a registration document during mobilisation (men) | 18 to 60 | 22 #n630 | "віком від 18 до 60 років" |
| 3543-12 | no call-up after basic service | to 25 | 23 #n670 | "до досягнення 25-річного віку" |
| Constitution / Electoral Code | vote | 18 | 70 #n4394 / 7 #n46 | "вісімнадцяти років" / "18 років" |
| Constitution / Electoral Code | MP | 21 | 76 #n5012 / 134 #n1560 | "двадцяти одного року" |
| Constitution / Electoral Code | President | 35 | 103 #n4606 / 75 #n772 | "тридцяти п'яти років" |
| 889-19 | men under 60 who did not serve may not enter | 60 | 19 #n1666 | "віком до 60 років, яка не пройшла військову службу" |
| 889-19 | out at; kept at most to | 65; 70 | 83 #n2072, #n1618 | "65-річного віку"; "70-річного віку" |
| 3353-12 | licence A1, A / B1, B, C1, C, T / BE, C1E, CE / D1, D, D1E, DE, T | 16 / 18 / 19 / 21 | 15 #n206 to #n209 | "16-річного віку", "18-річного", "19-річного", "21-річного" |

Proved: `cc_ages`, `fc_ages`, `liability_ages`, `work_ages`, `military_ages`, `public_ages`, `road_ages` (each act's
numbers); `table_keys_unique` (no act states two ages for one key); `majority_is_18` (ЦК 34, КЗпП 187, 2402-14 ст. 1
and СК 6 all end childhood at 18, and the marriage and voting ages equal it).

## Interactions (measured)

1. **Marriage and full capacity.** Everyone the Family Code lets marry gets full civil capacity on marriage: ЦК 34 ч. 2
   #n215 has no age condition (`marriage_gives_full`). Below 18 marriage needs a court's decision and 16 years (СК 23
   #n133), the same 16 as the work and business routes of ЦК 35 (`marriage_before_18`). The brief named ЦК 35 for this;
   the marriage rule is ЦК 34 ч. 2, ЦК 35 is the grant by a guardianship body or court.
2. **The earliest full capacity is 14, for a parent.** ЦК 35 ч. 1 #n219 lets a "неповнолітній особі, яка записана
   матір'ю або батьком дитини" be granted full capacity, so from 14. A 13 year old parent has no route, cannot marry,
   and a 15 year old hired with consent under КЗпП 188 is not yet eligible by work (`earliest_full_capacity`).
3. **Hiring ages and earnings.** Anyone КЗпП 188 lets be hired may dispose of her own earnings under ЦК 32 ч. 1 п. 1: the
   youngest lawful hire (14, students on light work, #n1038) is exactly the age ЦК 32 gives that right
   (`hired_disposes`, `youngest_hire_is_capacity_age`). Business at 16 in 2402-14 ст. 22 and ЦК 35 ч. 3
   (`business_at_16`).
4. **14 and 15 year olds: criminal for the grave form, nothing for the petty one.** КК 22 ч. 2 #n102 lists theft (185)
   and hooliganism (296), so a 14 or 15 year old answers criminally for them. Their petty forms (КУпАП 51 "дрібне
   викрадення ... шляхом крадіжки, шахрайства", 173 "дрібне хуліганство") are administrative, and КУпАП 12 starts at 16:
   the child answers for nothing, and КУпАП 184 ч. 3 #n1819 fines the parents. Fraud is not on КК 22's list, so in both
   forms it falls to the parents (184 ч. 4 #n1821 for the criminal form) (`window_14_15`). From 16 the person answers
   personally for every form (`from_16_personal`); from 14 something always follows (`from_14_covered`). Inferred: by
   design, the criminal list is about gravity and КУпАП keeps one age.
5. **Military duty and voting.** Registration comes in the year one turns 17 (2232-12 14 #n1730), a year before the vote.
   Basic service starts at 18, the voting age, so every person sent to it can vote (`conscript_voter`); it ends at 25,
   where the conscript register (37 #n2099) and the exemption from call-up after basic service (3543-12 23 #n670) end.
   The duty to carry a document runs from 18 to 60 (3543-12 22 #n630), and 60 is the reserve limit for rank and file
   (2232-12 28 #n595), the service limit in a special period (22 #n2476) and the civil service bar for men who did not
   serve (889-19 19 #n1666) (`military_vs_vote`).
6. **Licences and administrative liability.** The youngest licence (A1, A at 16) is the age of administrative
   liability, so every licence holder answers under КУпАП; КУпАП 13 ч. 2 #n71 puts the traffic offences of 121 to 127
   and 130 on general grounds from 16 (`licence_holders_liable`).

## Findings (two ages for the same capacity, no visible reason in the text)

1. **3353-12 ст. 15 gives category T two ages.** The 18-year paragraph #n207 names "(категорії B1, B, C1, C, T), за
   винятком автобусів, трамваїв і тролейбусів"; the 21-year paragraph #n209 names "автобусами, трамваями і
   тролейбусами (категорії D1, D, D1E, DE, T)". Every other category has one age (`category_t_two_ages`). The article
   was restated as a whole by 586-VI of 24.09.2008 (#n221). Inferred: the T in the 18-year bracket was meant for
   "колісними тракторами" in the same paragraph, but the law uses T for trams and trolleybuses in the 21-year bracket,
   and the 18-year paragraph excludes exactly those vehicles. Read as written, a person of 18 may be granted category T
   and must be 21 to be granted it.
2. **ЦК 295 and СК 149 give a 14 year old with her parents' consent different rights over her name.** ЦК 295 ч. 2
   #n1614: "прізвище та (або) власне ім’я, та (або) по батькові за згодою батьків". СК 149 ч. 2 #n1611: only "своє по
   батькові за згодою батьків", while the next paragraph #n1612 lets a child under curatorship change all three with
   the curator's consent. So under СК a 15 year old with parents can change only the patronymic, one with a curator all
   three; under ЦК both can change all three (`name_change_differs`). Both texts were restated by the same law, 942-IX
   of 03.11.2020 (#n6483, #n1610). At 16 the two codes agree. Inferred: a drafting slip in one of the two restatements;
   which one is meant is not in the text.
3. **2402-14 ст. 21 has no 14-year rule.** КЗпП 188 ч. 3 #n1038 lets a student of 14 be hired for light work with a
   parent's consent; 2402-14 ст. 21 ч. 2 #n228 says "Вік, з якого допускається прийняття дитини на роботу, становить
   16 років" and makes an exception only for 15 (`student_at_14`). Weak: ст. 21 ч. 1 #n227 leaves "порядок застосування
   праці дітей" to labour legislation, which is the likely reconciliation. The ages paragraph has no amendment note;
   КЗпП 188 was last amended by 2215-IX of 21.04.2022 (#n1039).
4. **Under 14, no rule answers for a petty deed.** КУпАП 12 starts personal liability at 16 and 184 ч. 3 #n1819 fines
   parents only for offences by 14 and 15 year olds; nothing in КУпАП makes anyone answer for a 13 year old's petty theft
   or petty hooliganism (`under_14`). For the criminal form, КУпАП 184 ч. 4 #n1821 fines parents for deeds by
   "неповнолітніми" below the age of criminal liability: КЗпП 187 #n1033 uses the word for everyone under 18, ЦК 32 and
   СК 6 #n49 only for 14 to 18. Read the ЦК way, a 13 year old's theft also reaches no one; read the КЗпП way, the
   parents are fined. The general duty of upbringing (184 ч. 1 #n1815) may still apply to the parents in either case.
   Inferred: the gap in the petty case is likely deliberate (no liability for малолітні); the word's two meanings are not.

## Differences by design (not findings)

* **Emancipation does not make a person "повнолітній".** A married or emancipated 16 year old has full civil capacity
  (ЦК 34 ч. 2, 35) but stays under the voting age (18), the car licence age (18) and the civil service entry condition
  "повнолітні громадяни" (889-19 19 #n277), and КУпАП 13 still applies to her until 18. Each act ties its right to age,
  not to capacity.
* **Domestic work has no 15-year exception** (КЗпП 173^2 #n1920: 16), unlike ordinary hiring (188: 15 with consent).
* **Two definitions of "minor".** ЦК 32, СК 6: неповнолітня is 14 to 18; КЗпП 187 and 2402-14 ст. 1: under 18. Each
  code defines it for its own purposes; it matters only where another act borrows the word (finding 4).
* **No upper age for contracts in martial law.** 2232-12 20 #n2425 admits people from 60, and 22 ч. 3 #n2479 sets no
  service limit for them: a deliberate wartime exception to the 60 limit.
* **КК 22 lists crimes, КУпАП lists none below 16.** The criminal age drops to 14 for grave crimes; the administrative
  age stays at 16 for all offences, with the parents' fine in between (interaction 4).
* **Constitution and Electoral Code agree** on 18, 21 and 35 (`public_ages`; also in ConstNumbers).

## Assumptions

* Ages are whole years on the day that matters. "Досяг N" is `N ≤ age`; "до N", "молодше N", "не досягла N" is
  `age < N`; "від N до M" is `N ≤ age < M`.
* A deed is a crime or an administrative offence, not both; the value threshold between КУпАП 51 and КК 185 is left to
  UaLaw/Rules/Thresholds.lean.
* Registration "у рік ... виповнюється 17 років" is modelled as the age 17.

## Audit 25 (independent, adversarial)

1. Category T at two ages: confirmed. The Law defines no categories; the traffic rules (ПДР, 1306-2001-п) п. 2.13 #n220
   define "Т - трамваї та тролейбуси", which the 18-year list (#n207) excludes. The tractor reading is inferred.
2. Name change at 14: qualified. Same situation, no conflict: СК 149 ч. 2 is silent on surname and name, and СК 8
   #n63 sends what the Family Code leaves open to the Civil Code (ЦК 295, all three). Part 3 diverges the same way
   (ЦК #n1616 all three, СК #n1613 only the patronymic). A drafting divergence.
3. Hiring at 14: qualified. КЗпП 188 itself has the shape "16, then exceptions for 15 and 14"; 2402-14 ст. 21 ч. 1
   #n227 defers to labour law.
4. КУпАП 184 ч. 4 and a 13 year old: qualified, and reframed. Inside КУпАП the word means 14 to 18 (ч. 1 says
   "малолітніх та/або неповнолітніх"; 173^4 adds "малолітніми"). КЗпП 187 applies only in labour relations. The broad
   meaning that matters is КПК 3 п. 12 #n402 ("неповнолітня особа - малолітня особа, а також ..."), so the ambiguity
   sits between КУпАП and КПК.
