/-!
# Single tax: who fits which group, and what each group pays (Податковий кодекс, 2755-17)

Спрощена система оподаткування: ст. 291 (groups and exclusions), ст. 293 (rates), ст. 295.5 (the holiday month),
and the military levy on single-tax payers in розділ XX підрозділ 10 п. 16^1. Hand-encoded; every quote is checked
word for word by tools/rules-tax.ts against the paragraph whose anchor is given.

## Groups (291.4)

* #n6951 group 1: a sole trader (ФОП) with no employees, doing "виключно" market retail and/or household services
  to the population, income "не перевищує 167 розмірів мінімальної заробітної плати"
* #n6952 to #n6954 group 2: a sole trader serving "платникам єдиного податку та/або населенню", producing or selling
  goods, or running a restaurant; staff "одночасно не перевищує 10 осіб"; income "не перевищує 834 розміри"
* #n6955 real estate agents (КВЕД 70.31), Internet access providers and jewellers "належать виключно до третьої
  групи"
* #n20923 group 3: sole traders with any staff, and legal entities; income "не перевищує 1167 розмірів"
* #n20924 to #n20927 group 3 for e-residents: services and goods "виключно на користь нерезидентів", no Ukrainian
  employees, no Ukrainian-source income except passive income, the same 1167 ceiling
* #n15148 group 4, legal entity: agricultural share "дорівнює або перевищує 75 відсотків"; no income ceiling
* #n15149 to #n15154 group 4, sole trader: a family farm, no employees, "не менше 0,5 гектара, але не більше 20
  гектарів"

Every ceiling is "не перевищує", so the ceiling value itself is inside the group: unlike the "до N" / "від N"
ladders of Brackets.lean, nothing here falls into two brackets with different outcomes. Groups are not brackets:
a business may fit several and chooses (291.3 "може самостійно обрати").

## Exclusions

* 291.5 (#n6972 to #n6995) bars groups 1-3: listed activities, leases over 0.2 ha of land, 400 m² of housing or 900 m²
  of other premises (#n6989), owners that are non-single-tax legal entities with 25 % or more (#n6992),
  non-residents (#n6994), tax debt.
* 291.8 (#n20929) lifts 291.5 for e-residents. An e-resident is by definition a non-resident (14.1.56^6, #n20866),
  so without 291.8 the e-resident group of #n20924 would be empty (`eResident_needs_291_8`).
* 291.5^1 (#n11987 to #n11990) bars group 4: more than 50 % of income from decorative plants, furs and the like,
  poultry farming, excise production, tax debt.

## Assumptions (not in the text)

* Income is counted in kopecks and areas in ares (1/100 ha); the minimum wage and the subsistence minimum come from
  the yearly budget law, not the Code (`Year`).
* Activities are coarse: `Activity` lumps every barred activity of 291.5.1-291.5.2 into `barred`.
* An e-resident's counted staff are taken to be Ukrainian citizens or residents (#n20925 bars only those).
* Rates are exact (no rounding); the Code's rounding rules are not modelled.
-/
namespace UaLaw.Rules.SingleTax

/-- Values the Code takes from the yearly budget law, in hryvnias: the monthly minimum wage and the subsistence
minimum for able-bodied persons, each "встановленої законом на 1 січня податкового (звітного) року". -/
structure Year where
  minWage : Nat
  subsistence : Nat
  deriving Repr

/-- Закон "Про Державний бюджет України на 2026 рік" (4695-20): ст. 8 #n34 "у місячному розмірі - 8647 гривень",
ст. 7 #n29 "працездатних осіб - 3328 гривень". -/
def y2026 : Year := ⟨8647, 3328⟩

/-- `n` minimum wages, in kopecks. -/
def minWages (y : Year) (n : Nat) : Nat := n * y.minWage * 100

inductive Group where
  | g1 | g2 | g3 | g4
  deriving DecidableEq, Repr

open Group

inductive Activity where
  /-- роздрібний продаж товарів з торговельних місць на ринках (#n6951) -/
  | marketRetail
  /-- побутові послуги населенню: the 40 kinds listed in 291.7 (#n6997) -/
  | householdServices
  /-- other services (#n6952) -/
  | services
  /-- виробництво та/або продаж товарів, other than market retail -/
  | goods
  /-- діяльність у сфері ресторанного господарства -/
  | restaurant
  /-- #n6955: real estate agency, Internet access, jewellery: group 3 only -/
  | groupThreeOnly
  deriving DecidableEq, Repr

open Activity

/-- A family farm run by a sole trader (#n15149 to #n15154). -/
structure Farm where
  /-- Agricultural land and water fund land, in ares (1/100 ha). -/
  areaAres : Nat
  /-- Only grows, fattens, catches, processes and sells its own produce (#n15150). -/
  ownProduceOnly : Bool := true
  /-- Works (except supply) at its tax address (#n15151). -/
  atTaxAddress : Bool := true
  /-- Members are only family (#n15153). -/
  familyOnly : Bool := true
  deriving DecidableEq, Repr

structure Business where
  legalEntity : Bool
  /-- Annual income, in kopecks. -/
  income : Nat
  /-- Employees counted under 291.4.1 (staff on maternity or childcare leave and mobilised staff are left out),
  at the busiest moment of the year. -/
  staff : Nat := 0
  activities : List Activity := []
  /-- Group 2: services also go to clients that are neither single-tax payers nor the population (#n6952). -/
  servesGeneralSystem : Bool := false
  /-- Any other ground of 291.5: an activity of 291.5.1-291.5.2, a financial institution (291.5.4), a branch of a
  non-single-tax entity (291.5.6), tax debt (291.5.8). -/
  barred : Bool := false
  /-- Leased out (291.5.3, sole traders): land in ares, housing in m², other premises in m². -/
  leasedLandAres : Nat := 0
  leasedHousingM2 : Nat := 0
  leasedPremisesM2 : Nat := 0
  /-- Percent of the capital held by legal entities that are not single-tax payers (291.5.5). -/
  nonSingleTaxOwnersPct : Nat := 0
  nonResident : Bool := false
  /-- Registered as a sole trader through the e-resident system (#n20924). -/
  eResident : Bool := false
  /-- e-residents: Ukrainian-source income other than passive income (#n20926). -/
  uaActiveIncome : Bool := false
  /-- Group 4, legal entity: share of agricultural production last year, percent (#n15148). -/
  agriSharePct : Nat := 0
  /-- Group 4, sole trader: the farm, if any. -/
  farm : Option Farm := none
  /-- Group 4: percent of agricultural income from decorative plants, wild animals, furs (291.5^1.1). -/
  decorativePct : Nat := 0
  /-- Any other ground of 291.5^1: poultry classes, excise production, tax debt on 1 January. -/
  group4Barred : Bool := false
  deriving Repr

/-- 291.5.3 (#n6989): "перевищує 0,2 гектара", "перевищує 400 квадратних метрів", "перевищує 900 квадратних метрів". -/
def leaseOk (b : Business) : Bool :=
  b.legalEntity || (b.leasedLandAres ≤ 20 && b.leasedHousingM2 ≤ 400 && b.leasedPremisesM2 ≤ 900)

/-- None of the grounds of 291.5. An e-resident is a non-resident by definition (#n20866). -/
def notBarred (b : Business) : Bool :=
  !b.barred && leaseOk b && b.nonSingleTaxOwnersPct < 25 && !(b.nonResident || b.eResident)

/-- The e-resident conditions of #n20924 to #n20926, with 291.5 lifted by 291.8. -/
def eResidentOk (b : Business) : Bool :=
  !b.legalEntity && b.staff == 0 && !b.uaActiveIncome

/-- Group 4 conditions (#n15148 to #n15154) and its exclusions (291.5^1). -/
def farmOk (b : Business) : Bool :=
  let entityOk : Bool := if b.legalEntity then decide (75 ≤ b.agriSharePct) else
    match b.farm with
    | none => false
    | some f => b.staff == 0 && f.ownProduceOnly && f.atTaxAddress && f.familyOnly && 50 ≤ f.areaAres && f.areaAres ≤ 2000
  entityOk && b.decorativePct ≤ 50 && !b.group4Barred

/-- Everything a group asks except income. -/
def qualifies (b : Business) : Group → Bool
  | g1 => !b.legalEntity && b.staff == 0 && b.activities.all (fun a => a == marketRetail || a == householdServices)
      && notBarred b
  | g2 => !b.legalEntity && b.staff ≤ 10 && b.activities.all (· != groupThreeOnly)
      && !(b.servesGeneralSystem && b.activities.any (fun a => a == services || a == householdServices))
      && notBarred b
  | g3 => if b.eResident then eResidentOk b else notBarred b
  | g4 => farmOk b

/-- Income ceilings in kopecks; group 4 has none. -/
def ceiling (y : Year) : Group → Option Nat
  | g1 => some (minWages y 167)
  | g2 => some (minWages y 834)
  | g3 => some (minWages y 1167)
  | g4 => none

def withinCeiling (y : Year) (g : Group) (income : Nat) : Bool :=
  match ceiling y g with
  | some c => income ≤ c
  | none => true

def eligible (y : Year) (b : Business) (g : Group) : Bool :=
  qualifies b g && withinCeiling y g b.income

/-- The groups a business may choose from. -/
def groups (y : Year) (b : Business) : List Group :=
  [g1, g2, g3, g4].filter (eligible y b)

/-! ## Income -/

/-- A hairdresser: a sole trader with no staff, providing household services. -/
def hairdresser (income : Nat) : Business := { legalEntity := false, income, activities := [householdServices] }

/-- At exactly 167, 834 and 1167 minimum wages (2026: 1 444 049, 7 211 598 and 10 091 049 hryvnias) the
hairdresser is still inside the group; one kopeck more and that group is gone. -/
theorem boundaries_2026 :
    groups y2026 (hairdresser (minWages y2026 167)) = [g1, g2, g3] ∧
    groups y2026 (hairdresser (minWages y2026 167 + 1)) = [g2, g3] ∧
    groups y2026 (hairdresser (minWages y2026 834)) = [g2, g3] ∧
    groups y2026 (hairdresser (minWages y2026 834 + 1)) = [g3] ∧
    groups y2026 (hairdresser (minWages y2026 1167)) = [g3] ∧
    groups y2026 (hairdresser (minWages y2026 1167 + 1)) = [] := by decide +kernel

theorem ceilings_2026 :
    minWages y2026 167 = 144404900 ∧ minWages y2026 834 = 721159800 ∧ minWages y2026 1167 = 1009104900 := by decide +kernel

/-- Income never enters anything but the ceiling. -/
theorem qualifies_ignores_income (b : Business) (i : Nat) (g : Group) :
    qualifies { b with income := i } g = qualifies b g := by
  cases g <;> rfl

/-- Monotone: earning less never takes a group away (any year, any business). -/
theorem eligible_antitone (y : Year) (b : Business) (g : Group) (i : Nat) (hi : i ≤ b.income)
    (h : eligible y b g = true) : eligible y { b with income := i } g = true := by
  unfold eligible at *
  rw [qualifies_ignores_income]
  simp only [Bool.and_eq_true] at h ⊢
  refine ⟨h.1, ?_⟩
  have h2 := h.2
  cases g <;> simp only [withinCeiling, ceiling, decide_eq_true_eq] at h2 ⊢ <;> omega

/-- The ceilings are nested in every year: 167 ≤ 834 ≤ 1167 minimum wages. -/
theorem ceilings_nested (y : Year) : minWages y 167 ≤ minWages y 834 ∧ minWages y 834 ≤ minWages y 1167 := by
  unfold minWages; constructor <;> omega

/-- No gap: any income up to 1167 minimum wages fits group 3, for a hairdresser and in every year. -/
theorem no_gap (y : Year) (i : Nat) (h : i ≤ minWages y 1167) : g3 ∈ groups y (hairdresser i) := by
  simp only [groups, List.mem_filter, List.mem_cons, List.mem_nil_iff, or_false]
  refine ⟨by simp, ?_⟩
  simp [eligible, qualifies, hairdresser, notBarred, leaseOk, withinCeiling, ceiling, h]

/-- Above 1167 minimum wages only group 4 is left, for every business and year. -/
theorem above_1167_only_group4 (y : Year) (b : Business) (h : minWages y 1167 < b.income) (g : Group)
    (hg : g ∈ groups y b) : g = g4 := by
  simp only [groups, List.mem_filter] at hg
  have h2 := hg.2
  cases g
  all_goals first
    | rfl
    | (simp only [eligible, withinCeiling, ceiling, minWages, Bool.and_eq_true, decide_eq_true_eq] at h2
       simp only [minWages] at h
       omega)

/-- Group 4 has no income ceiling: a farming company with 75 % agricultural share and a billion hryvnias of income. -/
theorem group4_no_ceiling :
    groups y2026 { legalEntity := true, income := 100000000000, agriSharePct := 75 } = [g4] := by decide +kernel

/-! ## Staff, land, shares, leases: each boundary value is inside -/

theorem staff_boundary :
    g2 ∈ groups y2026 { hairdresser 0 with staff := 10 } ∧ g2 ∉ groups y2026 { hairdresser 0 with staff := 11 } ∧
    g1 ∉ groups y2026 { hairdresser 0 with staff := 1 } ∧ g3 ∈ groups y2026 { hairdresser 0 with staff := 500 } := by
  decide +kernel

def farmer (ares : Nat) : Business := { legalEntity := false, income := 0, farm := some { areaAres := ares } }

/-- 0.5 ha and 20 ha are allowed; 0.49 ha and 20.01 ha are not. -/
theorem land_boundary :
    g4 ∈ groups y2026 (farmer 50) ∧ g4 ∈ groups y2026 (farmer 2000) ∧
    g4 ∉ groups y2026 (farmer 49) ∧ g4 ∉ groups y2026 (farmer 2001) := by decide +kernel

/-- A farmer with one employee leaves group 4 (#n15152). -/
theorem farmer_no_staff : g4 ∉ groups y2026 { farmer 100 with staff := 1 } := by decide +kernel

def agriCompany (pct : Nat) : Business := { legalEntity := true, income := 0, agriSharePct := pct }

theorem agri_share_boundary : g4 ∈ groups y2026 (agriCompany 75) ∧ g4 ∉ groups y2026 (agriCompany 74) := by decide +kernel

/-- 291.5^1.1 "понад 50 відсотків": exactly half from decorative plants is still group 4. -/
theorem decorative_boundary :
    g4 ∈ groups y2026 { agriCompany 90 with decorativePct := 50 } ∧
    g4 ∉ groups y2026 { agriCompany 90 with decorativePct := 51 } := by decide +kernel

/-- 291.5.5: 24 % held by general-system companies is fine, 25 % ("дорівнює або перевищує") is not. -/
theorem owners_boundary :
    g3 ∈ groups y2026 { agriCompany 0 with nonSingleTaxOwnersPct := 24 } ∧
    g3 ∉ groups y2026 { agriCompany 0 with nonSingleTaxOwnersPct := 25 } := by decide +kernel

/-- 291.5.3: leasing out 0.2 ha, 400 m² of housing or 900 m² of premises is fine; one unit more bars groups 1-3. -/
theorem lease_boundary :
    groups y2026 { hairdresser 0 with leasedLandAres := 20, leasedHousingM2 := 400, leasedPremisesM2 := 900 }
      = [g1, g2, g3] ∧
    groups y2026 { hairdresser 0 with leasedLandAres := 21 } = [] ∧
    groups y2026 { hairdresser 0 with leasedHousingM2 := 401 } = [] ∧
    groups y2026 { hairdresser 0 with leasedPremisesM2 := 901 } = [] := by decide +kernel

/-! ## Activities -/

/-- #n6955: a real estate agent is group 3 only, whatever the income. -/
theorem realtor_group3_only :
    groups y2026 { hairdresser 0 with activities := [groupThreeOnly] } = [g3] := by decide +kernel

/-- #n6952: serving a company on the general system costs group 2, not group 3. -/
theorem general_system_client :
    groups y2026 { hairdresser (minWages y2026 500) with activities := [services] } = [g2, g3] ∧
    groups y2026 { hairdresser (minWages y2026 500) with activities := [services], servesGeneralSystem := true }
      = [g3] := by decide +kernel

/-- A shop owner (not at a market) never fits group 1. -/
theorem shop_not_group1 : groups y2026 { hairdresser 0 with activities := [goods] } = [g2, g3] := by decide +kernel

/-! ## E-residents and 291.8 -/

def eRes : Business := { legalEntity := false, income := minWages y2026 1000, eResident := true, nonResident := true }

theorem eResident_group3 : groups y2026 eRes = [g3] := by decide +kernel

/-- Group 3 as it would read without 291.8: 291.5.7 bars every non-resident. -/
def qualifiesWithout291_8 (b : Business) : Bool :=
  (if b.eResident then eResidentOk b else true) && notBarred b

/-- Without 291.8 no e-resident could ever be in group 3: 14.1.56^6 makes every e-resident a non-resident, and
291.5.7 bars non-residents. -/
theorem eResident_needs_291_8 (b : Business) (h : b.eResident = true) : qualifiesWithout291_8 b = false := by
  simp [qualifiesWithout291_8, notBarred, h]

/-! ## Rates (ст. 293) -/

/-- Group 3 rate in percent: 3 % with VAT (#n12009), 5 % without (#n12010); jewellers and e-residents always 5 %
(#n12011). -/
def g3Rate (vatPayer jewellerOrERes : Bool) : Nat := if vatPayer && !jewellerOrERes then 3 else 5

/-- Group 3 single tax on a year's income, in kopecks × 100 (exact). Within the ceiling the group rate applies;
on the excess a sole trader pays 15 % (#n7096, #n7118), a legal entity "у подвійному розмірі ставок" (#n7103,
#n12014). -/
def g3Tax100 (y : Year) (legalEntity : Bool) (rate income : Nat) : Nat :=
  let c := minWages y 1167
  rate * min income c + (if legalEntity then 2 * rate else 15) * (income - c)

/-- Over the ceiling a sole trader pays 15 % on the excess, a legal entity 6 % (with VAT) or 10 % (without).
For every excess, the sole trader pays more. -/
theorem excess_sole_trader_pays_more (y : Year) (rate x : Nat) (hr : rate = 3 ∨ rate = 5) (hx : 0 < x) :
    g3Tax100 y true rate (minWages y 1167 + x) < g3Tax100 y false rate (minWages y 1167 + x) := by
  unfold g3Tax100
  simp only [Bool.false_eq_true, ↓reduceIte, Nat.add_sub_cancel_left]
  rcases hr with rfl | rfl <;> omega

/-- 293.2: the councils set group 1 and 2 rates, at most 10 % of the subsistence minimum (#n7080) and 20 % of the
minimum wage (#n7081) a month. In kopecks. -/
def g1MaxMonthly (y : Year) : Nat := y.subsistence * 10
def g2MaxMonthly (y : Year) : Nat := y.minWage * 20

theorem max_fixed_2026 : g1MaxMonthly y2026 = 33280 ∧ g2MaxMonthly y2026 = 172940 := by decide +kernel

/-! ## Military levy on single-tax payers (розділ XX підрозділ 10 п. 16^1) -/

/-- #n22751, #n22752: sole traders of groups 1, 2 and 4 and group 3 payers other than e-residents pay the levy.
A group 4 legal entity does not. -/
def levyPayer (b : Business) : Group → Bool
  | g1 | g2 => true
  | g3 => !b.eResident
  | g4 => !b.legalEntity

/-- #n22759: 10 % of the minimum wage a month for groups 1, 2 and 4, in kopecks. -/
def levyMonthlyFixed (y : Year) : Nat := y.minWage * 10

/-- #n22760: 1 % of income for group 3. Combined percentage on group 3 income: single tax plus levy. -/
def g3Combined (b : Business) (vatPayer : Bool) : Nat :=
  g3Rate vatPayer b.eResident + (if levyPayer b g3 then 1 else 0)

theorem g3_combined :
    g3Combined (hairdresser 0) false = 6 ∧ g3Combined (hairdresser 0) true = 4 ∧ g3Combined eRes true = 5 := by
  decide +kernel

/-- 2026: a group 1 sole trader pays a levy of 864.70 a month, while the council may charge at most 332.80 of single
tax: the levy is more than 2.5 times the largest group 1 tax. -/
theorem group1_levy_exceeds_tax_2026 :
    levyMonthlyFixed y2026 = 86470 ∧ g1MaxMonthly y2026 = 33280 ∧
    5 * g1MaxMonthly y2026 < 2 * levyMonthlyFixed y2026 := by decide +kernel

/-- In any year the group 2 levy is exactly half the largest group 2 tax (10 % and 20 % of the same wage). -/
theorem group2_levy_half (y : Year) : 2 * levyMonthlyFixed y = g2MaxMonthly y := by
  unfold levyMonthlyFixed g2MaxMonthly; omega

/-- The holiday month: 295.5 (#n7153) frees groups 1 and 2 from the single tax for one month a year, and 1.13
(#n22857) does the same for the levy, for the same groups. Group 4 sole traders pay the same fixed levy but get
no holiday month. -/
def holidayMonth : Group → Bool
  | g1 | g2 => true
  | g3 | g4 => false

theorem group4_levy_without_holiday :
    levyPayer (farmer 100) g4 = true ∧ holidayMonth g4 = false ∧ holidayMonth g1 = true := by decide +kernel

/-! ## Reorganisation by joining: "дорівнює 75 відсотків"

291.4.3 (#n11971) and 291.4.4-291.4.7 require an agricultural share that "дорівнює або перевищує 75 відсотків".
The last paragraph of 291.4.3 (#n17112), on reorganisation by joining (приєднання), says only "яка дорівнює
75 відсотків". Read literally, a participant with 80 % fails it. -/

def shareRule (pct : Nat) : Bool := 75 ≤ pct          -- #n11971 "дорівнює або перевищує 75 відсотків"
def shareRuleJoining (pct : Nat) : Bool := pct == 75  -- #n17112 "яка дорівнює 75 відсотків"

theorem joining_literal_reading :
    shareRule 80 = true ∧ shareRuleJoining 80 = false ∧ shareRule 75 = shareRuleJoining 75 := by decide +kernel

/-- The two rules part ways at every share above 75 % (checked over every whole percent). -/
theorem joining_agrees_only_at_75 :
    (List.range 101).all (fun p => (shareRule p == shareRuleJoining p) == (p ≤ 75)) = true := by decide +kernel

end UaLaw.Rules.SingleTax
