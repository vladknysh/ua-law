import UaLaw.Rules.Brackets

/-!
# Criminal Code: gravity (art. 12) and limitation periods (art. 49)

Кримінальний кодекс України (2341-14). Hand-encoded; every quote is checked word for word by
tools/rules-criminal.ts against the paragraph whose anchor is given.

## Art. 12 (#n61–#n67, #n3538)

* #n63 ч. 2 кримінальний проступок: "основне покарання у виді штрафу в розмірі не більше трьох тисяч
  неоподатковуваних мінімумів доходів громадян або інше покарання, не пов’язане з позбавленням волі"
* #n65 ч. 4 нетяжкий злочин: штраф "не більше десяти тисяч" or позбавлення волі "не більше п’яти років"
* #n66 ч. 5 тяжкий злочин: штраф "не більше двадцяти п’яти тисяч" or позбавлення волі "не більше десяти років"
* #n67 ч. 6 особливо тяжкий злочин: штраф "понад двадцять п’ять тисяч", позбавлення волі "понад десять років"
  or довічне позбавлення волі
* #n3538 ч. 7: when a sanction provides both a fine and imprisonment as main penalties, gravity is read from the
  imprisonment term

Each part sets only a ceiling ("не більше"), so read alone a fine of 2,000 НМДГ meets ч. 2, ч. 4 and ч. 5.
What makes the classes disjoint is ч. 1 and ч. 3 ("поділяються"): an offence takes the lowest class whose ceiling
it meets. The ceilings meet their neighbours cleanly: "не більше 25 тисяч" / "понад 25 тисяч" and
"не більше 10 років" / "понад 10 років" leave no value in two classes and none in neither (unlike the
"до N" / "від N" ladders in Brackets.lean).

A sanction lists alternatives ("штрафом … або громадськими роботами …, або позбавленням волі …"). The article
does not say how to class a sanction whose alternatives fall in different classes, except for fine + imprisonment
(ч. 7). `readings` keeps the class each alternative gives; `classify` takes the gravest, as is usual.

## Art. 49 (#n211–#n218)

ч. 1: 2 years for a проступок "за який передбачене покарання менш суворе, ніж обмеження волі";
3 years for a проступок with обмеження волі, or a нетяжкий злочин with позбавлення волі "не більше двох років";
5 years for any other нетяжкий злочин; 10 for тяжкий; 15 for особливо тяжкий.
"Менш суворе" refers to the order of art. 51 (#n229–#n240): штраф, …, арешт, обмеження волі,
тримання в дисциплінарному батальйоні, позбавлення волі на певний строк, довічне позбавлення волі.

Out of scope: ч. 4 (the court decides for offences punishable by life), ч. 5 (no limitation for the listed
articles), ч. 6 (minors: the period starts at majority). Imprisonment is counted in whole years: every maximum
in the Code's sanctions is a whole number of years.
-/
namespace UaLaw.Rules.Criminal

/-- Art. 12 classes, mildest first. -/
inductive Gravity where
  /-- кримінальний проступок -/
  | misdemeanour
  /-- нетяжкий злочин -/
  | minor
  /-- тяжкий злочин -/
  | grave
  /-- особливо тяжкий злочин -/
  | especiallyGrave
  deriving DecidableEq, Repr

open Gravity

def Gravity.rank : Gravity → Nat
  | misdemeanour => 0 | minor => 1 | grave => 2 | especiallyGrave => 3

def Gravity.max (a b : Gravity) : Gravity := if a.rank ≤ b.rank then b else a

/-- The main penalties (основні покарання) a sanction provides, as alternatives. Only the largest fine and the
longest term matter to art. 12, so each kind is kept once. -/
structure Penalty where
  /-- Largest main fine, in НМДГ (неоподатковуваних мінімумів доходів громадян). -/
  fine : Option Nat := none
  /-- A main penalty below обмеження волі in art. 51 other than the fine: позбавлення права обіймати посади,
  громадські роботи, виправні роботи, службові обмеження, пробаційний нагляд, арешт. -/
  milder : Bool := false
  /-- обмеження волі (art. 51 п. 9) -/
  restraint : Bool := false
  /-- тримання в дисциплінарному батальйоні (art. 51 п. 10) -/
  disciplinary : Bool := false
  /-- Longest term of позбавлення волі на певний строк, in years. -/
  prison : Option Nat := none
  /-- довічне позбавлення волі -/
  life : Bool := false
  deriving DecidableEq, Repr

/-! ## Art. 12 -/

/-- Art. 12 ceilings for a fine, as brackets over НМДГ (outcome = `Gravity.rank`). ч. 2, 4 and 5 give only a
ceiling; ч. 6 starts after 25,000. -/
def fineLadder : List Bracket :=
  [⟨0, some 3000, 0⟩, ⟨0, some 10000, 1⟩, ⟨0, some 25000, 2⟩, ⟨25001, none, 3⟩]

/-- Art. 12 ceilings for imprisonment in years: ч. 4 "не більше п’яти", ч. 5 "не більше десяти", ч. 6 "понад десять". -/
def prisonLadder : List Bracket :=
  [⟨0, some 5, 1⟩, ⟨0, some 10, 2⟩, ⟨11, none, 3⟩]

/-- The class of a fine of `f` НМДГ: the lowest whose ceiling it meets. -/
def fineClass (f : Nat) : Gravity :=
  if f ≤ 3000 then misdemeanour else if f ≤ 10000 then minor else if f ≤ 25000 then grave else especiallyGrave

/-- The class of a term of `y` years. -/
def prisonClass (y : Nat) : Gravity :=
  if y ≤ 5 then minor else if y ≤ 10 then grave else especiallyGrave

/-- The class each alternative of the sanction gives on its own. Any main penalty other than the fine that is
not позбавлення волі gives a проступок (ч. 2 "інше покарання, не пов’язане з позбавленням волі"). Under ч. 7 a
fine next to imprisonment is not read. -/
def readings (p : Penalty) : List Gravity :=
  let fine := match p.fine, p.prison with
    | some f, none => [fineClass f]
    | _, _ => []
  let other := if p.milder || p.restraint || p.disciplinary then [misdemeanour] else []
  let prison := match p.prison with | some y => [prisonClass y] | none => []
  let life := if p.life then [especiallyGrave] else []
  (fine ++ other ++ prison ++ life).eraseDups

/-- Art. 12: the gravest reading. A sanction with no main penalty at all is not an offence; it gets `misdemeanour`. -/
def classify (p : Penalty) : Gravity := (readings p).foldl Gravity.max misdemeanour

/-- The class `ch7` would be without ч. 7, reading the fine next to imprisonment as well. -/
def classifyWithoutCh7 (p : Penalty) : Gravity :=
  let fine := match p.fine with | some f => fineClass f | none => misdemeanour
  Gravity.max fine (classify p)

/-- A fine of 2,000 НМДГ meets the ceilings of ч. 2, ч. 4 and ч. 5 at once: only "поділяються" makes it a проступок. -/
theorem fine_2000_three_ceilings : outcomes fineLadder 2000 = [0, 1, 2] := by decide
/-- Imprisonment of 3 years meets the ceilings of both ч. 4 and ч. 5. -/
theorem prison_3_two_ceilings : outcomes prisonLadder 3 = [1, 2] := by decide

/-- The fine ladder in closed form: which parts' ceilings a fine of `f` НМДГ meets. -/
theorem fine_outcomes (f : Nat) : outcomes fineLadder f =
    (if f ≤ 3000 then [0] else []) ++ (if f ≤ 10000 then [1] else []) ++ (if f ≤ 25000 then [2] else []) ++
    (if 25001 ≤ f then [3] else []) := by
  by_cases a : f ≤ 3000 <;> by_cases b : f ≤ 10000 <;> by_cases c : f ≤ 25000 <;> by_cases d : 25001 ≤ f <;>
    simp [outcomes, fineLadder, Bracket.covers, List.filter, a, b, c, d] <;> omega

/-- No gap: every fine meets at least one part. -/
theorem fine_no_gap (f : Nat) : (outcomes fineLadder f).length ≥ 1 := by
  rw [fine_outcomes]; by_cases a : f ≤ 3000 <;> by_cases b : f ≤ 10000 <;> by_cases c : f ≤ 25000 <;> by_cases d : 25001 ≤ f <;> simp [a, b, c, d] <;> omega
/-- The top boundary is clean: every fine is тяжкий ("не більше 25 тисяч") or особливо тяжкий ("понад"), never both. -/
theorem fine_top_boundary_clean (f : Nat) :
    ((outcomes fineLadder f).contains 2 != (outcomes fineLadder f).contains 3) = true := by
  rw [fine_outcomes]; by_cases a : f ≤ 3000 <;> by_cases b : f ≤ 10000 <;> by_cases c : f ≤ 25000 <;> by_cases d : 25001 ≤ f <;> simp [a, b, c, d] <;> omega
/-- Same for imprisonment: "не більше десяти років" / "понад десять років" split every term. -/
theorem prison_top_boundary_clean :
    (List.range 31).all (fun y => (outcomes prisonLadder y).contains 2 != (outcomes prisonLadder y).contains 3) = true := by
  decide
/-- `fineClass` is the lowest class whose ceiling the fine meets. -/
theorem fineClass_is_lowest (f : Nat) : some (fineClass f).rank = (outcomes fineLadder f).head? := by
  rw [fine_outcomes]; by_cases a : f ≤ 3000 <;> by_cases b : f ≤ 10000 <;> by_cases c : f ≤ 25000 <;> by_cases d : 25001 ≤ f <;> simp [fineClass, Gravity.rank, a, b, c, d] <;> omega
/-- `prisonClass` is the lowest class whose ceiling the term meets (checked up to 30 years). -/
theorem prisonClass_is_lowest :
    (List.range 31).all (fun y => some (prisonClass y).rank == (outcomes prisonLadder y).head?) = true := by decide
/-- The boundaries themselves: each "не більше N" keeps N in the lower class. -/
theorem boundaries :
    fineClass 3000 = misdemeanour ∧ fineClass 3001 = minor ∧ fineClass 10000 = minor ∧ fineClass 10001 = grave ∧
    fineClass 25000 = grave ∧ fineClass 25001 = especiallyGrave ∧
    prisonClass 5 = minor ∧ prisonClass 6 = grave ∧ prisonClass 10 = grave ∧ prisonClass 11 = especiallyGrave := by
  decide

/-- Imprisonment is never a проступок, whatever the term. -/
theorem prison_never_misdemeanour (y : Nat) : prisonClass y ≠ misdemeanour := by
  unfold prisonClass; by_cases h1 : y ≤ 5 <;> by_cases h2 : y ≤ 10 <;> simp [h1, h2]

/-- A larger fine never lowers the class. -/
theorem fineClass_monotone (f g : Nat) (h : f ≤ g) : (fineClass f).rank ≤ (fineClass g).rank := by
  unfold fineClass
  by_cases a : f ≤ 3000 <;> by_cases b : f ≤ 10000 <;> by_cases c : f ≤ 25000 <;>
    by_cases a' : g ≤ 3000 <;> by_cases b' : g ≤ 10000 <;> by_cases c' : g ≤ 25000 <;>
    simp [Gravity.rank, a, b, c, a', b', c'] <;> omega

/-! ### Real sanctions (quotes in tools/rules-criminal.ts) -/

/-- ст. 115 ч. 1 (#n747) умисне вбивство: "позбавленням волі на строк від семи до п'ятнадцяти років". -/
def st115_1 : Penalty := { prison := some 15 }
/-- ст. 185 ч. 1 (#n1211) крадіжка: штраф до 3,000, громадські і виправні роботи, пробаційний нагляд, обмеження волі. -/
def st185_1 : Penalty := { fine := some 3000, milder := true, restraint := true }
/-- ст. 129 ч. 1 (#n827) погроза вбивством: "пробаційним наглядом на строк до двох років або обмеженням волі". -/
def st129_1 : Penalty := { milder := true, restraint := true }
/-- ст. 134 ч. 1 (#n857): штраф до 100, роботи, обмеження волі до двох років "або позбавленням волі на той самий строк". -/
def st134_1 : Penalty := { fine := some 100, milder := true, restraint := true, prison := some 2 }
/-- ст. 136 ч. 1 (#n869): "штрафом від однієї тисячі до чотирьох тисяч … або громадськими роботами …, або пробаційним наглядом". -/
def st136_1 : Penalty := { fine := some 4000, milder := true }
/-- ст. 203^1 ч. 1 (#n1363): "штрафом від трьох тисяч до п'яти тисяч" and nothing else. -/
def st203_1_1 : Penalty := { fine := some 5000 }
/-- ст. 212 ч. 3 (#n1453): "штрафом від п'ятнадцяти тисяч до двадцяти п'яти тисяч" (позбавлення права is added to it). -/
def st212_3 : Penalty := { fine := some 25000 }
/-- ст. 203^2 ч. 1 (#n1370) unlicensed gambling: "штрафом від десяти тисяч до сорока тисяч", no other main penalty. -/
def st203_2_1 : Penalty := { fine := some 40000 }
/-- ст. 201^4 ч. 1 (#n4068) excise smuggling: "штрафом від двадцяти тисяч до сорока тисяч … або позбавленням волі на
строк від трьох до шести років". -/
def st201_4_1 : Penalty := { fine := some 40000, prison := some 6 }
/-- ст. 412 ч. 1 (#n2914): "штрафом до п'ятдесяти … або службовим обмеженням …, або триманням у дисциплінарному батальйоні". -/
def st412_1 : Penalty := { fine := some 50, milder := true, disciplinary := true }
/-- ст. 412 ч. 2 (#n2916): "триманням у дисциплінарному батальйоні на строк до двох років або позбавленням волі на строк до трьох років". -/
def st412_2 : Penalty := { disciplinary := true, prison := some 3 }

theorem real_classes :
    classify st115_1 = especiallyGrave ∧ classify st185_1 = misdemeanour ∧ classify st129_1 = misdemeanour ∧
    classify st134_1 = minor ∧ classify st203_1_1 = minor ∧ classify st212_3 = grave ∧
    classify st412_1 = misdemeanour ∧ classify st412_2 = minor := by decide

/-- A fine above 3,000 next to a non-custodial alternative (ст. 136 ч. 1): the fine reads нетяжкий злочин (ч. 4),
the community service reads кримінальний проступок (ч. 2 "інше покарання, не пов’язане з позбавленням волі"). -/
theorem st136_1_two_classes : readings st136_1 = [minor, misdemeanour] := by decide

/-- Fine-only, especially grave: ст. 203^2 ч. 1 is in the same class as murder (ст. 115 ч. 1), by a fine alone. -/
theorem gambling_as_grave_as_murder : classify st203_2_1 = classify st115_1 := by decide

/-- ч. 7 lowers the class: the same fine of up to 40,000 НМДГ is особливо тяжкий alone (ст. 203^2 ч. 1) and only
тяжкий when imprisonment of up to 6 years is offered beside it (ст. 201^4 ч. 1). Without ч. 7 it would be особливо тяжкий. -/
theorem ch7_lowers :
    classify st203_2_1 = especiallyGrave ∧ classify st201_4_1 = grave ∧ classifyWithoutCh7 st201_4_1 = especiallyGrave := by
  decide

/-- So adding a harsher alternative (imprisonment) to a sanction can lower its class: `classify` is not monotone
in the set of alternatives. -/
theorem adding_prison_can_lower : (classify { st203_2_1 with prison := some 6 }).rank < (classify st203_2_1).rank := by
  decide

/-! ## Art. 49 -/

/-- Two readings of "за який передбачене покарання …" in ч. 1 пп. 1–2: `any` = the sanction provides such a penalty
among its alternatives; `gravest` = its gravest main penalty is such a penalty (the way art. 12 is read). -/
inductive Reading where
  | any
  | gravest
  deriving DecidableEq, Repr

/-- The sanction provides imprisonment of at most two years (ч. 1 п. 2, ч. 3). -/
def prisonAtMost2 (p : Penalty) : Bool := match p.prison with | some y => y ≤ 2 | none => false

/-- Every period ч. 1 gives an offence of class `g` with sanction `p`, in years. -/
def periodsAs (r : Reading) (g : Gravity) (p : Penalty) : List Nat :=
  let below := match r with  -- п. 1 "покарання менш суворе, ніж обмеження волі"
    | .any => p.fine.isSome || p.milder
    | .gravest => !p.restraint && !p.disciplinary && p.prison.isNone && !p.life
  let restraint := match r with  -- п. 2 "покарання у виді обмеження волі"
    | .any => p.restraint
    | .gravest => p.restraint && !p.disciplinary && p.prison.isNone && !p.life
  match g with
  | misdemeanour => (if below then [2] else []) ++ (if restraint then [3] else [])
  | minor => if prisonAtMost2 p then [3] else [5]
  | grave => [10]
  | especiallyGrave => [15]

/-- Art. 49 ч. 1 for the class `classify` gives. -/
def periods (r : Reading) (p : Penalty) : List Nat := periodsAs r (classify p) p

/-- Limitation in years (art. 12 then art. 49 ч. 1, gravest reading of both). `none`: ч. 1 gives no period. -/
def limitation (p : Penalty) : Option Nat := (periods .gravest p).max?

/-- Exact values for each item of ч. 1. -/
theorem exact_values :
    limitation { fine := some 3000 } = some 2 ∧ limitation { milder := true } = some 2 ∧
    limitation { restraint := true } = some 3 ∧ limitation { prison := some 2 } = some 3 ∧
    limitation { prison := some 3 } = some 5 ∧ limitation { prison := some 5 } = some 5 ∧
    limitation { prison := some 10 } = some 10 ∧ limitation { prison := some 11 } = some 15 ∧
    limitation { life := true } = some 15 := by decide

/-- Imprisonment only: 1–2 years → 3, 3–5 → 5, 6–10 → 10, more → 15 (checked up to 30 years). -/
theorem prison_only :
    (List.range 31).all (fun y => limitation { prison := some (y + 1) } ==
      some (if y + 1 ≤ 2 then 3 else if y + 1 ≤ 5 then 5 else if y + 1 ≤ 10 then 10 else 15)) = true := by decide

/-- Fine only: up to 3,000 → 2, up to 10,000 → 5, up to 25,000 → 10, more → 15, for every fine.
A fine-only нетяжкий злочин never gets the 3 years of п. 2, which needs imprisonment. -/
theorem fine_only (f : Nat) : limitation { fine := some f } =
    some (if f ≤ 3000 then 2 else if f ≤ 10000 then 5 else if f ≤ 25000 then 10 else 15) := by
  have hc : classify { fine := some f } = fineClass f := by
    simp only [classify, readings]; generalize fineClass f = g; cases g <;> rfl
  simp only [limitation, periods, hc]
  unfold fineClass
  by_cases a : f ≤ 3000 <;> by_cases b : f ≤ 10000 <;> by_cases c : f ≤ 25000 <;>
    simp [periodsAs, prisonAtMost2, a, b, c]

/-- Sanctions to check art. 49 over: every combination of fines on and around the art. 12 boundaries,
the other kinds, and terms around 2, 5 and 10 years. -/
def grid : List Penalty := Id.run do
  let mut out := []
  for fine in [none, some 50, some 3000, some 3001, some 10000, some 10001, some 25000, some 25001] do
    for milder in [false, true] do for restraint in [false, true] do for disciplinary in [false, true] do
      for prison in [none, some 1, some 2, some 3, some 5, some 6, some 10, some 11, some 15] do
        for life in [false, true] do
          out := { fine, milder, restraint, disciplinary, prison, life } :: out
  return out

/-- The periods ч. 1 can give each class. -/
def classPeriods : Gravity → List Nat
  | misdemeanour => [2, 3]
  | minor => [3, 5]
  | grave => [10]
  | especiallyGrave => [15]

/-- Every sanction in `grid` gets a period its class allows. -/
theorem periods_by_class :
    grid.all (fun p => (limitation p).all (classPeriods (classify p)).contains) = true := by decide +kernel

/-- Monotone in gravity: each class's longest period is at most the next class's shortest. Not strict: a проступок
with обмеження волі and a нетяжкий злочин with imprisonment up to two years both get 3 years. -/
theorem monotone_in_gravity :
    [(misdemeanour, minor), (minor, grave), (grave, especiallyGrave)].all (fun (a, b) =>
      (classPeriods a).all fun x => (classPeriods b).all (x ≤ ·)) = true := by decide

/-- The only sanctions in `grid` with no period: a проступок whose gravest penalty is тримання в
дисциплінарному батальйоні (above обмеження волі in art. 51, so neither п. 1 nor п. 2). -/
theorem gap_only_disciplinary :
    grid.all (fun p => (limitation p).isSome ||
      (classify p == misdemeanour && p.disciplinary)) = true := by decide +kernel

/-- ст. 412 ч. 1: a проступок (art. 12 ч. 2) punishable by тримання в дисциплінарному батальйоні. Read by its gravest
penalty, ч. 1 gives no period; read by any of its penalties, п. 1 gives 2 years through the fine. -/
theorem st412_1_gap : limitation st412_1 = none ∧ periods .any st412_1 = [2] := by decide

/-- ст. 129 ч. 1: пробаційний нагляд is "менш суворе, ніж обмеження волі" and обмеження волі is in the sanction too,
so read by any penalty both п. 1 (2 years) and п. 2 (3 years) apply. Theft (ст. 185 ч. 1) too. -/
theorem probation_or_restraint_two_periods :
    periods .any st129_1 = [2, 3] ∧ periods .any st185_1 = [2, 3] ∧ limitation st129_1 = some 3 := by decide

/-- ст. 136 ч. 1: 5 years as a нетяжкий злочин, 2 as a кримінальний проступок. -/
theorem st136_1_two_periods :
    limitation st136_1 = some 5 ∧ periodsAs .gravest misdemeanour st136_1 = [2] := by decide

/-- A milder sanction can get a longer period: a fine of up to 5,000 НМДГ alone (ст. 203^1 ч. 1) gives 5 years;
offering imprisonment of up to two years beside it gives 3 (п. 2 via ч. 7). -/
theorem fine_only_outlasts_prison :
    limitation st203_1_1 = some 5 ∧ limitation { st203_1_1 with prison := some 2 } = some 3 := by decide

/-- Fine-only gambling (ст. 203^2 ч. 1) runs 15 years, like murder; excise smuggling with the same fine and
up to 6 years' imprisonment (ст. 201^4 ч. 1) runs 10. -/
theorem gambling_vs_smuggling :
    limitation st203_2_1 = some 15 ∧ limitation st115_1 = some 15 ∧ limitation st201_4_1 = some 10 := by decide

/-- The boundaries: 3,000 НМДГ is 2 years and 3,001 is 5; 25,000 is 10 and 25,001 is 15 (ст. 212 ч. 3 sits on 25,000). -/
theorem fine_boundaries :
    limitation { fine := some 3000 } = some 2 ∧ limitation { fine := some 3001 } = some 5 ∧
    limitation st212_3 = some 10 ∧ limitation { fine := some 25001 } = some 15 := by decide

/-! ### ч. 2 and ч. 3 -/

/-- ч. 2 (#n217), an offender who evaded investigation or trial: "а з часу вчинення кримінального проступку - п’ять
років" and then "якщо з часу вчинення кримінального правопорушення минуло п'ятнадцять років". A проступок is a
кримінальне правопорушення (art. 12 ч. 1), so it gets both. -/
def evasionPeriods : Gravity → List Nat
  | misdemeanour => [5, 15]
  | _ => [15]

/-- Evasion never shortens the period, and for an особливо тяжкий злочин it changes nothing: 15 either way. -/
theorem evasion_never_shorter :
    grid.all (fun p => match limitation p with
      | some n => (evasionPeriods (classify p)).all (n ≤ ·)
      | none => true) = true := by decide +kernel
theorem evasion_no_effect_for_gravest : evasionPeriods especiallyGrave = [15] ∧ limitation st115_1 = some 15 := by decide
/-- The проступок reads two caps. -/
theorem evasion_misdemeanour_two_caps : evasionPeriods misdemeanour = [5, 15] := by decide

/-- ч. 3 (#n218): a new злочин interrupts the period, "за винятком нетяжкого злочину, за який передбачено покарання у
вигляді позбавлення волі на строк не більше двох років". A проступок is not a злочин. -/
def interrupts (p : Penalty) : Bool :=
  match classify p with
  | misdemeanour => false
  | minor => !prisonAtMost2 p
  | _ => true

/-- ч. 3 and ч. 1 agree: a new offence interrupts exactly when its own period is 5 years or more (over `grid`). -/
theorem interrupts_iff_five_years :
    grid.all (fun p => match limitation p with
      | some n => interrupts p == (5 ≤ n)
      | none => true) = true := by decide +kernel

end UaLaw.Rules.Criminal
