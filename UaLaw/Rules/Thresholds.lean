/-!
# Where the Code of Administrative Offences ends and the Criminal Code begins

Hand-encoded from the official texts in the Rada archive (build/ogd): КУпАП (8073-10, edition 15.11.2026), КК
(2341-14, edition 28.11.2026), Митний кодекс (4495-17, edition 23.10.2026), Податковий кодекс (2755-17, edition
28.11.2026), the 2026 budget law (4695-IX, register 4695-20, edition 24.06.2026). Every quote below is checked word
for word by tools/rules-thresholds.ts against the paragraph whose anchor is given, and each quote is tied to the Lean
line that encodes it. Notes in plain words: docs/thresholds-notes.md.

Question: where the same act is an administrative offence below a value and a crime above it, do the two codes meet
exactly? For each pair, `admin v` and `crime v` say whether the text of each code reaches a case of value `v`
(kopecks). A value is in a *gap* when both are false and in an *overlap* when both are true. `resolve` adds the
priority rule of КУпАП ст. 9 and Митний кодекс ст. 458 ч. 2 (administrative liability only where there is no
criminal liability), which removes every overlap but can leave an administrative article with nothing to do.

## The base unit

* ПК розділ XX підрозділ 1 п. 5 (#n8032): НМДГ is "17 гривень, крім норм адміністративного та кримінального
  законодавства в частині кваліфікації адміністративних або кримінальних правопорушень", where it is "на рівні
  податкової соціальної пільги, визначеної підпунктом 169.1.1".
* ПК 169.1.1 (#n3917): the benefit is "50 відсоткам розміру прожиткового мінімуму для працездатної особи (у
  розрахунку на місяць), встановленому законом на 1 січня звітного податкового року".
* 4695-IX ст. 7 (#n26, #n29): from 1 January 2026, "працездатних осіб - 3328 гривень". So НМДГ for qualification in
  2026 is 1664 UAH. Three pairs count in "прожиткових мінімумів для працездатних осіб" directly: 3328 UAH.

## Assumptions (not in the text)

* "від A" includes A. "не перевищує A" includes A; "перевищує A", "понад A", "більше A" exclude it; "у N і більше
  разів перевищує" includes N times. "до B" in "від A до B" is read both ways (`UpTo`).
* A value is a whole number of kopecks.
* Only the value line is modelled. Other elements (intent, purpose, subject) appear as flags where they decide the
  verdict, and otherwise are taken as met on both sides.
-/
namespace UaLaw.Rules.Thresholds

-- Every amount is a Nat of kopecks (omega does not see through an abbreviation).

/-! ## Base unit -/

/-- 4695-IX ст. 7 (#n29): прожитковий мінімум for able-bodied persons from 1 January 2026, in UAH. -/
def livingMin2026 : Nat := 3328

/-- What an НМДГ reference is used for (ПК розділ XX підрозділ 1 п. 5, #n8032). -/
inductive Use | qualify | other
  deriving DecidableEq, Repr

/-- ПК 169.1.1 (#n3917): the tax social benefit, 50 % of the monthly subsistence minimum, in kopecks. -/
def taxBenefit (livingMin : Nat) : Nat := livingMin * 100 * 50 / 100

/-- ПК розділ XX підрозділ 1 п. 5 (#n8032): НМДГ in kopecks. -/
def nmdg : Use → Nat → Nat
  | .qualify, lm => taxBenefit lm
  | .other, _ => 1700

/-- НМДГ for qualifying offences in 2026, in kopecks. -/
def N : Nat := nmdg .qualify livingMin2026

/-- One прожитковий мінімум for able-bodied persons in 2026, in kopecks. -/
def PM : Nat := livingMin2026 * 100

/-- `k` hundredths of an НМДГ, in kopecks (`nm 50` is 0,5 НМДГ). -/
def nm (k : Nat) : Nat := N * k / 100

theorem N_2026 : N = 166400 := rfl
theorem PM_2026 : PM = 332800 := rfl
theorem nm_eq (k : Nat) : nm k = 1664 * k := by
  show 166400 * k / 100 = 1664 * k; omega
/-- The 17 UAH figure is for fines, not for thresholds. -/
theorem fine_unit : nmdg .other livingMin2026 = 1700 := rfl

/-! ## Verdicts -/

/-- КУпАП ст. 9 (#n61), Митний кодекс ст. 458 ч. 2 (#n3709): the administrative code yields to the criminal one. -/
inductive Liability | none | admin | crime
  deriving DecidableEq, Repr

def resolve (admin crime : Bool) : Liability :=
  if crime then .crime else if admin then .admin else .none

/-- How "до B" in "від A до B" is read. -/
inductive UpTo | incl | excl
  deriving DecidableEq, Repr

/-- "до B": `v ≤ B` or `v < B`. -/
def upTo : UpTo → Nat → Nat → Bool
  | .incl, v, b => v ≤ b
  | .excl, v, b => v < b

/-! ## 1. Theft, fraud, embezzlement: КУпАП 51 and КК 185, 190, 191 -/

/-- КУпАП 51 ч. 1 (#n293): "не перевищує 0,5 неоподатковуваного мінімуму". -/
def theft1 (v : Nat) : Bool := v ≤ nm 50
/-- КУпАП 51 ч. 2 (#n295): "становить від 0,5 до двох неоподатковуваних мінімумів". -/
def theft2 (r : UpTo) (v : Nat) : Bool := nm 50 ≤ v && upTo r v (nm 200)
def theftAdmin (r : UpTo) (v : Nat) : Bool := theft1 v || theft2 r v

/-- Two readings of the criminal side. КК 185 ч. 1 (#n1210) "Таємне викрадення чужого майна (крадіжка)", 190 ч. 1
(#n3974) and 191 ч. 1 (#n1274) name no value. `literal`: the KK reaches every theft. `carveOut`: "дрібне" theft in
КУпАП 51 is taken out of the KK (the reading practice needs for КУпАП 51 to apply at all). -/
inductive TheftReading | literal | carveOut
  deriving DecidableEq, Repr

def theftCrime : TheftReading → UpTo → Nat → Bool
  | .literal, _, v => 0 < v
  | .carveOut, r, v => 0 < v && !theftAdmin r v

theorem theft_amounts : nm 50 = 83200 ∧ nm 200 = 332800 := ⟨rfl, rfl⟩

/-- Inside КУпАП 51: 0,5 НМДГ (832 UAH) is in ч. 1 and in ч. 2, which carry different fines. -/
theorem theft_parts_overlap (r : UpTo) : theft1 (nm 50) = true ∧ theft2 r (nm 50) = true := by
  cases r <;> decide

/-- Literal reading: every theft up to 2 НМДГ (3328 UAH) is in both codes. -/
theorem theft_literal_overlap (r : UpTo) (v : Nat) (h0 : 0 < v) (h : v < nm 200) :
    theftAdmin r v = true ∧ theftCrime .literal r v = true := by
  rw [nm_eq] at h
  cases r <;> simp [theftAdmin, theft1, theft2, upTo, theftCrime, nm_eq] <;> omega

/-- Literal reading with КУпАП ст. 9: КУпАП 51 never applies. -/
theorem theft_literal_admin_dead (r : UpTo) (v : Nat) (h0 : 0 < v) :
    resolve (theftAdmin r v) (theftCrime .literal r v) ≠ .admin := by
  simp [resolve, theftCrime, h0]

/-- Carve-out reading: every theft of positive value is in exactly one code. -/
theorem theft_carveOut_exact (r : UpTo) (v : Nat) (h0 : 0 < v) :
    theftAdmin r v ≠ theftCrime .carveOut r v := by
  cases hv : theftAdmin r v <;> simp [theftCrime, hv, h0]

/-- The boundary, 2 НМДГ = 3328 UAH: which code, by reading. -/
theorem theft_boundary :
    (theftAdmin .incl (nm 200), theftCrime .literal .incl (nm 200)) = (true, true) ∧
    (theftAdmin .excl (nm 200), theftCrime .literal .excl (nm 200)) = (false, true) ∧
    (theftAdmin .incl (nm 200), theftCrime .carveOut .incl (nm 200)) = (true, false) ∧
    (theftAdmin .excl (nm 200), theftCrime .carveOut .excl (nm 200)) = (false, true) := by
  decide

/-! ## 2. False asset declarations: КУпАП 172^6 ч. 4 and КК 366^2 -/

/-- КУпАП 172^6 (#n2925): "відрізняються від достовірних на суму від 150 до 750 прожиткових мінімумів". -/
def declAdmin (r : UpTo) (v : Nat) : Bool := 150 * PM ≤ v && upTo r v (750 * PM)
/-- КК 366^2 ч. 1 (#n3762): "на суму від 750 до 2500 прожиткових мінімумів". -/
def declCrime1 (r : UpTo) (v : Nat) : Bool := 750 * PM ≤ v && upTo r v (2500 * PM)
/-- КК 366^2 ч. 2 (#n3764): "на суму понад 2500 прожиткових мінімумів". -/
def declCrime2 (v : Nat) : Bool := 2500 * PM < v
def declCrime (r : UpTo) (v : Nat) : Bool := declCrime1 r v || declCrime2 v

theorem decl_amounts : 150 * PM = 49920000 ∧ 750 * PM = 249600000 ∧ 2500 * PM = 832000000 := ⟨rfl, rfl, rfl⟩

/-- "до" inclusive: 750 ПМ (2,496,000 UAH) is in both codes. -/
theorem decl_incl_overlap : declAdmin .incl (750 * PM) = true ∧ declCrime .incl (750 * PM) = true := by decide

/-- "до" exclusive: 2500 ПМ (8,320,000 UAH) is in neither part of КК 366^2, and not in КУпАП 172^6. -/
theorem decl_excl_gap : declAdmin .excl (2500 * PM) = false ∧ declCrime .excl (2500 * PM) = false := by decide

/-- So no uniform reading of "від A до B" makes both boundaries meet. -/
theorem decl_no_uniform_reading (r : UpTo) :
    (declAdmin r (750 * PM) && declCrime r (750 * PM)) ||
    (!declAdmin r (2500 * PM) && !declCrime r (2500 * PM)) := by
  cases r <;> decide

/-- Mixed reading (КУпАП "до" exclusive, КК "до" inclusive): exactly one code from 150 ПМ up. -/
theorem decl_mixed_exact (v : Nat) (h : 150 * PM ≤ v) : declAdmin .excl v ≠ declCrime .incl v := by
  have h1 : 49920000 ≤ v := h
  simp only [declAdmin, declCrime, declCrime1, declCrime2, upTo, PM, livingMin2026, Nat.reduceMul]
  by_cases a : v < 249600000
  · have b : ¬ 249600000 ≤ v := by omega
    have c : ¬ 832000000 < v := by omega
    simp [h1, a, b, c]
  · by_cases b : v ≤ 832000000
    · have b' : 249600000 ≤ v := by omega
      have c : ¬ 832000000 < v := by omega
      simp [a, b, b', c]
    · have b' : 249600000 ≤ v := by omega
      have c : 832000000 < v := by omega
      simp [a, b, b', c]

/-- Below 150 ПМ (499,200 UAH) neither code applies: a floor by design. -/
theorem decl_floor (r : UpTo) (v : Nat) (h : v < 150 * PM) : declAdmin r v = false ∧ declCrime r v = false := by
  simp only [PM, livingMin2026] at h
  have a : ¬ 49920000 ≤ v := by omega
  have b : ¬ 249600000 ≤ v := by omega
  have c : ¬ 832000000 < v := by omega
  cases r <;> simp [declAdmin, declCrime, declCrime1, declCrime2, upTo, PM, livingMin2026, a, b, c]

/-! ## 3. Betting on a match one takes part in: КУпАП 172^9.1 and КК 369^3 ч. 3 -/

/-- КУпАП 172^9.1 (#n2904): unlawful benefit "в розмірі, що не перевищує двадцяти прожиткових мінімумів". -/
def betAdmin (v : Nat) : Bool := v ≤ 20 * PM
/-- КК 369^3 ч. 3 (#n3327): "у розмірі, що перевищує двадцять прожиткових мінімумів". -/
def betCrime (v : Nat) : Bool := 20 * PM < v

theorem bet_amount : 20 * PM = 6656000 := rfl

theorem bet_exact (v : Nat) : betAdmin v ≠ betCrime v := by
  by_cases h : v ≤ 20 * PM <;> simp [betAdmin, betCrime, h] <;> omega

/-! ## 4. Vote buying: КУпАП 212^10 ч. 2 and КК 160 ч. 3 -/

/-- КК 160 note (#n1070) treats food, alcohol and tobacco apart from other gifts. -/
inductive Gift | foodDrinkTobacco | other
  deriving DecidableEq, Repr

/-- КУпАП 212^10 ч. 2 (#n3398): money or goods "за умови, що їх вартість не перевищує 0,06". Food is goods. -/
def giftAdmin (_ : Gift) (v : Nat) : Bool := v ≤ nm 6
/-- КК 160 ч. 3 (#n1066) with the note (#n1070): food, drink, tobacco "незалежно від їх вартості"; other gifts
"вартість яких перевищує 0,06 неоподатковуваного мінімуму". -/
def giftCrime : Gift → Nat → Bool
  | .foodDrinkTobacco, _ => true
  | .other, v => nm 6 < v

theorem gift_amount : nm 6 = 9984 := rfl

theorem gift_other_exact (v : Nat) : giftAdmin .other v ≠ giftCrime .other v := by
  by_cases h : v ≤ nm 6 <;> simp [giftAdmin, giftCrime, h] <;> omega

/-- Food, drink or tobacco worth up to 99.84 UAH, handed out with campaigning, is in both codes. -/
theorem gift_food_overlap (v : Nat) (h : v ≤ nm 6) :
    giftAdmin .foodDrinkTobacco v = true ∧ giftCrime .foodDrinkTobacco v = true := by
  simp [giftAdmin, giftCrime, h]

/-- With КУпАП ст. 9, КУпАП 212^10 ч. 2 never applies to food, drink or tobacco. -/
theorem gift_food_admin_dead (v : Nat) : resolve (giftAdmin .foodDrinkTobacco v) (giftCrime .foodDrinkTobacco v) = .crime := rfl

/-! ## 5. Social contributions: КУпАП 165^1 ч. 3, 4 and КК 212^1 -/

/-- КУпАП 165^1 ч. 3 (#n1509): "у сумі, що не перевищує трьохсот". -/
def esv3 (v : Nat) : Bool := v ≤ nm 30000
/-- КУпАП 165^1 ч. 4 (#n1511): "у сумі більше трьохсот". -/
def esv4 (v : Nat) : Bool := nm 30000 < v
def esvAdmin (v : Nat) : Bool := esv3 v || esv4 v
/-- КК 212^1 ч. 1 (#n1458) "Умисне ухилення" with the note (#n1465) "в тисячу і більше разів". -/
def esvCrime (intent : Bool) (v : Nat) : Bool := intent && nm 100000 ≤ v

theorem esv_amounts : nm 30000 = 49920000 ∧ nm 100000 = 166400000 := ⟨rfl, rfl⟩

/-- Inside КУпАП 165^1: ч. 3 and ч. 4 meet exactly at 300 НМДГ (499,200 UAH). -/
theorem esv_parts_exact (v : Nat) : esv3 v ≠ esv4 v := by
  by_cases h : v ≤ nm 30000 <;> simp [esv3, esv4, h] <;> omega

theorem esv_no_gap (v : Nat) : esvAdmin v = true := by
  by_cases h : v ≤ nm 30000 <;> simp [esvAdmin, esv3, esv4, h] <;> omega

/-- Intentional evasion of 1000 НМДГ (1,664,000 UAH) or more is in both codes; КУпАП ст. 9 sends it to the KK. -/
theorem esv_overlap (v : Nat) (h : nm 100000 ≤ v) :
    esvAdmin v = true ∧ esvCrime true v = true ∧ resolve (esvAdmin v) (esvCrime true v) = .crime := by
  simp [esv_no_gap, esvCrime, resolve, h]

/-! ## 6. Use of state property: КУпАП 184^1 and КК 364 -/

/-- КУпАП 184^1 (#n1826): harm "на суму, що не перевищує п'яти неоподатковуваних мінімумів". -/
def stateUseAdmin (v : Nat) : Bool := v ≤ nm 500
/-- КК 364 ч. 1 (#n2536) with note 3 (#n2544) "в сто і більше разів". `purpose`: "з метою одержання будь-якої
неправомірної вигоди". КК 367 (#n2578) uses the same 100 НМДГ for negligence. -/
def stateUseCrime (purpose : Bool) (v : Nat) : Bool := purpose && nm 10000 ≤ v

theorem stateUse_amounts : nm 500 = 832000 ∧ nm 10000 = 16640000 := ⟨rfl, rfl⟩

/-- Harm above 5 and below 100 НМДГ (from 8,320.01 to 166,399.99 UAH) is in neither code, whatever the purpose. -/
theorem stateUse_gap (purpose : Bool) (v : Nat) (lo : nm 500 < v) (hi : v < nm 10000) :
    stateUseAdmin v = false ∧ stateUseCrime purpose v = false := by
  rw [nm_eq] at lo hi
  cases purpose <;> simp [stateUseAdmin, stateUseCrime, nm_eq] <;> omega

/-! ## 7. Breach of a subsoil permit's special conditions: КУпАП 57 ч. 4 -/

/-- КУпАП 57 ч. 4 (#n352): "якщо це не пов'язано з отриманням доходу у великих розмірах"; large is "у триста і
більше разів" (#n354). -/
def subsoilAdmin (income : Nat) : Bool := income < nm 30000
/-- No KK article names the special conditions of a subsoil permit; КК 240 (#n1617, #n1619) needs danger to life,
health or the environment, or illegal extraction. -/
def subsoilCrime (_ : Nat) : Bool := false

/-- Income of 300 НМДГ (499,200 UAH) or more takes the breach out of КУпАП 57 and into no other article. -/
theorem subsoil_gap (v : Nat) (h : nm 30000 ≤ v) : subsoilAdmin v = false ∧ subsoilCrime v = false := by
  simp [subsoilAdmin, subsoilCrime]; omega

/-! ## 8. Unpaid maintenance: КУпАП 183^1 and КК 164 -/

/-- КУпАП 183^1 ч. 2 (#n3101) is for a child with a disability or a listed illness; ч. 1 (#n3067) for the rest. -/
inductive Payee | ordinary | listedChild
  deriving DecidableEq, Repr

/-- Arrears `a` in hundredths of one month's payment. ч. 1: "перевищує суму відповідних платежів за шість місяців";
ч. 2: "за три місяці". -/
def alimonyAdmin : Payee → Nat → Bool
  | .ordinary, a => 600 < a
  | .listedChild, a => 300 < a
/-- КК 164 note (#n1096): "злісне ухилення" that led to arrears that "сукупно складають суму виплат за три місяці". -/
def alimonyCrime (malicious : Bool) (a : Nat) : Bool := malicious && 300 ≤ a

/-- The administrative line (six months) sits above the criminal one (three months): from three to six months'
arrears, plain non-payment is in neither code and malicious evasion is in the KK only. -/
theorem alimony_inverted (a : Nat) (lo : 300 ≤ a) (hi : a ≤ 600) :
    (alimonyAdmin .ordinary a, alimonyCrime false a) = (false, false) ∧
    (alimonyAdmin .ordinary a, alimonyCrime true a) = (false, true) := by
  have : ¬ 600 < a := by omega
  simp [alimonyAdmin, alimonyCrime, this, lo]

/-! ## 9. Administrative offences with no value element, crimes from a value up -/

/-- An administrative article that names no value (so it reaches every value), against a crime "у N і більше разів
перевищує" НМДГ, with `from` in kopecks. -/
structure Open where
  admin : String
  crime : String
  anchor : String
  «from» : Nat
  deriving Repr

def Open.adminAt (_ : Open) (_ : Nat) : Bool := true
def Open.crimeAt (p : Open) (v : Nat) : Bool := p.from ≤ v

def openPairs : List Open := [
  ⟨"МК 483", "КК 201^3", "#n4065", nm 500000⟩,   -- "в п’ять тисяч і більше разів"
  ⟨"МК 483", "КК 201^4", "#n4073", nm 75000⟩,    -- "у сімсот п’ятдесят і більше разів"
  ⟨"КУпАП 65", "КК 246", "#n3513", nm 2000⟩,     -- "у двадцять і більше разів"
  ⟨"КУпАП 85 ч. 1, 2", "КК 248", "#n1666", nm 25000⟩, -- "у двісті п'ятдесят і більше разів"
  ⟨"КУпАП 163^1-163^4", "КК 212", "#n1455", nm 300000⟩, -- "в три тисячі і більше разів"
  ⟨"КУпАП 53^1", "КК 197^1", "#n1330", nm 10000⟩,  -- "у сто і більше разів"
  ⟨"КУпАП 51^2", "КК 176", "#n1161", nm 2000⟩,     -- "у двадцять і більше разів"
  ⟨"КУпАП 164^12 ч. 5", "КК 210", "#n1438", nm 100000⟩, -- "в тисячу і більше разів"
  ⟨"КУпАП 47", "КК 240", "#n3847", nm 3000⟩ ]      -- "у тридцять і більше разів"

theorem open_amounts : openPairs.map (·.from) =
    [832000000, 124800000, 3328000, 41600000, 499200000, 16640000, 3328000, 166400000, 4992000] := by decide

/-- No gap; an overlap from the threshold up; with the priority rule, exactly one code on each side of it. -/
theorem open_meet (p : Open) (v : Nat) :
    p.adminAt v = true ∧ (p.crimeAt v = decide (p.from ≤ v)) ∧
    resolve (p.adminAt v) (p.crimeAt v) = (if p.from ≤ v then .crime else .admin) := by
  by_cases h : p.from ≤ v <;> simp [Open.adminAt, Open.crimeAt, resolve, h]

end UaLaw.Rules.Thresholds
