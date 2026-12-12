/-!
# One act, two non-criminal fines: КУпАП and the Customs Code against the Tax Code and the financial-sanction laws

Hand-encoded from the official texts in the Rada archive (build/ogd): КУпАП (8073-10, edition 15.11.2026), the Tax
Code (ПК, 2755-17, 28.11.2026), the Customs Code (МК, 4495-17, 23.10.2026), the cash register law (265/95-вр,
26.06.2026), the alcohol, tobacco and fuel law (3817-IX, register 3817-20, 01.11.2026), the Constitution (254к/96-вр)
and the 2026 budget law (4695-IX, register 4695-20). Notes in plain words: docs/double-notes.md.

Question: where КУпАП (or МК) fines a person for an act and the Tax Code (or a financial-sanction law) fines the
taxpayer for the same act, can one natural person pay both fines, what do the two add up to in 2026, and does the
lighter regime ever reach the graver conduct?

Every amount sits in one row of `table`, next to the article, the paragraph anchor and a verbatim quote. A row is one
number (`r`) or a band "від lo до hi" (`r2`). tools/rules-double.ts reads the rows from this file and fails unless
each quote is found word for word in the paragraph with that anchor, under that article, states exactly the row's
numbers (as its `numbersOf` reads them) and names exactly the row's unit. Other facts (who each article reaches,
which kind of liability it is, the rules on double liability) are quoted in the checker with the Lean snippet that
encodes them.

## Assumptions (not in the text)

* Amounts are whole kopecks. A percentage of a base `s` is `s * p / 100`, rounded down.
* НМДГ in a sanction is 17 UAH and in the КУпАП 164 note on "доходу у великих розмірах" it is the qualification
  amount (ПК розділ XX підрозділ 1 п. 5): 50 % of the 2026 прожитковий мінімум, 1664 UAH.
* МЗП is the 2026 amount, 8647 UAH (3817-IX ст. 73 ч. 1: the year the violation is found; taken to be 2026).
* A ФОП is a natural person who is both a "громадянин" (КУпАП, МК 459) and a taxpayer or "суб'єкт господарювання".
* For МК 485 against ПК 123.4, the unpaid customs payments and the sums kept by the benefit are the same base.
* For КУпАП 164 against 3817-IX, the value of the goods sold is at least the income ("дохід") they brought.
* Confiscation (КУпАП 164, МК 461) is left out of every sum: only fines are added.
-/
namespace UaLaw.Rules.DoubleSanction

inductive Act | kupap | pk | mk | rro | alco | budget
  deriving DecidableEq, Repr

/-- The unit a number counts in. -/
inductive Unit | uah | nmdg | mzp | pct
  deriving DecidableEq, Repr

/-- What a row decides. `…R` is the graver form (repeat within a year, intent, large income) of the key before it. -/
inductive Key
  /-- 2026 base values: НМДГ in sanctions, МЗП, прожитковий мінімум, НМДГ for qualification as a share of it. -/
  | nmdgFine | mzp2026 | pm2026 | nmdgQualifyPct
  /-- КУпАП 163^4: income reports and PIT withholding; officials and ФОП. -/
  | k163_4 | k163_4R
  /-- КУпАП 163^1: tax accounting; КУпАП 163^2: payment orders. -/
  | k163_1 | k163_1R | k163_2 | k163_2R
  /-- КУпАП 155^1: settlements in trade; the person at the till and the official. -/
  | k155_1Till | k155_1TillR | k155_1Official | k155_1OfficialR
  /-- КУпАП 164: business without a licence; the graver part; the large-income line; the unregistered excise
  warehouse. -/
  | k164 | k164R | k164Large | k164Excise
  /-- ПК 119.1, 121.1: fixed fines and their repeats; 124.1 late payment (to 30 days, beyond); 128^1.2 the excise
  warehouse; 123.4, 123.5 benefits used not for their purpose (negligent, intentional). -/
  | p119_1 | p119_1R | p121_1 | p121_1R | p124_1 | p124_1R | p128_1_2 | p128_1_2R | p123_4 | p123_4R
  /-- МК 485 ч. 1. -/
  | mk485
  /-- 265/95-вр ст. 17 п. 1: first violation, each later one. -/
  | rro17 | rro17R
  /-- 3817-IX ст. 73 ч. 2 п. 13 (alcohol and tobacco without a licence) with its floor; п. 22 (retail fuel). -/
  | alco13 | alco13Floor | alco22
  deriving DecidableEq, Repr

structure Row where
  act : Act
  key : Key
  unit : Unit
  lo : Nat
  hi : Nat
  art : String
  anchor : String
  quote : String

/-- One number. Keep each row on one line: tools/rules-double.ts parses them. -/
def r (act : Act) (key : Key) (unit : Unit) (n : Nat) (art anchor quote : String) : Row :=
  { act, key, unit, lo := n, hi := n, art, anchor, quote }

/-- A band "від lo до hi". -/
def r2 (act : Act) (key : Key) (unit : Unit) (lo hi : Nat) (art anchor quote : String) : Row :=
  { act, key, unit, lo, hi, art, anchor, quote }

def table : List Row := [
  -- Base values
  r .pk .nmdgFine .uah 17 "XX-1" "n8032" "використовується сума в розмірі 17 гривень",
  r .pk .nmdgQualifyPct .pct 50 "169" "n3917" "у розмірі, що дорівнює 50 відсоткам розміру прожиткового мінімуму для працездатної особи (у розрахунку на місяць)",
  r .budget .pm2026 .uah 3328 "7" "n29" "працездатних осіб - 3328 гривень;",
  r .budget .mzp2026 .uah 8647 "8" "n34" "у місячному розмірі - 8647 гривень;",
  -- КУпАП (8073-10)
  r2 .kupap .k163_4 .nmdg 2 3 "163^4" "n1333" "у розмірі від двох до трьох неоподатковуваних мінімумів доходів громадян.",
  r2 .kupap .k163_4R .nmdg 3 5 "163^4" "n1335" "у розмірі від трьох до п'яти неоподатковуваних мінімумів доходів громадян.",
  r2 .kupap .k163_1 .nmdg 5 10 "163^1" "n1315" "накладення штрафу у розмірі від п'яти до десяти неоподатковуваних мінімумів доходів громадян.",
  r2 .kupap .k163_1R .nmdg 10 15 "163^1" "n1317" "накладення штрафу у розмірі від десяти до п'ятнадцяти неоподатковуваних мінімумів доходів громадян.",
  r2 .kupap .k163_2 .nmdg 5 10 "163^2" "n1321" "накладення штрафу на посадових осіб у розмірі від п'яти до десяти неоподатковуваних мінімумів доходів громадян.",
  r2 .kupap .k163_2R .nmdg 10 15 "163^2" "n1323" "накладення штрафу на посадових осіб у розмірі від десяти до п'ятнадцяти неоподатковуваних мінімумів доходів громадян.",
  r2 .kupap .k155_1Till .nmdg 2 5 "155^1" "n1223" "на осіб, які здійснюють розрахункові операції, від двох до п'яти неоподатковуваних мінімумів доходів громадян",
  r2 .kupap .k155_1Official .nmdg 5 10 "155^1" "n1223" "на посадових осіб - від п'яти до десяти неоподатковуваних мінімумів доходів громадян.",
  r2 .kupap .k155_1TillR .nmdg 5 10 "155^1" "n1225" "на осіб, які здійснюють розрахункові операції, від п'яти до десяти неоподатковуваних мінімумів доходів громадян",
  r2 .kupap .k155_1OfficialR .nmdg 10 20 "155^1" "n1225" "на посадових осіб - від десяти до двадцяти неоподатковуваних мінімумів доходів громадян.",
  r2 .kupap .k164 .nmdg 1000 2000 "164" "n1389" "накладення штрафу від однієї тисячі до двох тисяч неоподатковуваних мінімумів доходів громадян",
  r2 .kupap .k164R .nmdg 2000 5000 "164" "n1391" "накладення штрафу від двох тисяч до п’яти тисяч неоподатковуваних мінімумів доходів громадян",
  r .kupap .k164Large .nmdg 1000 "164" "n3189" "коли його сума у тисячу і більше разів перевищує неоподатковуваний мінімум доходів громадян.",
  r2 .kupap .k164Excise .nmdg 1000 2000 "164" "n3188" "накладення штрафу від однієї тисячі до двох тисяч неоподатковуваних мінімумів доходів громадян",
  -- ПК (2755-17)
  r .pk .p119_1 .uah 1020 "119" "n2390" "тягнуть за собою накладення штрафу в розмірі 1020 гривень.",
  r .pk .p119_1R .uah 2040 "119" "n2392" "тягнуть за собою накладення штрафу у розмірі 2040 гривень.",
  r .pk .p121_1 .uah 1020 "121" "n2410" "тягнуть за собою накладення штрафу в розмірі 1020 гривень.",
  r .pk .p121_1R .uah 2040 "121" "n2412" "тягнуть за собою накладення штрафу в розмірі 2040 гривень.",
  r .pk .p124_1 .pct 5 "124" "n2426" "у розмірі 5 відсотків погашеної суми податкового боргу;",
  r .pk .p124_1R .pct 10 "124" "n17984" "у розмірі 10 відсотків погашеної суми податкового боргу.",
  r .pk .p128_1_2 .uah 1000000 "128^1" "n15518" "тягне за собою накладення штрафу в розмірі 1000000 гривень.",
  r .pk .p128_1_2R .uah 2000000 "128^1" "n15520" "тягнуть за собою накладення штрафу в розмірі 2000000 гривень.",
  r .pk .p123_4 .pct 100 "123" "n17979" "тягнуть за собою накладення штрафу в розмірі сум, що були використані не за призначенням",
  r .pk .p123_4R .pct 200 "123" "n17981" "тягнуть за собою накладення штрафу у подвійному розмірі сум, що були використані не за призначенням",
  -- МК (4495-17)
  r2 .mk .mk485 .pct 50 150 "485" "n3816" "накладення штрафу в розмірі від 50 до 150 відсотків несплаченої суми митних платежів.",
  -- 265/95-вр
  r .rro .rro17 .pct 100 "17" "n348" "100 відсотків суми, на яку здійснено продаж товарів (робіт, послуг)",
  r .rro .rro17R .pct 150 "17" "n349" "150 відсотків суми, на яку здійснено продаж товарів (робіт, послуг)",
  -- 3817-IX (3817-20)
  r .alco .alco13 .pct 200 "73" "n2097" "без наявності відповідної ліцензії (крім випадків, передбачених цим Законом) - 200 відсотків вартості реалізованих товарів (продукції)",
  r .alco .alco13Floor .mzp 3 "73" "n2097" "але не менше 3 розмірів мінімальної заробітної плати",
  r .alco .alco22 .mzp 45 "73" "n2106" "роздрібна торгівля пальним без наявності ліцензії - 45 розмірів мінімальної заробітної плати"
]

def row? (k : Key) : Option Row := table.find? (·.key == k)
def unitOf (k : Key) : Unit := ((row? k).map (·.unit)).getD .uah
def loN (k : Key) : Nat := ((row? k).map (·.lo)).getD 0
def hiN (k : Key) : Nat := ((row? k).map (·.hi)).getD 0

/-! ## Units in 2026, in kopecks -/

/-- ПК розділ XX підрозділ 1 п. 5: НМДГ in a sanction. -/
def nmdgFine : Nat := hiN .nmdgFine * 100
/-- 4695-IX ст. 8. -/
def mzp : Nat := hiN .mzp2026 * 100
/-- ПК 169.1.1 with 4695-IX ст. 7: НМДГ for qualifying an offence. -/
def nmdgQualify : Nat := hiN .pm2026 * 100 * hiN .nmdgQualifyPct / 100

/-- `n` of a unit, on a base `s` (kopecks) for percentages. -/
def amt (u : Unit) (n s : Nat) : Nat :=
  match u with
  | .uah => n * 100
  | .nmdg => n * nmdgFine
  | .mzp => n * mzp
  | .pct => s * n / 100

theorem units_2026 : nmdgFine = 1700 ∧ mzp = 864700 ∧ nmdgQualify = 166400 := by decide +kernel

/-! ## Who a sanction reaches and what kind of liability it is -/

/-- ПК 111.1: "фінансова; адміністративна; кримінальна". Only the first two are in play here. -/
inductive Kind | admin | financial
  deriving DecidableEq, Repr

/-- `official`: посадова особа of a company; `citizen`: a natural person as such; `fop`: a ФОП as taxpayer or
суб'єкт господарювання; `entity`: юридична особа. -/
inductive Who | official | citizen | fop | entity
  deriving DecidableEq, Repr

/-- One side of a pair: an article, its kind, whom it reaches, the basic and the graver sanction, and a floor. -/
structure Side where
  act : Act
  art : String
  kind : Kind
  who : List Who
  basic : Key
  graver : Key
  floor : Option Key := none

def Side.floorAmt (x : Side) : Nat := match x.floor with | some f => amt (unitOf f) (hiN f) 0 | none => 0
def Side.minBasic (x : Side) (s : Nat) : Nat := max (amt (unitOf x.basic) (loN x.basic) s) x.floorAmt
def Side.maxBasic (x : Side) (s : Nat) : Nat := max (amt (unitOf x.basic) (hiN x.basic) s) x.floorAmt
def Side.maxGraver (x : Side) (s : Nat) : Nat := max (amt (unitOf x.graver) (hiN x.graver) s) x.floorAmt

/-- Does the side reach a ФОП as a natural person? A ФОП is a "громадянин" too. -/
def Side.reachesFop (x : Side) : Bool := x.who.contains .fop || x.who.contains .citizen

/-- КУпАП 163^1 names its subject after "Відсутність податкового обліку": `strict` reads "керівниками та іншими
посадовими особами" as the subject of both clauses, `loose` as the subject of the second only. -/
inductive Reading | strict | loose
  deriving DecidableEq, Repr

def anyone : List Who := [.official, .citizen, .fop]

inductive Pair
  | incomeReport | taxRecords | nonPayment | cashRegister | licenceAlcohol | licenceFuel | exciseWarehouse
  | customsBenefit
  deriving DecidableEq, Repr

def Pair.all : List Pair :=
  [.incomeReport, .taxRecords, .nonPayment, .cashRegister, .licenceAlcohol, .licenceFuel, .exciseWarehouse,
    .customsBenefit]

/-- The administrative side (КУпАП or МК). -/
def adm (rd : Reading) : Pair → Side
  | .incomeReport => ⟨.kupap, "163^4", .admin, [.official, .fop], .k163_4, .k163_4R, none⟩
  | .taxRecords => ⟨.kupap, "163^1", .admin, if rd == .loose then anyone else [.official], .k163_1, .k163_1R, none⟩
  | .nonPayment => ⟨.kupap, "163^2", .admin, [.official], .k163_2, .k163_2R, none⟩
  | .cashRegister => ⟨.kupap, "155^1", .admin, [.citizen, .fop], .k155_1Till, .k155_1TillR, none⟩
  | .licenceAlcohol => ⟨.kupap, "164", .admin, anyone, .k164, .k164R, none⟩
  | .licenceFuel => ⟨.kupap, "164", .admin, anyone, .k164, .k164R, none⟩
  | .exciseWarehouse => ⟨.kupap, "164", .admin, anyone, .k164Excise, .k164Excise, none⟩
  | .customsBenefit => ⟨.mk, "485", .admin, [.citizen, .official], .mk485, .mk485, none⟩

/-- The financial side (ПК, 265/95-вр, 3817-IX). -/
def fin : Pair → Side
  | .incomeReport => ⟨.pk, "119", .financial, [.entity, .fop], .p119_1, .p119_1R, none⟩
  | .taxRecords => ⟨.pk, "121", .financial, [.entity, .fop], .p121_1, .p121_1R, none⟩
  | .nonPayment => ⟨.pk, "124", .financial, [.entity, .fop], .p124_1, .p124_1R, none⟩
  | .cashRegister => ⟨.rro, "17", .financial, [.entity, .fop], .rro17, .rro17R, none⟩
  | .licenceAlcohol => ⟨.alco, "73", .financial, [.entity, .fop], .alco13, .alco13, some .alco13Floor⟩
  | .licenceFuel => ⟨.alco, "73", .financial, [.entity, .fop], .alco22, .alco22, none⟩
  | .exciseWarehouse => ⟨.pk, "128^1", .financial, [.entity, .fop], .p128_1_2, .p128_1_2R, none⟩
  | .customsBenefit => ⟨.pk, "123", .financial, [.entity, .fop], .p123_4, .p123_4R, none⟩

/-! ## The rules on double liability -/

/-- Constitution ст. 61 and ПК 112.4: no two liabilities "одного виду" for one offence. -/
def barsDouble (a b : Kind) : Bool := a == b

/-- ПК 111.3: financial liability "за податкове правопорушення не звільняє фізичну особу ... від юридичної
відповідальності інших видів". It speaks of tax offences, that is of the Tax Code's own sanctions. МК 282 ч. 3 says the
same for МК 485 against ПК 123 ("незалежно від притягнення їх посадових осіб"). -/
def expressAllowance (p : Pair) : Bool := (fin p).act == .pk

/-- Can one natural person be fined under both sides for one act? Only a ФОП can: the financial sides reach
companies and ФОП, never officials. -/
def samePerson (rd : Reading) (p : Pair) : Bool := (adm rd p).reachesFop && (fin p).reachesFop

inductive Verdict
  /-- The company pays the financial fine, its official the administrative one. -/
  | separatePersons
  /-- One natural person may pay both, and a text says the one does not exclude the other. -/
  | designed
  /-- One natural person may pay both, and no text either bars it or says it is meant. -/
  | candidate
  /-- A text bars the second fine. -/
  | barred
  deriving DecidableEq, Repr

def verdict (rd : Reading) (p : Pair) : Verdict :=
  if barsDouble (adm rd p).kind (fin p).kind then .barred
  else if !samePerson rd p then .separatePersons
  else if expressAllowance p then .designed
  else .candidate

/-- A ФОП's combined maximum for one act, basic and graver forms (none when no natural person pays both). -/
def combinedMax (rd : Reading) (p : Pair) (s : Nat) : Option (Nat × Nat) :=
  if samePerson rd p then
    some ((adm rd p).maxBasic s + (fin p).maxBasic s, (adm rd p).maxGraver s + (fin p).maxGraver s)
  else none

/-! ## Theorems: the table -/

theorem table_keys_unique : (table.map (·.key)).Nodup := by decide +kernel

theorem table_size : table.length = 34 := by decide

/-- Every key the pairs use has a row. -/
theorem pairs_have_rows (rd : Reading) :
    Pair.all.all (fun p => [(adm rd p).basic, (adm rd p).graver, (fin p).basic, (fin p).graver].all
      (fun k => (row? k).isSome)) = true := by
  cases rd <;> decide +kernel

/-- The fines a natural person faces under КУпАП in 2026, in UAH (lo, hi): 163^4 34 to 51 (repeat 51 to 85); 163^1
and 163^2 85 to 170 (repeat 170 to 255); 155^1 at the till 34 to 85 (repeat 85 to 170), an official 85 to 170
(repeat 170 to 340); 164 17,000 to 34,000 (graver 34,000 to 85,000). -/
theorem kupap_2026 :
    [Key.k163_4, .k163_4R, .k163_1, .k163_1R, .k163_2, .k163_2R, .k155_1Till, .k155_1TillR, .k155_1Official,
      .k155_1OfficialR, .k164, .k164R, .k164Excise].map (fun k => (amt (unitOf k) (loN k) 0 / 100,
        amt (unitOf k) (hiN k) 0 / 100)) =
    [(34, 51), (51, 85), (85, 170), (170, 255), (85, 170), (170, 255), (34, 85), (85, 170), (85, 170), (170, 340),
      (17000, 34000), (34000, 85000), (17000, 34000)] := by decide +kernel

/-- The fixed financial fines in 2026, in UAH: ПК 119.1 and 121.1 1,020 (repeat 2,040); 128^1.2 1,000,000 (repeat
2,000,000); 3817-IX п. 22 45 МЗП = 389,115; the floor of п. 13, 3 МЗП = 25,941. -/
theorem financial_2026 :
    [Key.p119_1, .p119_1R, .p121_1, .p121_1R, .p128_1_2, .p128_1_2R, .alco22, .alco13Floor].map
      (fun k => amt (unitOf k) (hiN k) 0 / 100) =
    [1020, 2040, 1020, 2040, 1000000, 2000000, 389115, 25941] := by decide +kernel

/-- КУпАП 164 ч. 2 "доходу у великих розмірах": 1000 НМДГ at the qualification amount, 1,664,000 UAH. -/
theorem large_income_2026 : hiN .k164Large * nmdgQualify = 166400000 := by decide +kernel

/-! ## Theorems: the kinds, and what the rules on double liability make of each pair -/

/-- Every pair joins an administrative sanction to a financial one. -/
theorem kinds (rd : Reading) :
    Pair.all.all (fun p => (adm rd p).kind == .admin && (fin p).kind == .financial) = true := by
  cases rd <;> decide +kernel

/-- So Constitution ст. 61 ("одного виду") and ПК 112.4 bar none of them. -/
theorem constitution_61_bars_none (rd : Reading) :
    Pair.all.all (fun p => !barsDouble (adm rd p).kind (fin p).kind) = true := by
  cases rd <;> decide +kernel

/-- Who can be fined twice. Under the strict reading of КУпАП 163^1, six of the eight pairs reach a ФОП on both sides;
non-payment never does (КУпАП 163^2 fines only officials). The loose reading adds tax records. -/
theorem same_person :
    Pair.all.map (samePerson .strict) = [true, false, false, true, true, true, true, true] ∧
    Pair.all.map (samePerson .loose) = [true, true, false, true, true, true, true, true] := by decide +kernel

/-- The verdicts. Strict reading: income reports, the excise warehouse and customs benefits are designed (ПК 111.3,
МК 282 ч. 3); the cash register and both licence pairs are candidates; tax records and non-payment fall on separate
persons. The loose reading turns tax records into a designed double. -/
theorem verdicts :
    Pair.all.map (verdict .strict) =
      [.designed, .separatePersons, .separatePersons, .candidate, .candidate, .candidate, .designed, .designed] ∧
    Pair.all.map (verdict .loose) =
      [.designed, .designed, .separatePersons, .candidate, .candidate, .candidate, .designed, .designed] := by
  decide +kernel

/-- The candidates, under either reading: the cash register pair and the two licence pairs. Each has its financial
fine outside the Tax Code, so ПК 111.3 does not reach it, and neither 265/95-вр nor 3817-IX nor КУпАП 155^1 or 164
says whether the other fine is meant to be added. -/
theorem candidates (rd : Reading) :
    Pair.all.filter (verdict rd · == .candidate) = [.cashRegister, .licenceAlcohol, .licenceFuel] := by
  cases rd <;> decide +kernel

theorem none_barred (rd : Reading) : Pair.all.all (verdict rd · != .barred) = true := by
  cases rd <;> decide +kernel

/-! ## Theorems: combined maxima for a ФОП in 2026 (kopecks) -/

/-- Fixed-amount pairs: income reports 1,071 UAH (graver 2,125); retail fuel without a licence 423,115 UAH (graver
474,115); the excise warehouse 1,034,000 UAH (graver 2,034,000); tax records under the loose reading 1,190 UAH (graver
2,295). -/
theorem combined_fixed :
    combinedMax .strict .incomeReport 0 = some (107100, 212500) ∧
    combinedMax .strict .licenceFuel 0 = some (42311500, 47411500) ∧
    combinedMax .strict .exciseWarehouse 0 = some (103400000, 203400000) ∧
    combinedMax .loose .taxRecords 0 = some (119000, 229500) ∧
    combinedMax .strict .taxRecords 0 = none ∧ combinedMax .loose .nonPayment 0 = none := by decide +kernel

/-- Worked cases for a ФОП: a 1,000 UAH sale without a receipt, 1,085 UAH (repeat 1,670); 10,000 UAH of beer sold
without a licence, 59,941 UAH (graver form 110,941); 100,000 UAH of customs benefit misused, 250,000 UAH (intentional
350,000). -/
theorem examples_2026 :
    combinedMax .strict .cashRegister 100000 = some (108500, 167000) ∧
    combinedMax .strict .licenceAlcohol 1000000 = some (5994100, 11094100) ∧
    combinedMax .strict .customsBenefit 10000000 = some (25000000, 35000000) := by decide +kernel

/-- The cash register, for a sale of `s` kopecks rung up wrongly by a ФОП at the till: 85 UAH plus the whole sale;
for a repeat, 170 UAH plus one and a half times the sale. -/
theorem combined_cash (s : Nat) :
    combinedMax .strict .cashRegister s = some (8500 + s * 100 / 100, 17000 + s * 150 / 100) := by
  have h1 : unitOf .k155_1Till = .nmdg ∧ hiN .k155_1Till = 5 := by decide +kernel
  have h2 : unitOf .k155_1TillR = .nmdg ∧ hiN .k155_1TillR = 10 := by decide +kernel
  have h3 : unitOf .rro17 = .pct ∧ hiN .rro17 = 100 := by decide +kernel
  have h4 : unitOf .rro17R = .pct ∧ hiN .rro17R = 150 := by decide +kernel
  have hn : nmdgFine = 1700 := by decide +kernel
  have hs : samePerson .strict .cashRegister = true := by decide +kernel
  simp only [combinedMax, hs, ↓reduceIte, adm, fin, Side.maxBasic, Side.maxGraver, Side.floorAmt, h1.1, h1.2, h2.1,
    h2.2, h3.1, h3.2, h4.1, h4.2, amt, hn]
  simp

/-- Alcohol or tobacco sold without a licence, goods worth `v` kopecks: up to 34,000 UAH under КУпАП 164 plus twice
the value, but at least 25,941 UAH, under 3817-IX; graver form 85,000 UAH plus the same. -/
theorem combined_licence_alcohol (v : Nat) :
    combinedMax .strict .licenceAlcohol v =
      some (3400000 + max (v * 200 / 100) 2594100, 8500000 + max (v * 200 / 100) 2594100) := by
  have h1 : unitOf .k164 = .nmdg ∧ hiN .k164 = 2000 := by decide +kernel
  have h2 : unitOf .k164R = .nmdg ∧ hiN .k164R = 5000 := by decide +kernel
  have h3 : unitOf .alco13 = .pct ∧ hiN .alco13 = 200 := by decide +kernel
  have h4 : unitOf .alco13Floor = .mzp ∧ hiN .alco13Floor = 3 := by decide +kernel
  have hn : nmdgFine = 1700 := by decide +kernel
  have hm : mzp = 864700 := by decide +kernel
  have hs : samePerson .strict .licenceAlcohol = true := by decide +kernel
  simp only [combinedMax, hs, ↓reduceIte, adm, fin, Side.maxBasic, Side.maxGraver, Side.floorAmt, h1.1, h1.2, h2.1,
    h2.2, h3.1, h3.2, h4.1, h4.2, amt, hn, hm]
  simp

/-- Customs benefits used for another purpose by a ФОП, `u` kopecks kept: up to 150 % under МК 485 plus 100 % under
ПК 123.4, or 200 % under ПК 123.5 when intentional (МК 485 needs intent, "з метою", so the graver sum is the likely
one): up to three and a half times the sum. -/
theorem combined_customs (u : Nat) :
    combinedMax .strict .customsBenefit u = some (u * 150 / 100 + u * 100 / 100, u * 150 / 100 + u * 200 / 100) := by
  have h1 : unitOf .mk485 = .pct ∧ hiN .mk485 = 150 := by decide +kernel
  have h3 : unitOf .p123_4 = .pct ∧ hiN .p123_4 = 100 := by decide +kernel
  have h4 : unitOf .p123_4R = .pct ∧ hiN .p123_4R = 200 := by decide +kernel
  have hs : samePerson .strict .customsBenefit = true := by decide +kernel
  simp only [combinedMax, hs, ↓reduceIte, adm, fin, Side.maxBasic, Side.maxGraver, Side.floorAmt, h1.1, h1.2, h3.1,
    h3.2, h4.1, h4.2, amt]
  simp

/-! ## Theorems: the lighter regime reaching the graver conduct -/

/-- With fixed amounts on both sides, the administrative fine for the graver form (a repeat within the year) stays
below the financial fine for the basic form: income reports 85 UAH against 1,020; tax records 255 against 1,020; retail
fuel without a licence, even with large income or a repeat, 85,000 against 389,115. The excise warehouse: КУпАП 164
fines storing or selling through an unregistered warehouse, which is graver than ПК 128^1.2's mere absence of
registration, at most 34,000 UAH against 1,000,000. -/
theorem graver_admin_below_basic_fin :
    (adm .strict .incomeReport).maxGraver 0 < (fin .incomeReport).minBasic 0 ∧
    (adm .strict .taxRecords).maxGraver 0 < (fin .taxRecords).minBasic 0 ∧
    (adm .strict .licenceFuel).maxGraver 0 < (fin .licenceFuel).minBasic 0 ∧
    (adm .strict .exciseWarehouse).maxBasic 0 < (fin .exciseWarehouse).minBasic 0 := by decide +kernel

/-- Alcohol and tobacco: once the income is "у великих розмірах" (КУпАП 164 ч. 2, from 1,664,000 UAH), the graver
КУпАП fine (at most 85,000 UAH) is below the basic 3817-IX fine on the goods sold (at least 3,328,000 UAH). -/
theorem licence_alcohol_large (v : Nat) (hv : hiN .k164Large * nmdgQualify ≤ v) :
    (adm .strict .licenceAlcohol).maxGraver v < (fin .licenceAlcohol).minBasic v := by
  have h0 : hiN .k164Large * nmdgQualify = 166400000 := by decide +kernel
  have h1 : unitOf .k164R = .nmdg ∧ hiN .k164R = 5000 := by decide +kernel
  have h3 : unitOf .alco13 = .pct ∧ loN .alco13 = 200 := by decide +kernel
  have h4 : unitOf .alco13Floor = .mzp ∧ hiN .alco13Floor = 3 := by decide +kernel
  have hn : nmdgFine = 1700 := by decide +kernel
  have hm : mzp = 864700 := by decide +kernel
  rw [h0] at hv
  simp only [adm, fin, Side.maxGraver, Side.minBasic, Side.floorAmt, h1.1, h1.2, h3.1, h3.2, h4.1, h4.2, amt, hn, hm]
  omega

/-- Cash register: the repeat fine at the till (at most 170 UAH) is below the first financial sanction (the whole
sale) exactly when the sale is above 170 UAH. -/
theorem cash_threshold (s : Nat) :
    (adm .strict .cashRegister).maxGraver s < (fin .cashRegister).minBasic s ↔ 17000 < s := by
  have h1 : unitOf .k155_1TillR = .nmdg ∧ hiN .k155_1TillR = 10 := by decide +kernel
  have h3 : unitOf .rro17 = .pct ∧ loN .rro17 = 100 := by decide +kernel
  have hn : nmdgFine = 1700 := by decide +kernel
  simp only [adm, fin, Side.maxGraver, Side.minBasic, Side.floorAmt, h1.1, h1.2, h3.1, h3.2, amt, hn, Nat.max_zero]
  omega

/-- Non-payment: the official's repeat fine (at most 255 UAH) is below the company's 5 % fine once the debt paid late
reaches 5,100.20 UAH; below that it is not. (Separate persons, so this compares the two regimes, not one bill.) -/
theorem nonpayment_threshold (s : Nat) :
    ((adm .strict .nonPayment).maxGraver s < (fin .nonPayment).minBasic s ↔ 510020 ≤ s) := by
  have h1 : unitOf .k163_2R = .nmdg ∧ hiN .k163_2R = 15 := by decide +kernel
  have h3 : unitOf .p124_1 = .pct ∧ loN .p124_1 = 5 := by decide +kernel
  have hn : nmdgFine = 1700 := by decide +kernel
  simp only [adm, fin, Side.maxGraver, Side.minBasic, Side.floorAmt, h1.1, h1.2, h3.1, h3.2, amt, hn, Nat.max_zero]
  omega

/-- Customs: МК 485 needs intent ("з метою"), and its top (150 %) is below ПК 123.5's fine for intentional misuse
(200 %), on any positive sum: the graver conduct is fined more lightly in the Customs Code. -/
theorem customs_intent_lighter (u : Nat) (hu : 0 < u) :
    (adm .strict .customsBenefit).maxGraver u < (fin .customsBenefit).maxGraver u := by
  have h1 : unitOf .mk485 = .pct ∧ hiN .mk485 = 150 := by decide +kernel
  have h4 : unitOf .p123_4R = .pct ∧ hiN .p123_4R = 200 := by decide +kernel
  simp only [adm, fin, Side.maxGraver, Side.floorAmt, h1.1, h1.2, h4.1, h4.2, amt, Nat.max_zero]
  omega

end UaLaw.Rules.DoubleSanction
