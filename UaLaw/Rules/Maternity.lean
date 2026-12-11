/-!
# Maternity leave length (КЗпП ст. 179, Закон "Про відпустки" ст. 17, Закон 1105-XIV ст. 18, Закон 796-XII ст. 30)

Hand-encoded; every quote is checked word for word by tools/rules-benefits.ts.

* 322-08 #n983 "70 календарних днів до пологів і 56 (у разі народження двох і більше дітей та у разі ускладнення
  пологів - 70) календарних днів після пологів"; 504/96-вр #n198–#n199 and 1105-14 #n1355 give the same days.
* 322-08 #n984 "обчислюється сумарно і становить 126 календарних днів (140 календарних днів - …)", and
  "надається жінкам повністю незалежно від кількості днів, фактично використаних до пологів".
* 322-08 #n1879: the 70 days before birth may be moved after it; the total stays 126 (140).
* Chornobyl: 796-12 #n349 (art. 30, point 10) and 1105-14 #n1356 (categories 1-3): 90 days before and 90 after.
  The Labour Code and the Law on leave say nothing about Chornobyl.
-/
namespace UaLaw.Rules.Maternity

structure Birth where
  /-- Two or more children. -/
  multiple : Bool
  complicated : Bool
  /-- Affected by the Chornobyl disaster (1105-14 #n1356 names categories 1-3). -/
  chornobyl : Bool
  deriving DecidableEq, Repr

structure Days where
  before : Nat
  after : Nat
  deriving DecidableEq, Repr

def Days.total (d : Days) : Nat := d.before + d.after

/-- Leave in calendar days before and after birth. -/
def leave (b : Birth) : Days :=
  if b.chornobyl then ⟨90, 90⟩ else ⟨70, if b.multiple || b.complicated then 70 else 56⟩

/-- The total the Labour Code states outright in #n984 (it states none for Chornobyl). -/
def statedTotal (b : Birth) : Nat := if b.multiple || b.complicated then 140 else 126

/-- Days left after birth when the woman used `usedBefore` days before it (an early birth): the leave is
"обчислюється сумарно", so unused days before birth move after it. -/
def afterBirth (b : Birth) (usedBefore : Nat) : Nat := (leave b).total - min usedBefore (leave b).before

/-- #n1879: move `k` of the days before birth to after it (at most all of them). -/
def Days.shift (d : Days) (k : Nat) : Days := ⟨d.before - min k d.before, d.after + min k d.before⟩

/-- The usual case and the longer one. -/
theorem standard : leave ⟨false, false, false⟩ = ⟨70, 56⟩ ∧ (leave ⟨false, false, false⟩).total = 126 := by decide
theorem twins_or_complicated : (leave ⟨true, false, false⟩).total = 140 ∧ (leave ⟨false, true, false⟩).total = 140 := by
  decide
/-- Twins after a complicated birth: the two grounds do not add up, still 140. -/
theorem grounds_do_not_stack : (leave ⟨true, true, false⟩).total = 140 := by decide

/-- #n983 and #n984 agree: the days before and after birth add up to the stated 126 or 140. -/
theorem parts_match_stated_total (m c : Bool) : (leave ⟨m, c, false⟩).total = statedTotal ⟨m, c, false⟩ := by
  cases m <;> cases c <;> decide

/-- Chornobyl: 180 days whatever the birth, longer than any other case. -/
theorem chornobyl_180 (m c : Bool) : (leave ⟨m, c, true⟩).total = 180 := by
  cases m <;> cases c <;> decide

/-- Every case is between 126 and 180 days. -/
theorem between_126_and_180 (b : Birth) : 126 ≤ (leave b).total ∧ (leave b).total ≤ 180 := by
  obtain ⟨m, c, ch⟩ := b; cases m <;> cases c <;> cases ch <;> decide

/-- An early birth costs no days: those used before plus those left after always make the full total. -/
theorem early_birth_keeps_total (b : Birth) (used : Nat) (h : used ≤ (leave b).before) :
    used + afterBirth b used = (leave b).total := by
  unfold afterBirth Days.total at *; omega

/-- #n1879: moving days before birth to after it never changes the total. -/
theorem shift_keeps_total (d : Days) (k : Nat) : (d.shift k).total = d.total := by
  simp only [Days.shift, Days.total]; omega

/-- Birth on day 50 of the 70 days before it: 76 days after a usual birth, 90 after twins. -/
theorem early_birth_example : afterBirth ⟨false, false, false⟩ 50 = 76 ∧ afterBirth ⟨true, false, false⟩ 50 = 90 := by
  decide

end UaLaw.Rules.Maternity
