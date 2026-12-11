/-!
# Mobilisation deferrals (Закон "Про мобілізаційну підготовку та мобілізацію", 3543-12, ст. 23)

Hand-encoded from the official texts: 3543-12 (archive edition 31.07.2026), the Law "Про військовий обов'язок і
військову службу" (2232-12, archive edition 06.08.2026) for who can be called at all, and Cabinet resolution
560-2024-п (read from build/sec, "Редакція станом на 15.08.2026") for the Order's own list of grounds and documents
(додаток 5). Every quote below is checked word for word by tools/rules-deferral.ts against the paragraph whose
anchor is given. Notes in plain words: docs/deferral-rules-notes.md.

## What ст. 23 says

* ч. 1 (#n633) "Не підлягають призову на військову службу під час мобілізації військовозобов’язані:" then 24 points:
  п. 1 reserved (#n634); п. 2 disability or "тимчасово непридатними ... на термін 6-12 місяців" (#n635); п. 3
  "троє і більше дітей віком до 18 років", unless alimony debt "перевищує суму платежів за три місяці" (#n636);
  п. 4 single parents (#n637); п. 5 a child with a disability "віком до 18 років" (#n638); п. 6 a child with a listed
  severe illness and no disability, with no age written (#n639); п. 7 "повнолітня дитина, яка є особою з
  інвалідністю I чи II групи" (#n640); п. 8 orphans (#n641); п. 9 constant care (#n642); п. 10 guardians of an
  incapable person (#n643); пп. 11, 12 a spouse with a disability (#n644, #n645); п. 13 a parent with a disability
  I or II group (#n646); п. 14 a second-degree relative (#n647); п. 15 a minor child and a serving spouse (#n648);
  пп. 16 to 23 offices (#n649 to #n656); п. 24 "інші ... у передбачених законом випадках" (#n657).
* ч. 2 (#n658) disabled persons and пп. 3-15 "можуть бути прийняті на військову службу за контрактом".
* ч. 3 (#n659) п. 1 students (#n660), п. 2 academics "не менш як на 0,75 ставки" (#n661), пп. 3, 4 relatives killed
  or missing (#n662, #n667), п. 5 families of Heroes of Ukraine (#n668), п. 6 civilians deprived of liberty (#n707).
* ч. 5 (#n670) "до досягнення 25-річного віку військовозобов’язані, які пройшли базову військову службу".
* ч. 6 (#n671) released from captivity. ч. 7 (#n722) a one-year contract "з числа громадян віком від 18 до 25
  років", "протягом 12 місяців з дня звільнення".
* ч. 10 (#n674) the registry gives a deferral under пп. 9-14 to at most one person per cared-for person.

## Who is called at all (2232-12)

* ст. 39 (#n770) only "резервісти та військовозобов’язані, які перебувають у запасі"; a призовник is not called.
* ст. 37 (#n2099) призовники are "віком до 25 років"; at 25 they become військовозобов’язані (#n2114).
  Officers trained under the reserve-officer programme become військовозобов’язані at any age (#n2313).
* ст. 28 (#n595, #n606, #n607, #n610) the reserve age limit is "до 60 років", "вищий офіцерський склад - до 65 років";
  ст. 37 ч. 6 (#n2154) removes those who "досягли граничного віку перебування в запасі".
* ст. 1 ч. 12 (#n1697) women on the register are called "у добровільному порядку".
* 3543-12 ст. 22 ч. 6 (#n630): men "віком від 18 до 60 років" must carry a registration document.

## The resolution (560-2024-п)

* Order п. 66 (#n265) and додаток 5 п. 3 (#n362) give the ч. 5 deferral to those who passed "базову
  загальновійськову підготовку відповідно до статті 10^1" of 2232-12 "чи базову військову службу". Art. 10^1 is
  repealed (2232-12 #n1713, "виключено на підставі Закону № 4826-IX від 25.03.2026"), and ч. 5 itself was amended by
  the same law (#n728) and now names only "базову військову службу".

## Assumptions (not in the text)

* Ages are whole years. "віком до 18 років" and "до 60 років" mean "has not yet reached" (ст. 37 ч. 6 #n2154 speaks
  of having "досягли" the limit, which supports this for 60). "від 18 до 25 років" in ч. 7 is modelled both ways
  (`incl`), like the "від A до B" bands in Pension.lean.
* "6-12 місяців" includes both ends (the Order's п. 63, #n259, says "від шести до 12 місяців").
* "протягом 12 місяців з дня звільнення" is fewer than 12 whole months since discharge.
* A child "на утриманні" and a child the person "виховує" are one flag (`Child.dependent`).
* A minor's disability has no group (children get the status "дитина з інвалідністю"); `Child.disability` holds the
  group only for an adult child.
* Conditions that are facts about third parties (constant-care findings, "відсутності інших осіб", relatives
  killed in action, offices) are Bool inputs, taken as established.
* Reservists' own age limit (служба у військовому резерві) is not modelled: they get the ст. 28 reserve limits.
* Health: a person is taken as fit unless `tempUnfitMonths` or `disabled` says otherwise (unfit persons are
  removed from the register, ст. 37 ч. 6 п. 3).
-/
namespace UaLaw.Rules.Deferral

/-! ## The person -/

inductive Sex | male | female
  deriving DecidableEq, Repr

/-- Military register (2232-12 ст. 37 ч. 1): призовник, військовозобов’язаний, резервіст, or none. -/
inductive Registry | none | conscript | liable | reservist
  deriving DecidableEq, Repr

/-- Rank groups as ст. 28 sorts them. Junior and senior officers share the second-category limit of 60. -/
inductive Rank | rankAndFile | juniorOfficer | seniorOfficer | higherOfficer
  deriving DecidableEq, Repr

/-- ч. 1 пп. 16-23: the offices, in the order of the law. -/
inductive Office
  | ministryHead        -- п. 16 (#n649)
  | mp                  -- п. 17 (#n650)
  | judge               -- п. 18 (#n651)
  | ombudsman           -- п. 19 (#n652)
  | auditChamber        -- п. 20 (#n653)
  | defenceStaff        -- п. 21 (#n654)
  | diplomat            -- п. 22 (#n655)
  | expertCivilServant  -- п. 23 (#n656)
  deriving DecidableEq, Repr

structure Child where
  age : Nat
  /-- "на утриманні" / "виховують" (one flag, an assumption). -/
  dependent : Bool := true
  /-- For a minor any `some` is "дитина з інвалідністю"; for an adult it is the group (1, 2 or 3). -/
  disability : Option Nat := none
  /-- ч. 1 п. 6: a listed severe illness confirmed by the ЛКК. -/
  severeIll : Bool := false
  /-- ч. 1 п. 4: the other parent died, lost parental rights, is missing, imprisoned, or the person raises the
  child alone by a court decision. -/
  otherParentGone : Bool := false
  /-- ч. 1 п. 8: an orphan or child deprived of parental care whom the person adopted, or is guardian, foster
  parent or patronage carer of. -/
  orphan : Bool := false
  deriving DecidableEq, Repr

/-- ч. 3 п. 1. -/
inductive Form | fullTime | dual | partTime
  deriving DecidableEq, Repr

inductive Study
  /-- "здобувачі ... які навчаються за денною або дуальною формою ... рівень освіти, що є вищим" -/
  | learner (form : Form) (higherLevel : Bool)
  | doctoral
  | intern
  deriving DecidableEq, Repr

/-- ч. 3 п. 2: a scientific or academic worker (needs a degree), a teacher (no degree), or a member or staff
member of the National Agency for Higher Education Quality (needs a degree and full-time work). -/
inductive AcadRole | scientific | pedagogical | naqa
  deriving DecidableEq, Repr

structure Academic where
  role : AcadRole
  degree : Bool
  /-- Share of a full rate at the main job, in hundredths (0,75 ставки is 75; full-time is 100). -/
  rate : Nat
  deriving DecidableEq, Repr

/-- ч. 7: a one-year contract signed under martial law. -/
structure YouthContract where
  ageAtContract : Nat
  monthsSinceDischarge : Nat
  /-- Discharged under ст. 26 ч. 5 п. 2 "а" or п. 3 "ж" of 2232-12. -/
  listedGround : Bool
  deriving DecidableEq, Repr

structure Person where
  age : Nat
  sex : Sex := .male
  registry : Registry := .liable
  rank : Rank := .rankAndFile
  reserved : Bool := false
  disabled : Bool := false
  tempUnfitMonths : Option Nat := none
  children : List Child := []
  /-- ч. 1 п. 3: alimony arrears and the monthly payment, in kopecks. -/
  alimonyDebt : Nat := 0
  alimonyMonthly : Nat := 0
  caresForNeedy : Bool := false         -- п. 9, with every condition of the point established
  guardianOfIncapable : Bool := false   -- п. 10
  spouseDisability : Option Nat := none -- пп. 11, 12: the spouse's group
  spouseListedCause : Bool := false     -- п. 12: the III group is due to a listed cause
  parentDisabledNoOther : Bool := false -- п. 13
  relativeCare : Bool := false          -- п. 14
  spouseServing : Bool := false         -- п. 15
  office : Option Office := none
  /-- 2232-12 глава XII п. 7^1 (#n1651): months since discharge from basic service extended under martial law,
  with no wish to continue. -/
  monthsSinceBasicDischarge : Option Nat := none
  study : Option Study := none
  academic : Option Academic := none
  atoLoss : Bool := false               -- ч. 3 п. 3
  warLoss : Bool := false               -- ч. 3 п. 4
  heroFamily : Bool := false            -- ч. 3 п. 5
  deprivedLiberty : Bool := false       -- ч. 3 п. 6
  basicServiceDone : Bool := false      -- ч. 5
  /-- Базова загальновійськова підготовка under ст. 10^1 of 2232-12 (repealed): only the resolution counts it. -/
  bzvpDone : Bool := false
  releasedPOW : Bool := false           -- ч. 6
  youthContract : Option YouthContract := none
  deriving Repr

/-! ## The grounds -/

inductive Ground
  | reserved | disability | tempUnfit | threeChildren | singleParent | disabledChild | sickChild
  | adultDisabledChild | orphanCare | constantCare | guardianIncapable | spouseDisabledI_II | spouseDisabledIII
  | parentDisabled | relativeCare | spouseServes | office (o : Office) | dischargedBasic
  | student | academic | atoLoss | warLoss | heroFamily | deprivedLiberty
  | basicService | releasedPOW | youthContract
  deriving DecidableEq, Repr

/-- "віком до 18 років": has not reached 18 (assumption). -/
def Child.minor (c : Child) : Bool := c.age < 18

/-- ч. 1 п. 2 (#n635): "на термін 6-12 місяців", both ends in. -/
def tempUnfitOk : Option Nat → Bool
  | some m => 6 ≤ m && m ≤ 12
  | none => false

/-- ч. 1 п. 3 (#n636): three or more dependent minors, and no arrears above three months of payments. -/
def ch1p3 (p : Person) : Bool :=
  3 ≤ (p.children.filter (fun c => c.dependent && c.minor)).length && !(3 * p.alimonyMonthly < p.alimonyDebt)

/-- ч. 1 п. 5 (#n638): a dependent child with a disability "віком до 18 років". -/
def ch1p5 (p : Person) : Bool := p.children.any (fun c => c.dependent && c.minor && c.disability.isSome)

/-- ч. 1 п. 6 (#n639): a child with a listed illness "але якій не встановлено інвалідність". The point writes no
age. -/
def ch1p6 (p : Person) : Bool := p.children.any (fun c => c.dependent && c.severeIll && c.disability.isNone)

/-- ч. 1 п. 7 (#n640): "повнолітня дитина, яка є особою з інвалідністю I чи II групи". -/
def ch1p7 (p : Person) : Bool :=
  p.children.any (fun c => c.dependent && !c.minor && (c.disability == some 1 || c.disability == some 2))

/-- ч. 3 п. 1 (#n660). -/
def studentOk : Option Study → Bool
  | some (.learner f higher) => (f == .fullTime || f == .dual) && higher
  | some .doctoral | some .intern => true
  | none => false

/-- ч. 3 п. 2 (#n661): "не менш як на 0,75 ставки"; NAQA "на умовах повної зайнятості" (read as a full rate). -/
def academicOk : Option Academic → Bool
  | some ⟨.scientific, deg, r⟩ => deg && 75 ≤ r
  | some ⟨.pedagogical, _, r⟩ => 75 ≤ r
  | some ⟨.naqa, deg, r⟩ => deg && r == 100
  | none => false

/-- "від 18 до 25 років": `incl` counts a person aged 25 in, otherwise not. -/
def band18to25 (incl : Bool) (a : Nat) : Bool := 18 ≤ a && (if incl then a ≤ 25 else a < 25)

/-- ч. 7 (#n722): the age is the age when the contract was signed ("були прийняті ... з числа громадян віком від 18
до 25 років"). -/
def ch7 (incl : Bool) : Option YouthContract → Bool
  | some y => band18to25 incl y.ageAtContract && y.listedGround && y.monthsSinceDischarge < 12
  | none => false

/-- ч. 5 as the law now reads it (#n670). -/
def lawCh5 (p : Person) : Bool := p.age < 25 && p.basicServiceDone

/-- ч. 5 as the resolution restates it (Order п. 66 #n265, додаток 5 п. 3): БЗВП under ст. 10^1 counts too. -/
def resCh5 (p : Person) : Bool := p.age < 25 && (p.basicServiceDone || p.bzvpDone)

/-- Every ground except ч. 5, each with its test. -/
def rules (incl : Bool) (p : Person) : List (Bool × Ground) :=
  [ (p.reserved, .reserved),
    (p.disabled, .disability),
    (tempUnfitOk p.tempUnfitMonths, .tempUnfit),
    (ch1p3 p, .threeChildren),
    (p.children.any (fun c => c.dependent && c.minor && c.otherParentGone), .singleParent),
    (ch1p5 p, .disabledChild),
    (ch1p6 p, .sickChild),
    (ch1p7 p, .adultDisabledChild),
    (p.children.any (fun c => c.dependent && c.minor && c.orphan), .orphanCare),
    (p.caresForNeedy, .constantCare),
    (p.guardianOfIncapable, .guardianIncapable),
    (p.spouseDisability == some 1 || p.spouseDisability == some 2, .spouseDisabledI_II),
    (p.spouseDisability == some 3 && p.spouseListedCause, .spouseDisabledIII),
    (p.parentDisabledNoOther, .parentDisabled),
    (p.relativeCare, .relativeCare),
    (p.spouseServing && p.children.any (·.minor), .spouseServes),
    (p.office.isSome, .office (p.office.getD .mp)),
    (p.monthsSinceBasicDischarge.any (· < 12), .dischargedBasic),
    (studentOk p.study, .student),
    (academicOk p.academic, .academic),
    (p.atoLoss, .atoLoss),
    (p.warLoss, .warLoss),
    (p.heroFamily, .heroFamily),
    (p.deprivedLiberty, .deprivedLiberty),
    (p.releasedPOW, .releasedPOW),
    (ch7 incl p.youthContract, .youthContract) ]

/-- The grounds a person has, given a reading of ч. 5 (`lawCh5` or `resCh5`) and of "від 18 до 25". -/
def grounds (ch5 : Person → Bool) (incl : Bool) (p : Person) : List Ground :=
  (rules incl p).filterMap (fun (b, g) => if b then some g else none) ++ (if ch5 p then [.basicService] else [])

/-- Deferred on any ground. -/
def deferred (ch5 : Person → Bool) (incl : Bool) (p : Person) : Bool :=
  (rules incl p).any (·.1) || ch5 p

theorem deferred_iff_grounds (ch5 : Person → Bool) (incl : Bool) (p : Person) :
    deferred ch5 incl p = !(grounds ch5 incl p).isEmpty := by
  unfold deferred grounds
  generalize rules incl p = rs
  induction rs with
  | nil => cases ch5 p <;> rfl
  | cons r rs ih => obtain ⟨b, g⟩ := r; cases b <;> simp_all

/-! ## Who is called (2232-12) -/

/-- ст. 28 ч. 2-4: "до 60 років", higher officers "до 65 років". -/
def ageLimit : Rank → Nat
  | .higherOfficer => 65
  | _ => 60

/-- Subject to compulsory call-up before any deferral: a man in the reserve (ст. 39 #n770), under the limit
(ст. 37 ч. 6 п. 4 #n2154). Women are called only "у добровільному порядку" (ст. 1 ч. 12 #n1697). -/
def callable (p : Person) : Bool :=
  p.sex == .male && (p.registry == .liable || p.registry == .reservist) && p.age < ageLimit p.rank

def compelled (ch5 : Person → Bool) (incl : Bool) (p : Person) : Bool := callable p && !deferred ch5 incl p

/-- 3543-12 ст. 22 ч. 6 (#n630): men "віком від 18 до 60 років" carry the document; `incl` counts age 60 in. -/
def checkBand (incl : Bool) (p : Person) : Bool :=
  p.sex == .male && 18 ≤ p.age && (if incl then p.age ≤ 60 else p.age < 60)

/-! ## Boundaries -/

def kid (a : Nat) : Child := { age := a }
def parent (ks : List Child) : Person := { age := 40, children := ks }

/-- "троє і більше дітей віком до 18 років": three minors count, two do not; a child turning 18 drops out and an
adult child does not make up the number. -/
theorem three_children_boundary :
    ch1p3 (parent [kid 17, kid 10, kid 5]) = true ∧
    ch1p3 (parent [kid 18, kid 10, kid 5]) = false ∧
    ch1p3 (parent [kid 17, kid 10]) = false ∧
    ch1p3 (parent [kid 25, kid 17, kid 10, kid 5]) = true ∧
    ch1p3 (parent [kid 17, kid 10, { kid 5 with dependent := false }]) = false := by decide +kernel

/-- Alimony arrears of exactly three months of payments keep the ground; one kopeck more loses it ("перевищує"). -/
theorem alimony_boundary (m : Nat) :
    ch1p3 { parent [kid 17, kid 10, kid 5] with alimonyDebt := 3 * m, alimonyMonthly := m } = true ∧
    ch1p3 { parent [kid 17, kid 10, kid 5] with alimonyDebt := 3 * m + 1, alimonyMonthly := m } = false := by
  simp [ch1p3, parent, kid, Child.minor]

/-- "6-12 місяців": exactly 6 to 12 months of temporary unfitness qualify, 5 and 13 do not. -/
theorem temp_unfit_window :
    (List.range 25).filter (fun m => tempUnfitOk (some m)) = [6, 7, 8, 9, 10, 11, 12] := by decide +kernel

/-- A child with a disability of group I or II keeps the parent deferred at every age: п. 5 until 18, п. 7 from 18. -/
theorem disabled_child_no_gap (a g : Nat) (hg : g = 1 ∨ g = 2) :
    (ch1p5 (parent [{ kid a with disability := some g }]) ||
      ch1p7 (parent [{ kid a with disability := some g }])) = true := by
  rcases hg with rfl | rfl <;> by_cases h : a < 18 <;> simp [ch1p5, ch1p7, parent, kid, Child.minor, h]

/-- With group III the parent's deferral under пп. 5, 7 ends on the child's 18th birthday. -/
theorem group_III_gap_at_18 :
    ch1p5 (parent [{ kid 17 with disability := some 3 }]) = true ∧
    ch1p5 (parent [{ kid 18 with disability := some 3 }]) = false ∧
    ch1p7 (parent [{ kid 18 with disability := some 3 }]) = false := by decide +kernel

/-- п. 6 writes no age: read literally, a severely ill child of 20 with no disability still qualifies, while п. 5
(with "віком до 18 років") stops at 18. -/
theorem sick_child_no_age_cap :
    ch1p6 (parent [{ kid 20 with severeIll := true }]) = true ∧
    ch1p5 (parent [{ kid 20 with disability := some 3 }]) = false := by decide +kernel

/-- ч. 3 п. 2: 0,75 of a rate is enough for a teacher, 0,74 is not; a NAQA member at 0,75 is not enough (full-time
needed); a researcher without a degree never qualifies. -/
theorem academic_boundary :
    academicOk (some ⟨.pedagogical, false, 75⟩) = true ∧ academicOk (some ⟨.pedagogical, false, 74⟩) = false ∧
    academicOk (some ⟨.naqa, true, 75⟩) = false ∧ academicOk (some ⟨.naqa, true, 100⟩) = true ∧
    academicOk (some ⟨.scientific, false, 100⟩) = false := by decide +kernel

/-- ч. 3 п. 1: part-time study never qualifies; repeating a level does not either. -/
theorem student_boundary :
    studentOk (some (.learner .dual true)) = true ∧ studentOk (some (.learner .partTime true)) = false ∧
    studentOk (some (.learner .fullTime false)) = false := by decide +kernel

/-- ч. 5 "до досягнення 25-річного віку": 24 yes, 25 no. -/
theorem basic_service_boundary :
    lawCh5 { age := 24, basicServiceDone := true } = true ∧
    lawCh5 { age := 25, basicServiceDone := true } = false := by decide +kernel

def contract (a m : Nat) : Option YouthContract := some ⟨a, m, true⟩

/-- ч. 7 "віком від 18 до 25 років": a contract signed at 25 counts under one reading and not the other, while ч. 5
of the same article says "до досягнення 25-річного віку" and leaves no doubt. The 12-month window: 11 yes, 12 no. -/
theorem youth_contract_readings :
    ch7 true (contract 25 3) = true ∧ ch7 false (contract 25 3) = false ∧
    ch7 true (contract 24 3) = true ∧ ch7 false (contract 24 3) = true ∧
    ch7 true (contract 17 3) = false ∧
    ch7 false (contract 20 11) = true ∧ ch7 false (contract 20 12) = false := by decide +kernel

/-- The age-25 cut of ч. 5 looks at the age now; ч. 7 at the age when the contract was signed. A person who signed
at 24 and is 26 now still has ч. 7 (within 12 months), but a person with basic service at 26 has no ч. 5. -/
theorem age_at_contract_vs_now :
    deferred lawCh5 false { age := 26, youthContract := contract 24 5 } = true ∧
    deferred lawCh5 false { age := 26, basicServiceDone := true } = false := by decide +kernel

/-! ## Who is called: the 25 and 60 limits -/

/-- A призовник (under 25, never served) is not called at all: no deferral is needed. -/
theorem conscript_never_called (ch5 : Person → Bool) (incl : Bool) (p : Person) (h : p.registry = .conscript) :
    compelled ch5 incl p = false := by
  simp [compelled, callable, h]

/-- Women are never compelled, whatever their grounds: ст. 1 ч. 12 makes their call-up voluntary. The "жінки та
чоловіки" of ч. 1 пп. 3-8, 15 change nothing for them under compulsion. -/
theorem women_never_compelled (ch5 : Person → Bool) (incl : Bool) (p : Person) (h : p.sex = .female) :
    compelled ch5 incl p = false := by
  simp [compelled, callable, h]

/-- "до 60 років": a rank-and-file man of 59 can be called, at 60 he cannot; a higher officer can be called up to 64. -/
theorem reserve_age_limits :
    callable { age := 59 } = true ∧ callable { age := 60 } = false ∧
    callable { age := 64, rank := .higherOfficer } = true ∧
    callable { age := 65, rank := .higherOfficer } = false := by decide +kernel

/-- A higher officer of 61 to 64 can be called but is outside the "від 18 до 60 років" band of ст. 22 ч. 6 under
either reading of "до 60" (at 60 the readings differ). -/
theorem higher_officer_outside_check_band :
    (List.range 70).filter (fun a => 18 ≤ a && callable { age := a, rank := .higherOfficer } &&
      !checkBand false { age := a, rank := .higherOfficer }) = [60, 61, 62, 63, 64] ∧
    (List.range 70).filter (fun a => 18 ≤ a && callable { age := a, rank := .higherOfficer } &&
      !checkBand true { age := a, rank := .higherOfficer }) = [61, 62, 63, 64] := by decide +kernel

/-- Under 25 is not a blanket exemption: a 22-year-old reserve officer (ст. 37 #n2313 puts him on the
військовозобов’язані register) with no basic service has no ground; one with basic service has ч. 5. -/
theorem under_25_not_blanket :
    compelled lawCh5 false { age := 22, rank := .juniorOfficer } = true ∧
    compelled lawCh5 false { age := 22, basicServiceDone := true } = false := by decide +kernel

/-! ## Overlaps -/

/-- Grounds stack: a father of three minors whose wife died, who is a student, holds three grounds at once. -/
theorem grounds_stack :
    grounds lawCh5 false { parent [{ kid 17 with otherParentGone := true }, kid 10, kid 5] with
      study := some (.learner .fullTime true) } = [.threeChildren, .singleParent, .student] := by decide +kernel

/-- How a ground can be set aside: ч. 2 (#n658) and ч. 4 (#n669) allow a contract, ч. 3 п. 6, ч. 5, 6, 7 allow
call-up "за їх згодою"; the rest name no route. -/
inductive Waiver | contract | consent | none
  deriving DecidableEq, Repr

def waiver : Ground → Waiver
  | .disability | .threeChildren | .singleParent | .disabledChild | .sickChild | .adultDisabledChild
  | .orphanCare | .constantCare | .guardianIncapable | .spouseDisabledI_II | .spouseDisabledIII
  | .parentDisabled | .relativeCare | .spouseServes => .contract
  | .student | .academic | .atoLoss | .warLoss | .heroFamily => .contract
  | .deprivedLiberty | .basicService | .releasedPOW | .youthContract => .consent
  | _ => .none

/-- ч. 2 names "Особи з інвалідністю" but not those "тимчасово непридатними" of the same п. 2, so the two halves of
п. 2 differ: one may sign a contract, the other has no route in ст. 23. -/
theorem point2_halves_differ : waiver .disability = .contract ∧ waiver .tempUnfit = .none := by decide

/-! ## The resolution against the law -/

/-- The law and the resolution disagree only for a person under 25 who passed БЗВП under the repealed ст. 10^1 and
not basic service. -/
theorem resolution_differs_only_on_bzvp (incl : Bool) (p : Person)
    (h : deferred resCh5 incl p ≠ deferred lawCh5 incl p) :
    p.age < 25 ∧ p.bzvpDone = true ∧ p.basicServiceDone = false := by
  unfold deferred resCh5 lawCh5 at h
  cases hr : (rules incl p).any (·.1) <;> cases hb : p.basicServiceDone <;> cases hz : p.bzvpDone <;>
    by_cases ha : p.age < 25 <;> simp_all

/-- The resolution never takes away what the law gives. -/
theorem resolution_wider (incl : Bool) (p : Person) (h : deferred lawCh5 incl p = true) :
    deferred resCh5 incl p = true := by
  unfold deferred resCh5 lawCh5 at *
  cases hr : (rules incl p).any (·.1) <;> cases hb : p.basicServiceDone <;> simp_all

/-- Such a person exists if a БЗВП graduate under 25 is on the військовозобов’язані register: the resolution defers
him, the law calls him. -/
theorem bzvp_case :
    compelled resCh5 false { age := 22, bzvpDone := true } = false ∧
    compelled lawCh5 false { age := 22, bzvpDone := true } = true := by decide +kernel

/-- A provision the resolution cites, and whether it is in force in the archive editions read here. -/
structure Cite where
  act : String
  provision : String
  inForce : Bool
  deriving DecidableEq, Repr

/-- The rows of додаток 5 (#n362), each as the part and point of ст. 23 it lists (point 0 for a part with no
points), with the provisions the row cites outside ст. 23. -/
def annex5 : List ((Nat × Nat) × List Cite) :=
  (List.range 24).map (fun i => ((1, i + 1),
    if i + 1 == 15 then [⟨"2232-12", "ст. 2 ч. 6", true⟩]
    else if i + 1 == 24 then [⟨"2232-12", "глава XII п. 7^1", true⟩] else [])) ++
  (List.range 6).map (fun i => ((3, i + 1), [])) ++
  [ ((5, 0), [⟨"2232-12", "ст. 10^1", false⟩]), ((6, 0), []), ((7, 0), [⟨"2232-12", "ст. 26 ч. 5", true⟩]) ]

/-- The parts and points of ст. 23 that defer (#n633 to #n657, #n659 to #n707, #n670, #n671, #n722). -/
def lawPoints : List (Nat × Nat) :=
  (List.range 24).map (fun i => (1, i + 1)) ++ (List.range 6).map (fun i => (3, i + 1)) ++ [(5, 0), (6, 0), (7, 0)]

/-- Every deferring point of ст. 23 has a row in додаток 5, every row names a point of ст. 23, and the only row that
cites a provision no longer in force is ч. 5's (ст. 10^1). -/
theorem annex5_matches_law :
    lawPoints.all (fun l => annex5.any (·.1 == l)) = true ∧
    annex5.all (fun r => lawPoints.contains r.1) = true ∧
    (annex5.filter (fun r => r.2.any (!·.inForce))).map (·.1) = [(5, 0)] := by decide +kernel

end UaLaw.Rules.Deferral
