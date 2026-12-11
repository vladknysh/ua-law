/-!
# Probation period at hiring (КЗпП ст. 26–27; 322-08 #n164, #n167–#n168)

Hand-encoded; every quote is checked word for word by tools/rules-benefits.ts.

* #n167 "не може перевищувати трьох місяців, а в окремих випадках, за погодженням з відповідним виборним органом
  первинної профспілкової організації, - шести місяців"
* #n168 "робітників не може перевищувати одного місяця"
* #n164 no probation for: people under eighteen, a fixed-term contract "строком до 12 місяців", temporary and
  seasonal work, pregnant women, and the other groups listed in `Exemption`.

Both caps of #n167 and #n168 are limits ("не може перевищувати"), so a worker hired with union consent is bound
by both, and the smaller wins. The default "якщо інше не встановлено законодавством України" is not modelled:
other laws (civil service, police) set their own terms.
-/
namespace UaLaw.Rules.Probation

/-- The groups of #n164 that need no number to identify. -/
inductive Exemption where
  | youngWorkerAfterVocationalSchool
  | youngSpecialistAfterUniversity
  | dischargedFromMilitaryService
  | disabledReferred
  | elected
  | competitionWinner
  | internedOffJob            -- стажування з відривом від основної роботи
  | pregnant
  | singleMotherChildUnder14OrDisabled
  | temporaryOrSeasonal
  | internallyDisplaced
  | relocatingOrTransferred   -- робота в іншій місцевості, переведення на інше підприємство
  deriving DecidableEq, Repr

def Exemption.all : List Exemption :=
  [.youngWorkerAfterVocationalSchool, .youngSpecialistAfterUniversity, .dischargedFromMilitaryService,
   .disabledReferred, .elected, .competitionWinner, .internedOffJob, .pregnant, .singleMotherChildUnder14OrDisabled,
   .temporaryOrSeasonal, .internallyDisplaced, .relocatingOrTransferred]

structure Hire where
  age : Nat
  /-- A worker (робітник) rather than an employee in an office or specialist post (#n168). -/
  isWorker : Bool
  /-- The union body agreed to a longer term (#n167, "в окремих випадках"). -/
  unionConsent : Bool
  /-- `some m` for a fixed-term contract of `m` months. -/
  fixedTermMonths : Option Nat
  exemptions : List Exemption
  deriving Repr

/-- #n164: probation may not be set at all. "до 12 місяців" is read as including 12. -/
def exempt (h : Hire) : Bool :=
  h.age < 18 || !h.exemptions.isEmpty || (match h.fixedTermMonths with | some m => m ≤ 12 | none => false)

/-- The longest probation in months, or `none` when none may be set. -/
def maxMonths (h : Hire) : Option Nat :=
  if exempt h then none
  else some (min (if h.unionConsent then 6 else 3) (if h.isWorker then 1 else 6))

/-- An adult office hire on an open-ended contract, no union consent. -/
def base : Hire := ⟨30, false, false, none, []⟩

theorem default_three_months : maxMonths base = some 3 := by decide
theorem union_consent_six_months : maxMonths { base with unionConsent := true } = some 6 := by decide
/-- A worker hired with union consent: #n167 allows 6 months, #n168 caps workers at 1; 1 wins. -/
theorem worker_one_month_even_with_consent :
    maxMonths { base with isWorker := true, unionConsent := true } = some 1 := by decide

/-- Probation never exceeds 6 months, and never 3 without union consent. -/
theorem at_most_six (h : Hire) (n : Nat) (hn : maxMonths h = some n) : n ≤ 6 := by
  obtain ⟨_, w, u, _, _⟩ := h
  unfold maxMonths at hn; split at hn
  · simp at hn
  · cases w <;> cases u <;> simp at hn <;> omega
theorem at_most_three_without_consent (h : Hire) (n : Nat) (hc : h.unionConsent = false)
    (hn : maxMonths h = some n) : n ≤ 3 := by
  obtain ⟨_, w, u, _, _⟩ := h
  simp only at hc; subst hc
  unfold maxMonths at hn; split at hn
  · simp at hn
  · cases w <;> simp at hn <;> omega

/-- A 12-month fixed-term contract allows no probation; a 13-month one allows the usual 3 months. -/
theorem fixed_term_boundary :
    maxMonths { base with fixedTermMonths := some 12 } = none ∧
    maxMonths { base with fixedTermMonths := some 13 } = some 3 := by decide

/-- Age: none at 17, the usual 3 months at 18. -/
theorem age_boundary : maxMonths { base with age := 17 } = none ∧ maxMonths { base with age := 18 } = some 3 := by
  decide

/-- Every listed group is exempt, whatever else is true of the hire. -/
theorem listed_groups_exempt (h : Hire) (e : Exemption) (he : e ∈ h.exemptions) : maxMonths h = none := by
  have : h.exemptions.isEmpty = false := by
    cases hs : h.exemptions with
    | nil => simp [hs] at he
    | cons _ _ => rfl
  simp [maxMonths, exempt, this]
theorem twelve_groups : Exemption.all.length = 12 := by decide

end UaLaw.Rules.Probation
