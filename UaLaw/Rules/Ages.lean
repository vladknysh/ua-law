/-!
# Age thresholds: when a person gains or loses a capacity or a duty

Hand-encoded from the official texts in the Rada archive: the Civil Code (ЦК, 435-15, edition 05.08.2026), the Family
Code (СК, 2947-14, 05.08.2026), the Criminal Code (КК, 2341-14, 28.11.2026), the Code of Administrative Offences
(КУпАП, 8073-10, 15.11.2026), the Labour Code (КЗпП, 322-08, 04.11.2026), the Law on Protection of Childhood
(2402-14, 06.08.2026), the Law on Military Duty and Military Service (2232-12, 06.08.2026), the Law on Mobilisation
Preparation and Mobilisation (3543-12, 31.07.2026), the Constitution (254к/96-вр), the Electoral Code (396-20,
22.10.2026), the Law on Civil Service (889-19, 11.12.2026) and the Law on Road Traffic (3353-12, 23.10.2026).
Notes in plain words: docs/ages-notes.md.

Every age sits in one row of `table`, next to the article, the paragraph anchor and a verbatim quote. A row is one
age (`r`) or a band "від N до M" (`r2`). tools/rules-ages.ts reads the rows from this file and fails unless each quote
is found word for word in the paragraph with that anchor, under that article, and the ages the quote states (as its
`agesOf` reads them) are exactly the row's: `[n]` for `r`, `[lo, hi]` for `r2`. Other facts the model relies on
(which crimes a 14 year old answers for, which categories a licence covers, who may change which part of a name) are
quoted in the checker with the Lean snippet that encodes them.

## Assumptions (not in the text)

* Ages are whole years on the day that matters (the day of the act, of the vote, of hiring).
  "Досяг N років" is `N ≤ age`; "до N років", "молодше N років", "не досягла N років" is `age < N`.
* "Від N до M років" is `N ≤ age < M`, as ЦК 32 and ЦК 34 together use it (14 to 18, then 18 is majority).
* A deed is either a crime or an administrative offence, never both: the model does not decide the value thresholds
  between КУпАП 51 and КК 185 (UaLaw/Rules/Thresholds.lean does).
-/
namespace UaLaw.Rules.Ages

inductive Act | cc | fc | kk | kupap | kzpp | child | mil | mob | constitution | ec | cs | road
  deriving DecidableEq, Repr

/-- What an age row decides. Bands carry both ends in the row (`r2`). -/
inductive Key
  /-- Below this age a person is малолітня (ЦК 31, СК 6 ч. 2). -/
  | childBelow
  /-- 14 to 18: неповнолітня (ЦК 32, СК 6 ч. 3); ЦК 1179: answers for harm on her own. -/
  | minorBand | tortOwn
  /-- Majority: full capacity (ЦК 34), the end of childhood (2402-14 ст. 1), КЗпП 187's "неповнолітні". -/
  | majority
  /-- ЦК 35: full capacity granted to a worker, or to one who wants to run a business; 2402-14 ст. 22: business. -/
  | emancipationWork | emancipationBusiness | business
  /-- ЦК 295, СК 149: change one's own name freely, or with consent. -/
  | nameOwn | nameConsent
  /-- СК 22, 23: marriage age, and the court's permission. СК 18: going to court alone. СК 160: choosing a home. -/
  | marriage | marriageByCourt | courtAccess | residenceOwn
  /-- КК 22: criminal liability in general, and for the listed crimes. -/
  | criminal | criminalListed
  /-- КУпАП 12, 13: administrative liability, and the band with measures of influence; 184: parents fined. -/
  | admin | adminMeasures | parentsFine
  /-- КЗпП 188 and 2402-14 ст. 21: hiring age, with a parent's consent, students on light work; КЗпП 173^2 domestic
  work; КЗпП 190 heavy work. -/
  | work | workConsent | workStudentLight | domesticWorker | heavyWork
  /-- 2232-12: registration as a conscript, basic service, the conscript register, reserve categories and limits,
  service limit in a special period, contracts from 60 in martial law, one-year contracts. -/
  | registration | basicService | conscriptUntil | reserveFirst | reserveLimit | reserveLimitTopOfficer
  | serviceLimitSpecial | contractFrom60 | contractOneYear
  /-- 3543-12: men who must carry a registration document; no call-up after basic service. -/
  | carryDocs | mobilisationAfterBasic
  /-- Constitution and Electoral Code: voting, MP, President. -/
  | vote | mp | president
  /-- 889-19: civil service age limit, its extension, the bar on men who did not serve. -/
  | civilServiceLimit | civilServiceExtended | civilServiceNoMilitaryBar
  /-- 3353-12 ст. 15: the four licence groups. -/
  | catA | catB | catBE | catD
  deriving DecidableEq, Repr

structure Row where
  act : Act
  key : Key
  n : Nat
  upto : Option Nat
  art : String
  anchor : String
  quote : String

/-- One age. Keep each row on one line: tools/rules-ages.ts parses them. -/
def r (act : Act) (key : Key) (n : Nat) (art anchor quote : String) : Row :=
  { act, key, n, upto := none, art, anchor, quote }

/-- A band "від lo до hi". -/
def r2 (act : Act) (key : Key) (lo hi : Nat) (art anchor quote : String) : Row :=
  { act, key, n := lo, upto := some hi, art, anchor, quote }

def table : List Row := [
  -- ЦК (435-15)
  r .cc .childBelow 14 "31" "n188" "Фізична особа, яка не досягла чотирнадцяти років (малолітня особа), має право",
  r2 .cc .minorBand 14 18 "32" "n194" "фізична особа у віці від чотирнадцяти до вісімнадцяти років (неповнолітня особа) має право",
  r .cc .majority 18 "34" "n214" "Повну цивільну дієздатність має фізична особа, яка досягла вісімнадцяти років (повноліття).",
  r .cc .emancipationWork 16 "35" "n219" "Повна цивільна дієздатність може бути надана фізичній особі, яка досягла шістнадцяти років і працює за трудовим договором",
  r .cc .emancipationBusiness 16 "35" "n221" "Повна цивільна дієздатність може бути надана фізичній особі, яка досягла шістнадцяти років і яка бажає займатися підприємницькою діяльністю.",
  r2 .cc .tortOwn 14 18 "1179" "n5520" "Неповнолітня особа (у віці від чотирнадцяти до вісімнадцяти років) відповідає за завдану нею шкоду самостійно на загальних підставах.",
  r .cc .nameOwn 16 "295" "n1613" "Фізична особа, яка досягла шістнадцяти років, має право на власний розсуд змінити своє прізвище",
  r .cc .nameConsent 14 "295" "n1614" "Фізична особа, яка досягла чотирнадцяти років, має право змінити своє прізвище",
  -- СК (2947-14)
  r .fc .childBelow 14 "6" "n48" "Малолітньою вважається дитина до досягнення нею чотирнадцяти років.",
  r2 .fc .minorBand 14 18 "6" "n49" "Неповнолітньою вважається дитина у віці від чотирнадцяти до вісімнадцяти років.",
  r .fc .courtAccess 14 "18" "n96" "Кожен учасник сімейних відносин, який досяг чотирнадцяти років, має право на безпосереднє звернення до суду",
  r .fc .marriage 18 "22" "n128" "Шлюбний вік для чоловіків та жінок встановлюється у вісімнадцять років.",
  r .fc .marriageByCourt 16 "23" "n133" "За заявою особи, яка досягла шістнадцяти років, за рішенням суду їй може бути надано право на шлюб",
  r .fc .nameOwn 16 "149" "n712" "Дитина, яка досягла шістнадцяти років, має право на власний розсуд змінити своє прізвище",
  r .fc .nameConsent 14 "149" "n1611" "Дитина, яка досягла чотирнадцяти років, має право змінити своє по батькові за згодою батьків.",
  r .fc .residenceOwn 14 "160" "n770" "Якщо батьки проживають окремо, місце проживання дитини, яка досягла чотирнадцяти років, визначається нею самою.",
  -- КК (2341-14)
  r .kk .criminal 16 "22" "n101" "Кримінальній відповідальності підлягають особи, яким до вчинення кримінального правопорушення виповнилося шістнадцять років.",
  r2 .kk .criminalListed 14 16 "22" "n102" "Особи, що вчинили кримінальні правопорушення у віці від чотирнадцяти до шістнадцяти років, підлягають кримінальній відповідальності лише за",
  -- КУпАП (8073-10)
  r .kupap .admin 16 "12" "n68" "Адміністративній відповідальності підлягають особи, які досягли на момент вчинення адміністративного правопорушення шістнадцятирічного віку.",
  r2 .kupap .adminMeasures 16 18 "13" "n70" "До осіб віком від шістнадцяти до вісімнадцяти років, які вчинили адміністративні правопорушення, застосовуються заходи впливу",
  r2 .kupap .parentsFine 14 16 "184" "n1819" "Вчинення неповнолітніми віком від чотирнадцяти до шістнадцяти років правопорушення, відповідальність за яке передбачено цим Кодексом",
  -- КЗпП (322-08)
  r .kzpp .majority 18 "187" "n1033" "Неповнолітні, тобто особи, що не досягли вісімнадцяти років",
  r .kzpp .work 16 "188" "n1036" "Не допускається прийняття на роботу осіб молодше шістнадцяти років.",
  r .kzpp .workConsent 15 "188" "n1037" "можуть, як виняток, прийматись на роботу особи, які досягли п'ятнадцяти років.",
  r .kzpp .workStudentLight 14 "188" "n1038" "у вільний від навчання час по досягненні ними чотирнадцятирічного віку за згодою одного з батьків",
  r .kzpp .domesticWorker 16 "173^2" "n1920" "Не допускається прийняття на роботу домашнім працівником особи, яка не досягла 16-річного віку.",
  r .kzpp .heavyWork 18 "190" "n1043" "Забороняється застосування праці осіб молодше вісімнадцяти років на важких роботах",
  -- Law on Protection of Childhood (2402-14)
  r .child .majority 18 "1" "n10" "дитина - особа віком до 18 років (повноліття)",
  r .child .work 16 "21" "n228" "Вік, з якого допускається прийняття дитини на роботу, становить 16 років.",
  r .child .workConsent 15 "21" "n228" "Діти, які досягли 15-річного віку, можуть прийматися на роботу",
  r .child .business 16 "22" "n243" "Діти, які досягли 16-річного віку, мають право займатися підприємницькою діяльністю",
  -- Law on Military Duty and Military Service (2232-12)
  r .mil .registration 17 "14" "n1730" "громадяни України чоловічої статі, яким у рік взяття на військовий облік виповнюється 17 років",
  r2 .mil .basicService 18 25 "15" "n1758" "яким до дня відправлення на базову військову службу виповнилося 18 років, та старші особи, які не досягли 25-річного віку",
  r .mil .conscriptUntil 25 "37" "n2099" "на військовий облік призовників (крім Служби безпеки України, розвідувальних органів України) віком до 25 років",
  r .mil .reserveFirst 35 "28" "n594" "перший розряд - до 35 років",
  r .mil .reserveLimit 60 "28" "n595" "другий розряд - до 60 років.",
  r .mil .reserveLimitTopOfficer 65 "28" "n607" "вищий офіцерський склад - до 65 років.",
  r .mil .serviceLimitSpecial 60 "22" "n2476" "рядового, сержантського і старшинського складу, молодшого та старшого офіцерського складу - до 60 років",
  r .mil .contractFrom60 60 "20" "n2425" "можуть бути прийняті особи віком від 60 років",
  r2 .mil .contractOneYear 18 25 "23" "n1870" "із числа громадян віком від 18 до 25 років",
  -- Law on Mobilisation (3543-12)
  r2 .mob .carryDocs 18 60 "22" "n630" "громадяни України чоловічої статі віком від 18 до 60 років зобов’язані мати при собі військово-обліковий документ",
  r .mob .mobilisationAfterBasic 25 "23" "n670" "Не підлягають призову на військову службу під час мобілізації до досягнення 25-річного віку військовозобов’язані, які пройшли базову військову службу.",
  -- Constitution (254к/96-вр) and Electoral Code (396-20)
  r .constitution .vote 18 "70" "n4394" "досягли на день їх проведення вісімнадцяти років",
  r .constitution .mp 21 "76" "n5012" "на день виборів досяг двадцяти одного року",
  r .constitution .president 35 "103" "n4606" "досяг тридцяти п'яти років",
  r .ec .vote 18 "7" "n46" "Право голосу мають громадяни України, яким на день голосування виповнилося 18 років.",
  r .ec .mp 21 "134" "n1560" "на день виборів досяг двадцяти одного року",
  r .ec .president 35 "75" "n772" "досяг тридцяти п’яти років",
  -- Law on Civil Service (889-19)
  r .cs .civilServiceNoMilitaryBar 60 "19" "n1666" "На державну службу не може вперше вступити особа чоловічої статі віком до 60 років, яка не пройшла військову службу",
  r .cs .civilServiceLimit 65 "83" "n2072" "у разі досягнення державним службовцем 65-річного віку",
  r .cs .civilServiceExtended 70 "83" "n1618" "але не більш як до досягнення державним службовцем 70-річного віку",
  -- Law on Road Traffic (3353-12)
  r .road .catA 16 "15" "n206" "мототранспортними засобами і мотоколясками (категорії A1, A) - особам, які досягли 16-річного віку",
  r .road .catB 18 "15" "n207" "(категорії B1, B, C1, C, T), за винятком автобусів, трамваїв і тролейбусів, - особам, які досягли 18-річного віку",
  r .road .catBE 19 "15" "n208" "автомобілями з причепами або напівпричепами (категорії BE, C1E, CE), а також призначеними для перевезення великогабаритних, великовагових і небезпечних вантажів, - особам, які досягли 19-річного віку",
  r .road .catD 21 "15" "n209" "автобусами, трамваями і тролейбусами (категорії D1, D, D1E, DE, T) - особам, які досягли 21-річного віку."
]

def row? (a : Act) (k : Key) : Option Row := table.find? fun x => x.act == a && x.key == k

/-- The age an act sets for a key (a band's lower end), if any. -/
def age? (a : Act) (k : Key) : Option Nat := (row? a k).map (·.n)

/-- The age alone (0 when the act is silent). -/
def age (a : Act) (k : Key) : Nat := (age? a k).getD 0

/-- A band's upper end (0 for a single age or when the act is silent). -/
def upto (a : Act) (k : Key) : Nat := ((row? a k).bind (·.upto)).getD 0

/-! ## Theorems: the table -/

/-- No act states two ages for one key: `age?` is well defined. -/
theorem table_keys_unique : (table.map fun x => (x.act, x.key)).Nodup := by decide +kernel

theorem table_size : table.length = 55 := by decide

/-- ЦК, as read: малолітня under 14, неповнолітня from 14 to 18 (and she answers for harm herself), majority at 18,
full capacity granted from 16 to a worker or a would-be entrepreneur, name change at 16 freely and at 14 with
consent. -/
theorem cc_ages :
    [age? .cc .childBelow, age? .cc .minorBand, age? .cc .tortOwn, age? .cc .majority, age? .cc .emancipationWork,
      age? .cc .emancipationBusiness, age? .cc .nameOwn, age? .cc .nameConsent] =
    [some 14, some 14, some 14, some 18, some 16, some 16, some 16, some 14] ∧
    upto .cc .minorBand = 18 ∧ upto .cc .tortOwn = 18 := by decide +kernel

/-- СК, as read: the same 14 and 18 as ЦК; marriage at 18, from 16 by a court; court and home of one's own at 14;
name change at 16 freely and, at 14, the patronymic with the parents' consent. -/
theorem fc_ages :
    [age? .fc .childBelow, age? .fc .minorBand, age? .fc .courtAccess, age? .fc .marriage, age? .fc .marriageByCourt,
      age? .fc .nameOwn, age? .fc .nameConsent, age? .fc .residenceOwn] =
    [some 14, some 14, some 14, some 18, some 16, some 16, some 14, some 14] ∧ upto .fc .minorBand = 18 := by
  decide +kernel

/-- КК 22 and КУпАП 12, 13, 184, as read: criminal liability at 16, from 14 for the listed crimes; administrative
liability at 16, with measures of influence to 18; parents fined for an offence committed from 14 to 16. -/
theorem liability_ages :
    [age? .kk .criminal, age? .kk .criminalListed, age? .kupap .admin, age? .kupap .adminMeasures,
      age? .kupap .parentsFine] = [some 16, some 14, some 16, some 16, some 14] ∧
    upto .kk .criminalListed = 16 ∧ upto .kupap .adminMeasures = 18 ∧ upto .kupap .parentsFine = 16 := by
  decide +kernel

/-- КЗпП and 2402-14, as read: hiring at 16, at 15 with a parent's consent; КЗпП alone adds students on light work at
14; domestic work at 16 with no exception; heavy work at 18. 2402-14: business at 16. -/
theorem work_ages :
    [age? .kzpp .work, age? .kzpp .workConsent, age? .kzpp .workStudentLight, age? .kzpp .domesticWorker,
      age? .kzpp .heavyWork, age? .kzpp .majority, age? .child .work, age? .child .workConsent,
      age? .child .workStudentLight, age? .child .business, age? .child .majority] =
    [some 16, some 15, some 14, some 16, some 18, some 18, some 16, some 15, none, some 16, some 18] := by
  decide +kernel

/-- 2232-12 and 3543-12, as read: registration in the year one turns 17; basic service from 18 to 25; the conscript
register to 25; reserve categories to 35 and 60 (top officers 65); service in a special period to 60; contracts from 60
in martial law; one-year contracts from 18 to 25; documents carried from 18 to 60; no call-up to 25 after basic
service. -/
theorem military_ages :
    [age? .mil .registration, age? .mil .basicService, age? .mil .conscriptUntil, age? .mil .reserveFirst,
      age? .mil .reserveLimit, age? .mil .reserveLimitTopOfficer, age? .mil .serviceLimitSpecial,
      age? .mil .contractFrom60, age? .mil .contractOneYear, age? .mob .carryDocs, age? .mob .mobilisationAfterBasic] =
    [some 17, some 18, some 25, some 35, some 60, some 65, some 60, some 60, some 18, some 18, some 25] ∧
    upto .mil .basicService = 25 ∧ upto .mil .contractOneYear = 25 ∧ upto .mob .carryDocs = 60 := by decide +kernel

/-- Constitution and Electoral Code agree: vote 18, MP 21, President 35. Civil service: men under 60 who did not serve
may not enter; out at 65, kept at most to 70. -/
theorem public_ages :
    [Key.vote, .mp, .president].all (fun k => age? .constitution k == age? .ec k) = true ∧
    [age? .ec .vote, age? .ec .mp, age? .ec .president] = [some 18, some 21, some 35] ∧
    [age? .cs .civilServiceNoMilitaryBar, age? .cs .civilServiceLimit, age? .cs .civilServiceExtended] =
      [some 60, some 65, some 70] := by decide +kernel

/-- 3353-12 ст. 15, as read: 16, 18, 19 and 21 for the four groups. -/
theorem road_ages :
    [age? .road .catA, age? .road .catB, age? .road .catBE, age? .road .catD] = [some 16, some 18, some 19, some 21] := by
  decide +kernel

/-- Majority is 18 wherever an act defines it: ЦК 34, КЗпП 187, 2402-14 ст. 1, and the end of СК 6's band. -/
theorem majority_is_18 :
    [Act.cc, .kzpp, .child].all (fun a => age a .majority == 18) = true ∧ upto .fc .minorBand = 18 ∧
    age .fc .marriage = age .cc .majority ∧ age .ec .vote = age .cc .majority := by decide +kernel

/-! ## Interaction: marriage and full civil capacity (СК 22, 23 with ЦК 34, 35) -/

/-- СК 22, 23: may marry at this age, given whether a court granted the right. -/
def canMarry (a : Nat) (courtPermit : Bool) : Bool :=
  decide (age .fc .marriage ≤ a) || (courtPermit && decide (age .fc .marriageByCourt ≤ a))

/-- A person under 18 and the routes to full capacity before majority (ЦК 34 ч. 2, 35). `parent`: "записана матір'ю
або батьком дитини", which ЦК 35 ч. 1 gives only to a "неповнолітній особі" (from 14). -/
structure Youth where
  age : Nat
  married : Bool := false
  employed : Bool := false
  wantsBusiness : Bool := false
  parent : Bool := false

/-- ЦК 34, 35: has, or may be granted, full civil capacity. -/
def mayHaveFull (y : Youth) : Bool :=
  decide (age .cc .majority ≤ y.age) || y.married ||
  (y.employed && decide (age .cc .emancipationWork ≤ y.age)) ||
  (y.wantsBusiness && decide (age .cc .emancipationBusiness ≤ y.age)) ||
  (y.parent && decide (age .cc .minorBand ≤ y.age))

/-- Everyone the Family Code lets marry gets full civil capacity by the marriage (ЦК 34 ч. 2 has no age condition). -/
theorem marriage_gives_full (a : Nat) (p : Bool) (_ : canMarry a p = true) :
    mayHaveFull { age := a, married := true } = true := by simp [mayHaveFull]

/-- Below majority the marriage route opens only at 16 and only with a court's decision: then it is the same age as
the work and business routes of ЦК 35. -/
theorem marriage_before_18 (a : Nat) (p : Bool) (h : canMarry a p = true) (hy : a < age .cc .majority) :
    p = true ∧ age .fc .marriageByCourt ≤ a ∧ age .fc .marriageByCourt = age .cc .emancipationWork := by
  have h1 : age .fc .marriage = 18 := by decide +kernel
  have h2 : age .fc .marriageByCourt = 16 := by decide +kernel
  have h3 : age .cc .majority = 18 := by decide +kernel
  have h4 : age .cc .emancipationWork = 16 := by decide +kernel
  simp only [canMarry, h1, h2, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  rw [h3] at hy
  refine ⟨?_, ?_, by rw [h2, h4]⟩ <;> (rcases h with h | ⟨hp, ha⟩ <;> first | omega | simp_all)

/-- The earliest full capacity is 14, and only for a parent: a 13 year old has no route (cannot marry, is not
"неповнолітня" for ЦК 35 ч. 1); a 15 year old hired with consent under КЗпП 188 is not yet eligible by work. -/
theorem earliest_full_capacity :
    mayHaveFull { age := 13, employed := true, wantsBusiness := true, parent := true } = false ∧
    canMarry 13 true = false ∧ mayHaveFull { age := 14, parent := true } = true ∧
    mayHaveFull { age := 15, employed := true } = false ∧ mayHaveFull { age := 16, employed := true } = true := by
  decide +kernel

/-! ## Interaction: hiring ages (КЗпП 188, 2402-14 ст. 21) and the capacity to dispose of earnings (ЦК 32) -/

/-- The circumstances of a hire. `light`: "легкої роботи, що не завдає шкоди здоров’ю і не порушує процесу
навчання, у вільний від навчання час" (КЗпП 188 ч. 3). -/
structure Hire where
  parentConsent : Bool := false
  student : Bool := false
  light : Bool := false

/-- КЗпП 188: may this person be hired? -/
def kzppMayHire (a : Nat) (h : Hire) : Bool :=
  decide (age .kzpp .work ≤ a) || (h.parentConsent && decide (age .kzpp .workConsent ≤ a)) ||
  (h.parentConsent && h.student && h.light && decide (age .kzpp .workStudentLight ≤ a))

/-- 2402-14 ст. 21: the same question under the childhood law, which names 16 and 15 only. -/
def childLawMayHire (a : Nat) (h : Hire) : Bool :=
  decide (age .child .work ≤ a) || (h.parentConsent && decide (age .child .workConsent ≤ a))

/-- ЦК 32 ч. 1 п. 1 (from 14) and ЦК 34 (from 18): disposes of her own earnings. -/
def disposesEarnings (a : Nat) : Bool := decide (age .cc .minorBand ≤ a)

/-- Anyone the Labour Code lets be hired may dispose of what she earns: the youngest hire (14) is exactly the age ЦК 32
gives that right. -/
theorem hired_disposes (a : Nat) (h : Hire) (hh : kzppMayHire a h = true) : disposesEarnings a = true := by
  have e1 : age .kzpp .work = 16 := by decide +kernel
  have e2 : age .kzpp .workConsent = 15 := by decide +kernel
  have e3 : age .kzpp .workStudentLight = 14 := by decide +kernel
  have e4 : age .cc .minorBand = 14 := by decide +kernel
  simp only [kzppMayHire, e1, e2, e3, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at hh
  simp only [disposesEarnings, e4, decide_eq_true_eq]
  omega

theorem youngest_hire_is_capacity_age : age .kzpp .workStudentLight = age .cc .minorBand := by decide +kernel

/-- Where the two hiring rules part: a 14 year old student on light work with a parent's consent may be hired under
КЗпП 188 ч. 3, and is under the age 2402-14 ст. 21 ч. 2 allows. From 15 they agree. 2402-14 ст. 21 ч. 1 leaves "порядок
застосування праці дітей" to labour law, which is the likely way the two are reconciled. -/
theorem student_at_14 :
    let h : Hire := { parentConsent := true, student := true, light := true }
    kzppMayHire 14 h = true ∧ childLawMayHire 14 h = false ∧
    [15, 16, 17].all (fun a => kzppMayHire a h == childLawMayHire a h) = true ∧
    [15, 16, 17].all (fun a => kzppMayHire a {} == childLawMayHire a {}) = true := by decide +kernel

/-- Business at 16 in both places: 2402-14 ст. 22 and ЦК 35 ч. 3. -/
theorem business_at_16 : age .child .business = age .cc .emancipationBusiness := by decide +kernel

/-! ## Interaction: criminal (КК 22) and administrative (КУпАП 12, 13, 184) liability of the young -/

/-- Deeds that come in a criminal and an administrative form. Theft and fraud: КК 185, 190 and КУпАП 51 ("дрібне
викрадення ... шляхом крадіжки, шахрайства"); hooliganism: КК 296 and КУпАП 173. -/
inductive Deed | theft | pettyTheft | fraud | pettyFraud | hooliganism | pettyHooliganism
  deriving DecidableEq, Repr

def Deed.crime : Deed → Bool
  | .theft | .fraud | .hooliganism => true
  | _ => false

/-- КК 22 ч. 2 lists theft (185) and hooliganism (296), not fraud (190). -/
def kkListed : Deed → Bool
  | .theft | .hooliganism => true
  | _ => false

/-- КУпАП 13 ч. 2 lists 51 and 173: liability on general grounds from 16. -/
def kupapGeneral : Deed → Bool
  | .pettyTheft | .pettyFraud | .pettyHooliganism => true
  | _ => false

inductive Outcome
  /-- The person answers under КК. -/
  | criminal
  /-- The person answers under КУпАП on general grounds. -/
  | admin
  /-- 16 to 18, not on КУпАП 13's list: measures of influence (ст. 24^1). -/
  | measures
  /-- КУпАП 184 ч. 3: parents fined for an offence by a 14 or 15 year old. -/
  | parentsOffence
  /-- КУпАП 184 ч. 4: parents fined for a criminal deed by one under the age of criminal liability. -/
  | parentsCrime
  /-- No rule of КК or КУпАП makes anyone answer for the deed itself. -/
  | nothing
  deriving DecidableEq, Repr

/-- What the texts give for a deed at an age. `broad`: КУпАП 184 ч. 4 says "неповнолітніми"; read as everyone under
18, as КЗпП 187 defines it (`true`), or as ЦК 32 and СК 6 do, 14 to 18 only (`false`). -/
def outcome (broad : Bool) (a : Nat) (d : Deed) : Outcome :=
  if d.crime then
    if age .kk .criminal ≤ a then .criminal
    else if age .kk .criminalListed ≤ a && kkListed d then .criminal
    else if broad || decide (age .cc .minorBand ≤ a) then .parentsCrime
    else .nothing
  else
    if upto .kupap .adminMeasures ≤ a then .admin
    else if age .kupap .admin ≤ a then (if kupapGeneral d then .admin else .measures)
    else if age .kupap .parentsFine ≤ a then .parentsOffence
    else .nothing

/-- At 14 and 15 the ladder inverts: theft and hooliganism make the child criminally liable, their petty forms make
the parents pay and the child answers for nothing. Fraud, not on КК 22's list, falls to the parents in both forms. -/
theorem window_14_15 (b : Bool) (a : Nat) (h1 : 14 ≤ a) (h2 : a < 16) :
    outcome b a .theft = .criminal ∧ outcome b a .pettyTheft = .parentsOffence ∧
    outcome b a .hooliganism = .criminal ∧ outcome b a .pettyHooliganism = .parentsOffence ∧
    outcome b a .fraud = .parentsCrime ∧ outcome b a .pettyFraud = .parentsOffence := by
  have : a = 14 ∨ a = 15 := by omega
  rcases this with rfl | rfl <;> cases b <;> decide +kernel

/-- From 16 the person answers personally for every deed; to 18 the petty forms of theft, fraud and hooliganism are on
general grounds (КУпАП 13 ч. 2). -/
theorem from_16_personal (b : Bool) (a : Nat) (h : 16 ≤ a) (d : Deed) :
    outcome b a d = .criminal ∨ outcome b a d = .admin ∨ outcome b a d = .measures := by
  have e1 : age .kk .criminal = 16 := by decide +kernel
  have e2 : upto .kupap .adminMeasures = 18 := by decide +kernel
  have e3 : age .kupap .admin = 16 := by decide +kernel
  unfold outcome
  rw [e1, e2, e3]
  cases d <;> simp [Deed.crime, kupapGeneral, h] <;> split <;> simp

/-- Under 14 no administrative rule reaches a petty deed: the child is below КУпАП 12, and КУпАП 184 ч. 3 starts at
14. For the criminal form it depends on how "неповнолітніми" in 184 ч. 4 is read. -/
theorem under_14 :
    (List.range 14).all (fun a => [Deed.pettyTheft, .pettyFraud, .pettyHooliganism].all fun d =>
      outcome true a d == .nothing && outcome false a d == .nothing) = true ∧
    (List.range 14).all (fun a => outcome true a .theft == .parentsCrime && outcome false a .theft == .nothing) =
      true := by decide +kernel

/-- From 14 something always follows, under either reading. -/
theorem from_14_covered :
    (List.range 6).all (fun i => [Deed.theft, .pettyTheft, .fraud, .pettyFraud, .hooliganism, .pettyHooliganism].all
      fun d => outcome true (14 + i) d != .nothing && outcome false (14 + i) d != .nothing) = true := by decide +kernel

/-! ## Interaction: military duty, voting and the civil service -/

/-- Registration comes a year before the vote; basic service starts at the voting age and ends where the conscript
register and the post-service exemption from call-up end; the document duty and the civil service bar end at the
reserve limit. -/
theorem military_vs_vote :
    age .mil .registration + 1 = age .constitution .vote ∧
    age .mil .basicService = age .constitution .vote ∧
    upto .mil .basicService = age .mil .conscriptUntil ∧
    upto .mil .basicService = age .mob .mobilisationAfterBasic ∧
    age .mob .carryDocs = age .constitution .vote ∧
    upto .mob .carryDocs = age .mil .reserveLimit ∧
    age .cs .civilServiceNoMilitaryBar = age .mil .reserveLimit ∧
    age .mil .serviceLimitSpecial = age .mil .reserveLimit := by decide +kernel

/-- A 17 year old registered conscript cannot vote; every person sent to basic service can. -/
theorem conscript_voter (a : Nat) (h : age .mil .basicService ≤ a) : age .ec .vote ≤ a := by
  have e1 : age .mil .basicService = 18 := by decide +kernel
  have e2 : age .ec .vote = 18 := by decide +kernel
  omega

/-! ## Interaction: driving licences (3353-12 ст. 15) and administrative liability (КУпАП 12) -/

inductive Cat | A1 | A | B1 | B | C1 | C | T | BE | C1E | CE | D1 | D | D1E | DE
  deriving DecidableEq, Repr

def cats : List Cat := [.A1, .A, .B1, .B, .C1, .C, .T, .BE, .C1E, .CE, .D1, .D, .D1E, .DE]

/-- The categories each paragraph of ст. 15 ч. 2 names in its brackets. -/
def catsOf : Key → List Cat
  | .catA => [.A1, .A]
  | .catB => [.B1, .B, .C1, .C, .T]
  | .catBE => [.BE, .C1E, .CE]
  | .catD => [.D1, .D, .D1E, .DE, .T]
  | _ => []

def licenceKeys : List Key := [.catA, .catB, .catBE, .catD]

/-- Every age ст. 15 gives a category. -/
def licenceAges (c : Cat) : List Nat := (licenceKeys.filter fun k => (catsOf k).contains c).map (age .road)

/-- Every licence holder is old enough to answer under КУпАП: the youngest licence (16) is the age of administrative
liability. And КУпАП 13 ч. 2 puts the traffic offences of 121 to 127 and 130 on general grounds from 16. -/
theorem licence_holders_liable :
    cats.all (fun c => (licenceAges c).all (age .kupap .admin ≤ ·)) = true ∧
    age .road .catA = age .kupap .admin := by decide +kernel

/-! ## Findings: two ages for the same capacity -/

/-- 3353-12 ст. 15 ч. 2 lists category T twice: among cars and tractors at 18 ("за винятком автобусів, трамваїв і
тролейбусів"), and with buses, trams and trolleybuses at 21. Every other category has one age. -/
theorem category_t_two_ages :
    licenceAges .T = [18, 21] ∧ (cats.filter (· != .T)).all (fun c => (licenceAges c).length == 1) = true := by
  decide +kernel

inductive NamePart | surname | given | patronymic
  deriving DecidableEq, Repr

inductive Consent | parents | curator
  deriving DecidableEq, Repr

def allParts : List NamePart := [.surname, .given, .patronymic]

/-- From 14 (before 16): what a child may change with consent. ЦК 295 ч. 2: all three with the parents' or the
curator's consent. СК 149 ч. 2: with the parents' consent only the patronymic; under curatorship all three. -/
def withConsent : Act → Consent → List NamePart
  | .cc, .parents | .cc, .curator => allParts
  | .fc, .parents => [.patronymic]
  | .fc, .curator => allParts
  | _, _ => []

/-- What a person of this age may change, given consent (`none`: without). -/
def nameChange (act : Act) (a : Nat) (c : Option Consent) : List NamePart :=
  if age act .nameOwn ≤ a then allParts
  else if age act .nameConsent ≤ a then (c.map (withConsent act)).getD []
  else []

/-- A 14 or 15 year old with her parents' consent: ЦК lets her change her surname and first name, СК only her
patronymic. Both articles were restated by the same law (942-IX of 03.11.2020). At 16 they agree. -/
theorem name_change_differs :
    nameChange .cc 15 (some .parents) = allParts ∧ nameChange .fc 15 (some .parents) = [.patronymic] ∧
    nameChange .fc 15 (some .curator) = allParts ∧
    nameChange .cc 16 none = nameChange .fc 16 none ∧ nameChange .cc 13 (some .parents) = [] := by decide +kernel

end UaLaw.Rules.Ages
