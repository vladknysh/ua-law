/-!
# Bracket ladders with a shared boundary

Some rules sort a number into brackets: "до 1500 кілометрів", "від 1500 до 3500 кілометрів",
"понад 3500 кілометрів". Read literally, "до N" includes N and "від N" includes N, so the boundary
value falls into two brackets with different outcomes. The text never says which reading is meant.

Each ladder below is copied by hand from the official text (paragraph anchors in the comments, found by
tools/brackets.ts). The theorems prove, under the literal inclusive reading, that the boundary value
gets two different outcomes. They say nothing about how courts read "до"; that is the point:
the ambiguity is in the text, and here it is a checked fact rather than a reading.
-/
namespace UaLaw.Rules

/-- A bracket `[lo, hi]` (both inclusive; `hi = none` means no upper bound) and its outcome. -/
structure Bracket where
  lo : Nat
  hi : Option Nat
  outcome : Nat
  deriving DecidableEq, Repr

def Bracket.covers (b : Bracket) (x : Nat) : Bool :=
  b.lo ≤ x && (match b.hi with | none => true | some h => x ≤ h)

/-- Outcomes of every bracket that covers `x`. -/
def outcomes (ladder : List Bracket) (x : Nat) : List Nat :=
  (ladder.filter (·.covers x)).map (·.outcome)

/-- `x` gets at least two different outcomes. -/
def ambiguousAt (ladder : List Bracket) (x : Nat) : Bool :=
  match outcomes ladder x with
  | a :: rest => rest.any (· != a)
  | [] => false

/-- Повітряний кодекс, ст. 104 (3393-17 #n998–#n1000): compensation in euro by flight distance in km.
"250 євро - для рейсів дальністю до 1500 кілометрів; 400 євро - … від 1500 до 3500 кілометрів;
600 євро - … понад 3500 кілометрів." ("понад 3500" starts at 3501.) -/
def airCompensation : List Bracket :=
  [⟨0, some 1500, 250⟩, ⟨1500, some 3500, 400⟩, ⟨3501, none, 600⟩]

/-- A 1,500 km flight is owed both 250 € and 400 €. -/
theorem air_1500_two_amounts : outcomes airCompensation 1500 = [250, 400] := by decide
theorem air_ambiguous : ambiguousAt airCompensation 1500 = true := by decide
/-- Every other distance up to 5,000 km gets exactly one amount. -/
theorem air_only_1500 : (List.range 5001).all (fun x => (outcomes airCompensation x).length == 1 || x == 1500) = true := by
  decide +kernel

/-- Виборчий кодекс, ст. 28 (396-20 #n194–#n196): polling station size by number of voters
(1 = малі, 2 = середні, 3 = великі). "малі - … до 500 осіб; середні - … від 500 до 1500 осіб;
великі - … понад 1500 осіб." -/
def pollingStationSize : List Bracket :=
  [⟨0, some 500, 1⟩, ⟨500, some 1500, 2⟩, ⟨1501, none, 3⟩]

theorem station_500_two_sizes : outcomes pollingStationSize 500 = [1, 2] := by decide

/-- Водний кодекс, ст. 79 (213/95-вр #n672–#n674): river size by catchment area, in thousand km²
(1 = малі, 2 = середні, 3 = великі). "до 2 тис.", "від 2 до 50 тис.", "понад 50 тис." -/
def riverSize : List Bracket :=
  [⟨0, some 2, 1⟩, ⟨2, some 50, 2⟩, ⟨51, none, 3⟩]

theorem river_2k_two_sizes : outcomes riverSize 2 = [1, 2] := by decide

/-- Закон "Про загальнообов'язкове державне соціальне страхування на випадок безробіття" (1533-14),
ст. 22 ч. 2 (#n553–#n559): how long unemployment benefit is paid, in calendar days, by insurance record in
years. "до 3 років - 180", "від 3 до 6 років - 210", … "від 24 до 30 років - 330", "понад 30 років - 360". -/
def benefitDays : List Bracket :=
  [⟨0, some 3, 180⟩, ⟨3, some 6, 210⟩, ⟨6, some 12, 240⟩, ⟨12, some 18, 270⟩, ⟨18, some 24, 300⟩,
   ⟨24, some 30, 330⟩, ⟨31, none, 360⟩]

/-- Ст. 23 ч. 1 (#n285–#n291): benefit as a percentage of average pay, same ladder:
"до 3 років - 50 відсотків", "від 3 до 6 років - 55", … "понад 30 років - 80". -/
def benefitPercent : List Bracket :=
  [⟨0, some 3, 50⟩, ⟨3, some 6, 55⟩, ⟨6, some 12, 60⟩, ⟨12, some 18, 65⟩, ⟨18, some 24, 70⟩,
   ⟨24, some 30, 75⟩, ⟨31, none, 80⟩]

/-- Exactly 3, 6, 12, 18 or 24 years of record: two durations and two percentages each. -/
theorem benefit_boundaries :
    [3, 6, 12, 18, 24].all (fun y => ambiguousAt benefitDays y && ambiguousAt benefitPercent y) = true := by decide
/-- Every other whole number of years up to 40 has one answer (30 included: "понад 30" starts after it). -/
theorem benefit_other_years :
    (List.range 41).all (fun y => [3, 6, 12, 18, 24].contains y || (outcomes benefitDays y).length == 1) = true := by decide
theorem benefit_3_years : outcomes benefitDays 3 = [180, 210] ∧ outcomes benefitPercent 3 = [50, 55] := by decide

/-- Закон "Про правовий режим земель охоронних зон об'єктів магістральних трубопроводів" (3041-17) ст. 11 (#n128–#n130): protection zone in metres around
oil pumping stations and terminals by tank farm capacity in m³. "III категорія … до 20000 … - 100 метрів;
II … від 20000 до 100000 метрів кубічних включно - 150 метрів; I … понад 100000 - 200 метрів."
The text says "включно" for 100,000 but not for 20,000. -/
def oilDepotZone : List Bracket :=
  [⟨0, some 20000, 100⟩, ⟨20000, some 100000, 150⟩, ⟨100001, none, 200⟩]

/-- A 20,000 m³ tank farm gets a 100 m and a 150 m zone; 100,000 m³ gets one answer, as "включно" intends. -/
theorem oil_20000_two_zones : outcomes oilDepotZone 20000 = [100, 150] := by decide
theorem oil_100000_one_zone : outcomes oilDepotZone 100000 = [150] := by decide

/-- Закон "Про альтернативні джерела енергії" (555-15) ст. 9^7 (#n578–#n580): months before a power plant may
re-register for guarantees of origin, by the share of its output not from renewables, in tenths of a percent.
"до 5 відсотків … через 6 місяців; від 5 до 10 відсотків … через 12 місяців; більше 10 відсотків … через 36". -/
def reRegisterMonths : List Bracket :=
  [⟨0, some 50, 6⟩, ⟨50, some 100, 12⟩, ⟨101, none, 36⟩]

/-- Exactly 5% non-renewable output: 6 months or 12. -/
theorem renewable_5pct_two_waits : outcomes reRegisterMonths 50 = [6, 12] := by decide

end UaLaw.Rules
