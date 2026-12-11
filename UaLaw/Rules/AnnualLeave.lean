/-!
# Annual basic leave as a function (Закон "Про відпустки", ст. 6; 504/96-вр #n49–#n57)

Hand-encoded from the article; each clause's quote is checked word for word by tools/rules.ts.

* #n49 "не менш як 24 календарних дні"
* #n50 industry: "24 календарних дні із збільшенням за кожних два відпрацьованих роки на 2 календарних дні, але не більше 28"
* #n51 underground "глибиною 150 метрів і нижче … 28 календарних днів незалежно від стажу роботи";
  "глибиною до 150 метрів - 24 календарних дні із збільшенням на 4 календарних дні при стажі роботи … 2 роки і більше"
* #n53 mine rescue: militarised 30 days; civilian like #n50
* #n56 disability groups I and II: 30 days; group III: 26
* #n57 under 18: 31 days

Assumption (the article does not say it): when several clauses apply, the worker gets the largest.
-/
namespace UaLaw.Rules.AnnualLeave

inductive Job where
  | general
  | industry          -- #n50: coal, shale, metallurgy, power, open-pit and surface mining work
  | quarry (depthM : Nat)  -- #n51: underground / pit work at a given depth in metres
  | rescueMilitary    -- #n53
  | rescueCivil       -- #n53
  deriving DecidableEq, Repr

structure Worker where
  age : Nat
  disabilityGroup : Option Nat  -- 1, 2 or 3
  job : Job
  yearsWorked : Nat             -- стаж for #n50 and #n53
  yearsHere : Nat               -- стаж на даному підприємстві for #n51
  deriving Repr

/-- "24 … із збільшенням за кожних два відпрацьованих роки на 2 …, але не більше 28". -/
def stepped (years : Nat) : Nat := min 28 (24 + 2 * (years / 2))

/-- #n51 read literally: "150 метрів і нижче" includes 150, and so does "до 150". -/
def quarryReadings (depth yearsHere : Nat) : List Nat :=
  (if depth ≥ 150 then [28] else []) ++ (if depth ≤ 150 then [if yearsHere ≥ 2 then 28 else 24] else [])

def jobDays (w : Worker) : Nat :=
  match w.job with
  | .general => 24
  | .industry => stepped w.yearsWorked
  | .quarry d => (quarryReadings d w.yearsHere).foldl max 24
  | .rescueMilitary => 30
  | .rescueCivil => stepped w.yearsWorked

def disabilityDays : Option Nat → Nat
  | some 1 => 30 | some 2 => 30 | some 3 => 26 | _ => 0

def ageDays (age : Nat) : Nat := if age < 18 then 31 else 0

/-- Annual basic leave in calendar days, the largest entitlement that applies. -/
def basicLeave (w : Worker) : Nat := max 24 (max (jobDays w) (max (disabilityDays w.disabilityGroup) (ageDays w.age)))

/-- #n49: never below 24 days. -/
theorem at_least_24 (w : Worker) : 24 ≤ basicLeave w := Nat.le_max_left _ _

/-- #n57: anyone under 18 gets at least 31 days. -/
theorem minor_at_least_31 (w : Worker) (h : w.age < 18) : 31 ≤ basicLeave w := by
  unfold basicLeave ageDays; simp [h]; omega

/-- #n50: the industry step never passes 28 and never falls with more years (checked up to 60 years). -/
theorem stepped_capped : (List.range 61).all (fun y => stepped y ≤ 28) = true := by decide
theorem stepped_monotone : (List.range 60).all (fun y => stepped y ≤ stepped (y + 1)) = true := by decide
/-- It takes 4 years of work to reach the cap of 28. -/
theorem stepped_reaches_cap : stepped 3 = 26 ∧ stepped 4 = 28 := by decide

/-- #n51 at exactly 150 m with under 2 years here: the two clauses give 28 and 24 days. -/
theorem depth_150_two_answers : quarryReadings 150 1 = [28, 24] := by decide
/-- At any other depth there is one answer. -/
theorem other_depths_one_answer : (List.range 400).all (fun d => d == 150 || (quarryReadings d 1).length == 1) = true := by decide +kernel

end UaLaw.Rules.AnnualLeave
