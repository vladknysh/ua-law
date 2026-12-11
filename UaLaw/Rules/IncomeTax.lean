import UaLaw.Rules.SingleTax

/-!
# Personal income tax and the military levy on a plain salary (Податковий кодекс, 2755-17)

Hand-encoded; every quote is checked word for word by tools/rules-tax.ts.

* 167.1 (#n3851) "Ставка податку становить 18 відсотків бази оподаткування" for salary
* 167.5.4 (#n14567) dividends from non-payers of profit tax: "у половинному розмірі ставки, встановленої у пункті
  167.1"
* 164.6 (#n3696) salary base: "нарахована заробітна плата, зменшена на ... суму податкової соціальної пільги"
* 169.1.1 (#n3917) the tax social benefit (податкова соціальна пільга): "50 відсоткам розміру прожиткового
  мінімуму для працездатної особи"
* 169.4.1 (#n3953) only for monthly pay that does not exceed the subsistence minimum "помноженого на 1,4 та
  округленого до найближчих 10 гривень"
* розділ XX підрозділ 10 п. 16^1 (military levy, військовий збір): 1.2 (#n22754) object "доходи, визначені статтею
  163"; 1.3 (#n22758) "5 відсотків"; (#n22761) "1,5 відсотка" on military pay; (#n22762) 1.5 % for everyone from
  the year after the third year after martial law ends.

## The levy base under the benefit: two readings

The levy is charged on "доходи, визначені статтею 163" (#n22754). Art. 163 names the object "загальний місячний
(річний) оподатковуваний дохід" (#n3621), and 169.1 (#n3916) says the benefit reduces exactly that: "на зменшення
суми загального місячного оподатковуваного доходу". So one reading charges the levy on gross pay, another on pay
minus the benefit. `LevyBase` keeps both; the theorems hold under each.

## Assumptions (not in the text)

* Amounts in kopecks; taxes are exact (scaled by 1000), with no rounding to the kopeck.
* Only the basic benefit of 169.1.1; the larger benefits of 169.1.2-169.1.4 and their caps are not modelled.
* Ties in "округленого до найближчих 10 гривень" round up (the text does not say; 2026 has no tie).
* Contributions to the Накопичувальний фонд and pension funds (also deducted in 164.6) are left out.
* A base cannot go below zero (`Nat` subtraction).
-/
namespace UaLaw.Rules.IncomeTax

open UaLaw.Rules.SingleTax (Year y2026 minWages)

/-! ## Rates, in tenths of a percent -/

/-- 167.1 (#n3851): 18 %. -/
def pitRate : Nat := 180
/-- 16^1 1.3 п. 1 (#n22758): 5 %. -/
def levyRate : Nat := 50
/-- 16^1 1.3 п. 4 (#n22761): 1.5 % on military pay. -/
def levyRateMilitary : Nat := 15
/-- 167.5.4 (#n14567): half the rate of 167.1. -/
def dividendRateNonPayer : Nat := pitRate / 2

theorem combined_rates : pitRate + levyRate = 230 ∧ pitRate + levyRateMilitary = 195 := by decide
theorem dividend_half : dividendRateNonPayer = 90 := by decide

/-! ## The tax social benefit -/

/-- 169.1.1 (#n3917): 50 % of the monthly subsistence minimum, in kopecks. -/
def benefit (y : Year) : Nat := y.subsistence * 50

/-- 169.4.1 (#n3953): the subsistence minimum × 1.4, rounded to the nearest 10 hryvnias, in kopecks.
`subsistence * 14` is in tenths of a hryvnia; `/ 100` counts tens of hryvnias. -/
def benefitCap (y : Year) : Nat := (y.subsistence * 14 + 50) / 100 * 1000

/-- 2026: the benefit is 1664.00 and the pay cap 4660.00 (3328 × 1.4 = 4659.20, rounded to 4660). -/
theorem benefit_2026 : benefit y2026 = 166400 ∧ benefitCap y2026 = 466000 := by decide

/-- 2026: the cap (4660) is below the monthly minimum wage (8647), so nobody paid at least the minimum wage
for a month can get the benefit. -/
theorem cap_below_min_wage_2026 : benefitCap y2026 < minWages y2026 1 := by decide

/-! ## Net pay -/

/-- What the levy is charged on: gross pay, or pay after the benefit (see the module note). -/
inductive LevyBase where
  | gross
  | afterBenefit
  deriving DecidableEq, Repr

/-- One month's salary from one employer, in kopecks. -/
structure Salary where
  gross : Nat
  /-- The employee filed the benefit application with this employer (169.2.2). -/
  claimsBenefit : Bool := false
  deriving Repr

def benefitApplies (y : Year) (s : Salary) : Bool := s.claimsBenefit && s.gross ≤ benefitCap y

/-- 164.6 (#n3696): salary minus the benefit, when it applies. -/
def pitBase (y : Year) (s : Salary) : Nat := if benefitApplies y s then s.gross - benefit y else s.gross

def levyBase (r : LevyBase) (y : Year) (s : Salary) : Nat :=
  match r with
  | .gross => s.gross
  | .afterBenefit => pitBase y s

/-- Net pay in kopecks × 1000: gross minus 18 % income tax minus 5 % levy. -/
def net1000 (r : LevyBase) (y : Year) (s : Salary) : Nat :=
  1000 * s.gross - pitRate * pitBase y s - levyRate * levyBase r y s

/-- Without the benefit, net pay is 77 % of gross under either reading, in any year. -/
theorem net_is_77_percent (r : LevyBase) (y : Year) (g : Nat) : net1000 r y ⟨g, false⟩ = 770 * g := by
  cases r <;> simp [net1000, levyBase, pitBase, benefitApplies, pitRate, levyRate] <;> omega

/-- Without the benefit a raise never lowers net pay. -/
theorem raise_never_lowers_net (r : LevyBase) (y : Year) (g g' : Nat) (h : g ≤ g') :
    net1000 r y ⟨g, false⟩ ≤ net1000 r y ⟨g', false⟩ := by
  rw [net_is_77_percent, net_is_77_percent]; omega

/-- Above the cap the benefit never applies, so net pay is again 77 % of gross. -/
theorem net_above_cap (r : LevyBase) (y : Year) (s : Salary) (h : benefitCap y < s.gross) :
    net1000 r y s = 770 * s.gross := by
  have : benefitApplies y s = false := by
    simp [benefitApplies]; intro; omega
  cases r <;> simp [net1000, levyBase, pitBase, this, pitRate, levyRate] <;> omega

/-- 2026, gross-pay reading: a worker with the benefit earning 4660.00 takes home 3887.72. Every gross pay above
4660.00 up to and including 5048.98 takes home less; from 5048.99 on, more. -/
theorem cliff_2026_gross (g : Nat) (hg : 466000 < g) :
    net1000 .gross y2026 ⟨g, true⟩ < net1000 .gross y2026 ⟨466000, true⟩ ↔ g ≤ 504898 := by
  have hc : benefitCap y2026 = 466000 := by decide
  have at_cap : net1000 .gross y2026 ⟨466000, true⟩ = 388772000 := by decide
  rw [net_above_cap .gross y2026 ⟨g, true⟩ (by simp only [hc]; omega), at_cap]
  dsimp only
  omega

/-- The same under the after-benefit reading: 4660.00 takes home 3970.92, and every pay up to and including 5157.03 takes home
less. -/
theorem cliff_2026_after_benefit (g : Nat) (hg : 466000 < g) :
    net1000 .afterBenefit y2026 ⟨g, true⟩ < net1000 .afterBenefit y2026 ⟨466000, true⟩ ↔ g ≤ 515703 := by
  have hc : benefitCap y2026 = 466000 := by decide
  have at_cap : net1000 .afterBenefit y2026 ⟨466000, true⟩ = 397092000 := by decide
  rw [net_above_cap .afterBenefit y2026 ⟨g, true⟩ (by simp only [hc]; omega), at_cap]
  dsimp only
  omega

/-- The two readings give different levies on the same pay: at 4000.00 with the benefit, 200.00 or 116.80. -/
theorem levy_two_readings_2026 :
    levyRate * levyBase .gross y2026 ⟨400000, true⟩ = 20000000 ∧
    levyRate * levyBase .afterBenefit y2026 ⟨400000, true⟩ = 11680000 := by decide

/-! ## When the wartime levy ends

#n22753: the levy on single-tax payers runs "з 1 січня 2025 року по 31 грудня третього календарного року,
наступного за роком, у якому буде припинено або скасовано воєнний стан". #n22762: the 5 % levy on salaries drops to
1.5 % "Починаючи з 1 січня року, наступного за третім календарним роком після року" martial law ends. -/

/-- Does the single-tax levy apply in `year`, if martial law ends in `endYear`? -/
def singleTaxLevyApplies (endYear year : Nat) : Bool := 2025 ≤ year && year ≤ endYear + 3

/-- The salary levy rate in `year`, in tenths of a percent. -/
def salaryLevyRate (endYear year : Nat) : Nat := if endYear + 3 < year then 15 else levyRate

/-- The two clocks agree: from 2025 on, the single-tax levy applies in exactly the years the salary levy is 5 %,
whatever year martial law ends. -/
theorem levy_clocks_agree (endYear year : Nat) (h : 2025 ≤ year) :
    singleTaxLevyApplies endYear year = true ↔ salaryLevyRate endYear year = 50 := by
  unfold singleTaxLevyApplies salaryLevyRate levyRate
  split <;> simp <;> omega

end UaLaw.Rules.IncomeTax
