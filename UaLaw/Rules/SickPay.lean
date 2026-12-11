import UaLaw.Rules.Brackets

/-!
# Sick pay as a percentage of average pay (Закон 1105-XIV, ст. 17; 1105-14 #n1344–#n1351)

"Про загальнообов'язкове державне соціальне страхування", art. 17 (not art. 24, which sets deadlines).
Hand-encoded; every quote is checked word for word by tools/rules-benefits.ts.

* #n1345 "50 відсотків … страховий стаж до трьох років"
* #n1346 "60 відсотків … страховий стаж від трьох до п’яти років"
* #n1347 "70 відсотків … страховий стаж від п’яти до восьми років"
* #n1348 "100 відсотків … страховий стаж понад вісім років"
* #n1349 100 % for listed categories (Chornobyl categories 1-3, war veterans, donors, …), whatever the record
* #n1351 under a Cabinet quarantine, people in self-isolation or observation get 50 % "незалежно від страхового
  стажу"; medical workers and rehabilitation specialists 100 %

Record is counted here in whole months, so "до трьох років" is `[0, 36]` and "понад вісім років" starts at 97.
Out of scope: Diia City residents (#n1350: paid from the salary that bore contributions, not a percentage)
and the monthly cap of #n1352.

Assumption (the article does not say it): when two clauses give different percentages, the person gets the larger.
`readings` keeps every answer the text gives, so the theorems can show where that assumption matters.
-/
namespace UaLaw.Rules.SickPay

/-- #n1345–#n1348 as brackets over months of insurance record. -/
def ladder : List Bracket :=
  [⟨0, some 36, 50⟩, ⟨36, some 60, 60⟩, ⟨60, some 96, 70⟩, ⟨97, none, 100⟩]

structure Insured where
  recordMonths : Nat
  /-- One of the categories of #n1349 (100 % regardless of record). -/
  specialCategory : Bool
  /-- In self-isolation, observation or a quarantine hospital during a Cabinet quarantine (#n1351). -/
  quarantineIsolation : Bool
  /-- A medical worker or rehabilitation specialist (the exception inside #n1351). -/
  medical : Bool
  deriving Repr

/-- Every percentage the text gives this person. Under quarantine isolation the record ladder is replaced
("незалежно від страхового стажу"), but nothing says #n1349 is. -/
def readings (p : Insured) : List Nat :=
  let special := if p.specialCategory then [100] else []
  if p.quarantineIsolation then (if p.medical then [100] else [50]) ++ special
  else outcomes ladder p.recordMonths ++ special

/-- Sick pay in percent of average pay: the largest reading. -/
def percent (p : Insured) : Nat := (readings p).foldl max 0

/-- An ordinary insured person (no special category, no quarantine) with `m` months of record. -/
def ordinary (m : Nat) : Insured := ⟨m, false, false, false⟩

/-- One value per band: 2, 4, 7 and 10 years of record. -/
theorem bands :
    percent (ordinary 24) = 50 ∧ percent (ordinary 48) = 60 ∧
    percent (ordinary 84) = 70 ∧ percent (ordinary 120) = 100 := by decide

/-- Exactly 3 years of record: "до трьох років" gives 50 %, "від трьох" gives 60 %. -/
theorem three_years_two_answers : readings (ordinary 36) = [50, 60] := by decide
/-- Exactly 5 years: 60 % or 70 %. -/
theorem five_years_two_answers : readings (ordinary 60) = [60, 70] := by decide
/-- Exactly 8 years has one answer, 70 %: "понад вісім років" only starts after it. -/
theorem eight_years_one_answer : readings (ordinary 96) = [70] ∧ readings (ordinary 97) = [100] := by decide
/-- Every other record up to 50 years has exactly one answer, so the ladder has no gap. -/
theorem other_records_one_answer :
    (List.range 601).all (fun m => m == 36 || m == 60 || (readings (ordinary m)).length == 1) = true := by
  decide +kernel

/-- More record never lowers sick pay (checked up to 50 years). -/
theorem monotone :
    (List.range 600).all (fun m => percent (ordinary m) ≤ percent (ordinary (m + 1))) = true := by decide +kernel

/-- Sick pay is between 50 % and 100 % for every combination of flags (record checked up to 50 years). -/
theorem between_50_and_100 :
    (List.range 601).all (fun m => [false, true].all fun s => [false, true].all fun q => [false, true].all fun med =>
      let x := percent ⟨m, s, q, med⟩; 50 ≤ x && x ≤ 100) = true := by decide +kernel

/-- #n1349: a special category gets 100 % on day one. -/
theorem special_category_full (m : Nat) : 100 ∈ readings ⟨m, true, false, false⟩ := by
  simp [readings]

/-- #n1351: in quarantine isolation, ten years of record still gives 50 %, a medical worker 100 %. -/
theorem quarantine_overrides_record :
    readings ⟨120, false, true, false⟩ = [50] ∧ readings ⟨0, false, true, true⟩ = [100] := by decide

/-- A war veteran (#n1349) in quarantine isolation (#n1351): the text gives 50 % and 100 %. -/
theorem veteran_in_quarantine_two_answers : readings ⟨120, true, true, false⟩ = [50, 100] := by decide

end UaLaw.Rules.SickPay
