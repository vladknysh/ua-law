/-!
# Old-age pension: age and insurance record (Закон "Про загальнообов'язкове державне пенсійне страхування", 1058-15)

Hand-encoded from the official text (archive edition 22.10.2026); every number below carries a quote that
tools/rules-pension.ts finds word for word in the paragraph whose anchor is given.

## What art. 26 says

* ч. 1 (#n465) 60 years of age and "не менше 15 років по 31 грудня 2017 року"; then a ladder by calendar year
  (#n2157 to #n2166), "з 1 січня 2018 року по 31 грудня 2018 року - не менше 25 років" up to 34 years in 2027, and
  "починаючи з 1 січня 2028 року - не менше 35 років" (#n2167).
* ч. 1 (#n2168 to #n2179) women born in 1961 or earlier reach that right earlier: from 55 years (born "по 30 вересня
  1956 року включно") in half-year steps to 60 years (born "з 1 квітня 1961 року по 31 грудня 1961 року").
* ч. 2 (#n2180 to #n2191) without the record of ч. 1: at 63 with a band, "по 31 грудня 2018 року - від 15 до 25
  років" up to "від 25 до 35 років" from 2028.
* ч. 3 (#n2192 to #n2202) without the record of ч. 1 and ч. 2: at 65, "від 15 до 16 років" in 2019 up to "від 15 до
  25 років" from 2028. There is no 2018 row.
* ч. 4 (#n2203, #n2204) the record that is required is fixed "на дату досягнення особою відповідного віку"; the
  pension can be granted later, once that record is reached.
* ч. 5 (#n2205) from 1 January 2028, "40 і більше календарних років страхового стажу" gives a pension at any age.
* ст. 24 ч. 3 (#n438) "Страховий стаж обчислюється в місяцях".

## Assumptions (not in the text)

* The ladder row is the one in force on the date the person reaches the age in question (#n2204); the record is
  the record on the date of claim (#n2203 lets it be earned after reaching the age). `freeze_matters` shows that
  reading the row at the date of claim instead gives a different answer.
* A woman's reduced age of #n2168 uses the ч. 1 ladder row in force on the date she reaches it ("за наявності
  відповідного страхового стажу").
* Ages are reached by adding months to the birth date; a day the target month lacks becomes its last day, as ЦК
  ст. 254 ч. 3 (435-15 #n1406) does for terms in months. ч. 1 (#n1402) for terms in years has no such rule, so
  29 February plus 60 years is taken to be 28 February.
* Record is a number of months; the extra years of ст. 24 (#n447) are assumed already counted in it, and ч. 5's
  "календарних років" is read as the same number.
* "від A до B років" is modelled both ways: `incl = true` counts B in the band, `incl = false` does not. The
  theorems that matter hold under both (`to_reading_irrelevant`).
* The 63 and 65 routes are not made conditional on "у разі відсутності ... стажу, передбаченого частиною першою":
  a person in their band who also has the ч. 1 record is entitled at 60 anyway, so entitlement is unaffected.
-/
namespace UaLaw.Rules.Pension

-- `omega` over date keys needs more than the default depth (it still finishes in well under a second).
set_option maxRecDepth 100000

/-! ## Dates -/

/-- A calendar date. -/
structure Date where
  y : Nat
  m : Nat
  d : Nat
  deriving DecidableEq, Repr

def leap (y : Nat) : Bool := y % 4 == 0 && (y % 100 != 0 || y % 400 == 0)

def monthDays (y m : Nat) : Nat :=
  if m == 2 then (if leap y then 29 else 28) else if m == 4 || m == 6 || m == 9 || m == 11 then 30 else 31

theorem monthDays_bounds (y m : Nat) : 28 ≤ monthDays y m ∧ monthDays y m ≤ 31 := by
  unfold monthDays
  split
  · split <;> decide
  · split <;> decide

namespace Date

/-- Order key: `a` is on or before `b` iff `a.key ≤ b.key`, for valid dates (month ≤ 12, day ≤ 31:
`m * 32 + d ≤ 415 < 416`). -/
@[reducible] def key (t : Date) : Nat := t.y * 416 + t.m * 32 + t.d

def valid (t : Date) : Bool := 1 ≤ t.m && t.m ≤ 12 && 1 ≤ t.d && t.d ≤ monthDays t.y t.m

theorem valid_bounds (t : Date) (h : t.valid = true) : 1 ≤ t.m ∧ t.m ≤ 12 ∧ 1 ≤ t.d ∧ t.d ≤ 31 := by
  have := monthDays_bounds t.y t.m
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- `a` is on or before `b`. -/
def le (a b : Date) : Bool := a.key ≤ b.key

/-- `k` months after `t`. A day the target month lacks becomes its last day (ЦК ст. 254 ч. 3, 435-15 #n1406:
"строк спливає в останній день цього місяця"). -/
def addMonths (t : Date) (k : Nat) : Date :=
  let y := t.y + (t.m - 1 + k) / 12
  let m := (t.m - 1 + k) % 12 + 1
  ⟨y, m, min t.d (monthDays y m)⟩

/-- `n` years after `t`, as `12 n` months (so 29 February becomes 28 February in a common year). -/
def addYears (t : Date) (n : Nat) : Date := t.addMonths (12 * n)

end Date

abbrev jan1 (y : Nat) : Date := ⟨y, 1, 1⟩
abbrev dec31 (y : Nat) : Date := ⟨y, 12, 31⟩

/-- "з <start> по <stop>", both ends inclusive. `none` is an open end: a row with only "по" has no start, a row
"починаючи з" has no stop. -/
structure Span where
  start : Option Date := none
  stop : Option Date := none
  deriving Repr

namespace Span

def covers (s : Span) (t : Date) : Bool := s.start.all (·.le t) && s.stop.all (t.le ·)

/-- Starts on 1 January and stops on 31 December: the row is a run of whole calendar years. -/
def aligned (s : Span) : Bool :=
  s.start.all (fun a => a.m == 1 && a.d == 1) && s.stop.all (fun b => b.m == 12 && b.d == 31)

def coversYear (s : Span) (y : Nat) : Bool := s.start.all (·.y ≤ y) && s.stop.all (y ≤ ·.y)

/-- Every start and stop falls in the years 2017 to 2028. -/
def within (s : Span) : Bool :=
  s.start.all (fun a => 2017 ≤ a.y && a.y ≤ 2028) && s.stop.all (fun b => 2017 ≤ b.y && b.y ≤ 2028)

/-- Every start and stop has month ≤ 12, day ≤ 31 and a year from `L` to `H`. -/
def within' (s : Span) (L H : Nat) : Bool :=
  s.start.all (fun a => a.m ≤ 12 && a.d ≤ 31 && L ≤ a.y && a.y ≤ H) &&
    s.stop.all (fun b => b.m ≤ 12 && b.d ≤ 31 && L ≤ b.y && b.y ≤ H)

/-- For a row of whole years, covering a date is covering its year. -/
theorem covers_eq_coversYear (s : Span) (ha : s.aligned = true) (t : Date) (hv : t.valid = true) :
    s.covers t = s.coversYear t.y := by
  obtain ⟨st, sp⟩ := s
  have := Date.valid_bounds t hv
  apply Bool.eq_iff_iff.mpr
  cases st <;> cases sp <;>
    simp only [aligned, covers, coversYear, Option.all, Date.le, Date.key, Bool.and_eq_true, beq_iff_eq,
      decide_eq_true_eq, Bool.true_and, Bool.and_true] at ha ⊢ <;>
    first | (constructor <;> intro <;> omega) | exact Iff.rfl

/-- Two dates in years before every bound are covered alike. -/
theorem covers_below (s : Span) (L H : Nat) (h : s.within' L H = true) (t u : Date) (ht : t.valid = true)
    (hu : u.valid = true) (htL : t.y < L) (huL : u.y < L) : s.covers t = s.covers u := by
  obtain ⟨st, sp⟩ := s
  have := Date.valid_bounds t ht
  have := Date.valid_bounds u hu
  apply Bool.eq_iff_iff.mpr
  cases st <;> cases sp <;>
    simp only [within', covers, Option.all, Date.le, Date.key, Bool.and_eq_true, decide_eq_true_eq,
      Bool.true_and, Bool.and_true] at h ⊢ <;>
    first | (constructor <;> intro <;> omega) | exact Iff.rfl

/-- Two dates in years after every bound are covered alike. -/
theorem covers_above (s : Span) (L H : Nat) (h : s.within' L H = true) (t u : Date) (ht : t.valid = true)
    (hu : u.valid = true) (htH : H < t.y) (huH : H < u.y) : s.covers t = s.covers u := by
  obtain ⟨st, sp⟩ := s
  have := Date.valid_bounds t ht
  have := Date.valid_bounds u hu
  apply Bool.eq_iff_iff.mpr
  cases st <;> cases sp <;>
    simp only [within', covers, Option.all, Date.le, Date.key, Bool.and_eq_true, decide_eq_true_eq,
      Bool.true_and, Bool.and_true] at h ⊢ <;>
    first | (constructor <;> intro <;> omega) | exact Iff.rfl

end Span

/-- A year outside 2017-2028 behaves like 2016 or 2029: past the last bound every row answers the same. -/
def cl (y : Nat) : Nat := max 2016 (min y 2029)

theorem Span.coversYear_cl (s : Span) (h : s.within = true) (y : Nat) : s.coversYear y = s.coversYear (cl y) := by
  obtain ⟨st, sp⟩ := s
  have hc : (y ≤ 2016 ∧ cl y = 2016) ∨ (2029 ≤ y ∧ cl y = 2029) ∨ (2016 ≤ y ∧ y ≤ 2029 ∧ cl y = y) := by
    unfold cl; omega
  generalize cl y = c at hc ⊢
  apply Bool.eq_iff_iff.mpr
  cases st <;> cases sp <;>
    simp only [within, coversYear, Option.all, Bool.and_eq_true, decide_eq_true_eq, Bool.true_and,
      Bool.and_true] at h ⊢ <;>
    first | (constructor <;> intro <;> omega) | exact Iff.rfl

/-- Lifts a check of the years 2016 to 2029 to `cl y`, for every `y`. -/
theorem lift {Q : Nat → Prop} (h : ∀ y, y < 2030 → 2016 ≤ y → Q y) (y : Nat) : Q (cl y) :=
  h _ (by unfold cl; omega) (by unfold cl; omega)

/-! ## The three ladders of art. 26 -/

/-- A ladder row: the dates it is in force and the record it asks, "не менше <lo> років" (`hi = none`) or
"від <lo> до <hi> років". In years. -/
structure Row where
  span : Span
  lo : Nat
  hi : Option Nat := none
  deriving Repr

/-- ч. 1, age 60: #n465, #n2157 to #n2167. -/
def part1 : List Row :=
  [ ⟨⟨none, dec31 2017⟩, 15, none⟩,                  -- #n465 "не менше 15 років по 31 грудня 2017 року"
    ⟨⟨jan1 2018, dec31 2018⟩, 25, none⟩,              -- #n2157
    ⟨⟨jan1 2019, dec31 2019⟩, 26, none⟩,              -- #n2158
    ⟨⟨jan1 2020, dec31 2020⟩, 27, none⟩,              -- #n2159
    ⟨⟨jan1 2021, dec31 2021⟩, 28, none⟩,              -- #n2160
    ⟨⟨jan1 2022, dec31 2022⟩, 29, none⟩,              -- #n2161
    ⟨⟨jan1 2023, dec31 2023⟩, 30, none⟩,              -- #n2162
    ⟨⟨jan1 2024, dec31 2024⟩, 31, none⟩,              -- #n2163
    ⟨⟨jan1 2025, dec31 2025⟩, 32, none⟩,              -- #n2164
    ⟨⟨jan1 2026, dec31 2026⟩, 33, none⟩,              -- #n2165
    ⟨⟨jan1 2027, dec31 2027⟩, 34, none⟩,              -- #n2166
    ⟨⟨jan1 2028, none⟩, 35, none⟩ ]                   -- #n2167 "починаючи з 1 січня 2028 року"

/-- ч. 2, age 63: #n2181 to #n2191. The first row has no start: "по 31 грудня 2018 року - від 15 до 25 років". -/
def part2 : List Row :=
  [ ⟨⟨none, dec31 2018⟩, 15, some 25⟩,               -- #n2181
    ⟨⟨jan1 2019, dec31 2019⟩, 16, some 26⟩,           -- #n2182
    ⟨⟨jan1 2020, dec31 2020⟩, 17, some 27⟩,           -- #n2183
    ⟨⟨jan1 2021, dec31 2021⟩, 18, some 28⟩,           -- #n2184
    ⟨⟨jan1 2022, dec31 2022⟩, 19, some 29⟩,           -- #n2185
    ⟨⟨jan1 2023, dec31 2023⟩, 20, some 30⟩,           -- #n2186
    ⟨⟨jan1 2024, dec31 2024⟩, 21, some 31⟩,           -- #n2187
    ⟨⟨jan1 2025, dec31 2025⟩, 22, some 32⟩,           -- #n2188
    ⟨⟨jan1 2026, dec31 2026⟩, 23, some 33⟩,           -- #n2189
    ⟨⟨jan1 2027, dec31 2027⟩, 24, some 34⟩,           -- #n2190
    ⟨⟨jan1 2028, none⟩, 25, some 35⟩ ]                -- #n2191

/-- ч. 3, age 65: #n2193 to #n2202. Starts in 2019. -/
def part3 : List Row :=
  [ ⟨⟨jan1 2019, dec31 2019⟩, 15, some 16⟩,           -- #n2193
    ⟨⟨jan1 2020, dec31 2020⟩, 15, some 17⟩,           -- #n2194
    ⟨⟨jan1 2021, dec31 2021⟩, 15, some 18⟩,           -- #n2195
    ⟨⟨jan1 2022, dec31 2022⟩, 15, some 19⟩,           -- #n2196
    ⟨⟨jan1 2023, dec31 2023⟩, 15, some 20⟩,           -- #n2197
    ⟨⟨jan1 2024, dec31 2024⟩, 15, some 21⟩,           -- #n2198
    ⟨⟨jan1 2025, dec31 2025⟩, 15, some 22⟩,           -- #n2199
    ⟨⟨jan1 2026, dec31 2026⟩, 15, some 23⟩,           -- #n2200
    ⟨⟨jan1 2027, dec31 2027⟩, 15, some 24⟩,           -- #n2201
    ⟨⟨jan1 2028, none⟩, 15, some 25⟩ ]                -- #n2202

/-- The rows in force on a date. -/
def rowsAt (rows : List Row) (t : Date) : List Row := rows.filter (·.span.covers t)
def lookup (rows : List Row) (t : Date) : Option Row := (rowsAt rows t).head?

/-- The rows in force in a year, and the first one's bounds (0 when there is none). -/
def rowsY (rows : List Row) (y : Nat) : List Row := rows.filter (·.span.coversYear y)
def loY (rows : List Row) (y : Nat) : Nat := (((rowsY rows y).head?).map (·.lo)).getD 0
def hiY (rows : List Row) (y : Nat) : Nat := (((rowsY rows y).head?).bind (·.hi)).getD 0

theorem ladders_aligned : part1.all (·.span.aligned) ∧ part2.all (·.span.aligned) ∧ part3.all (·.span.aligned) := by
  decide +kernel

theorem ladders_within : part1.all (·.span.within) ∧ part2.all (·.span.within) ∧ part3.all (·.span.within) := by
  decide +kernel

theorem rowsAt_eq_rowsY (rows : List Row) (h : rows.all (·.span.aligned) = true) (t : Date) (hv : t.valid = true) :
    rowsAt rows t = rowsY rows t.y :=
  List.filter_congr fun r hr => Span.covers_eq_coversYear _ (List.all_eq_true.mp h r hr) t hv

theorem rowsY_cl (rows : List Row) (h : rows.all (·.span.within) = true) (y : Nat) :
    rowsY rows y = rowsY rows (cl y) :=
  List.filter_congr fun r hr => Span.coversYear_cl _ (List.all_eq_true.mp h r hr) y

theorem loY_cl (rows : List Row) (h : rows.all (·.span.within) = true) (y : Nat) : loY rows y = loY rows (cl y) := by
  unfold loY; rw [rowsY_cl rows h]

theorem hiY_cl (rows : List Row) (h : rows.all (·.span.within) = true) (y : Nat) : hiY rows y = hiY rows (cl y) := by
  unfold hiY; rw [rowsY_cl rows h]

/-! ### No gap year, no double year -/

theorem one_row_small :
    ∀ y, y < 2030 → 2016 ≤ y → (rowsY part1 y).length = 1 ∧ (rowsY part2 y).length = 1 ∧
      (rowsY part3 y).length = (if y < 2019 then 0 else 1) := by decide +kernel

/-- Every year, from the first to the last and beyond in both directions, has exactly one ч. 1 row and exactly one
ч. 2 row; ч. 3 has none before 2019 and exactly one from 2019. -/
theorem one_row_per_year (y : Nat) :
    (rowsY part1 y).length = 1 ∧ (rowsY part2 y).length = 1 ∧
      (rowsY part3 y).length = (if y < 2019 then 0 else 1) := by
  rw [rowsY_cl part1 ladders_within.1, rowsY_cl part2 ladders_within.2.1, rowsY_cl part3 ladders_within.2.2]
  have h := lift one_row_small y
  by_cases hy : y < 2019
  · simpa [hy, show cl y < 2019 by unfold cl; omega] using h
  · simpa [hy, show ¬ cl y < 2019 by unfold cl; omega] using h

/-- The same on every single day: a date never falls in two rows of a ladder ("по" ends a row on 31 December, the
next "з" starts it on 1 January), and never in none. -/
theorem one_row_per_day (t : Date) (hv : t.valid = true) :
    (rowsAt part1 t).length = 1 ∧ (rowsAt part2 t).length = 1 ∧
      (rowsAt part3 t).length = (if t.y < 2019 then 0 else 1) := by
  rw [rowsAt_eq_rowsY part1 ladders_aligned.1 t hv, rowsAt_eq_rowsY part2 ladders_aligned.2.1 t hv,
    rowsAt_eq_rowsY part3 ladders_aligned.2.2 t hv]
  exact one_row_per_year t.y

/-- The day boundary: 31 December 2024 asks 31 years at 60, 1 January 2025 asks 32. -/
theorem day_boundary :
    (lookup part1 ⟨2024, 12, 31⟩).map (·.lo) = some 31 ∧ (lookup part1 ⟨2025, 1, 1⟩).map (·.lo) = some 32 ∧
    (lookup part2 ⟨2024, 12, 31⟩).map (·.hi) = some (some 31) ∧
    (lookup part2 ⟨2025, 1, 1⟩).map (·.hi) = some (some 32) := by decide +kernel

/-! ### After the last row, before the first -/

theorem after_last_small :
    ∀ y, y < 2030 → 2016 ≤ y → 2028 ≤ y →
      loY part1 y = 35 ∧ loY part2 y = 25 ∧ hiY part2 y = 35 ∧ loY part3 y = 15 ∧ hiY part3 y = 25 := by
  decide +kernel

/-- From 2028 on, forever: 35 years at 60, 25 to 35 at 63, 15 to 25 at 65. -/
theorem after_last_row (y : Nat) (h : 2028 ≤ y) :
    loY part1 y = 35 ∧ loY part2 y = 25 ∧ hiY part2 y = 35 ∧ loY part3 y = 15 ∧ hiY part3 y = 25 := by
  rw [loY_cl part1 ladders_within.1, loY_cl part2 ladders_within.2.1, hiY_cl part2 ladders_within.2.1,
    loY_cl part3 ladders_within.2.2, hiY_cl part3 ladders_within.2.2]
  exact lift after_last_small y (by unfold cl; omega)

theorem before_2018_small :
    ∀ y, y < 2030 → 2016 ≤ y → y ≤ 2017 → loY part1 y = 15 ∧ loY part2 y = 15 := by decide +kernel

/-- Before 2018 both ч. 1 and the first ч. 2 row ask 15 years. The ч. 2 row "по 31 грудня 2018 року" has no
"з", so read alone it reaches back to every earlier year; it adds nothing there, because ч. 1 already gives
the pension at 60 with 15 years. -/
theorem before_2018 (y : Nat) (h : y ≤ 2017) : loY part1 y = 15 ∧ loY part2 y = 15 := by
  rw [loY_cl part1 ladders_within.1, loY_cl part2 ladders_within.2.1]
  exact lift before_2018_small y (by unfold cl; omega)

theorem part2_reaches_back :
    (lookup part2 ⟨2005, 6, 1⟩).map (fun r => (r.lo, r.hi)) = some (15, some 25) ∧
    (lookup part1 ⟨2005, 6, 1⟩).map (·.lo) = some 15 := by decide +kernel

/-! ### How the ladders fit together -/

theorem shape_small :
    ∀ y, y < 2030 → 2016 ≤ y →
      15 ≤ loY part1 y ∧ 15 ≤ loY part2 y ∧ loY part1 y ≤ hiY part2 y ∧
      (2018 ≤ y → loY part1 y = hiY part2 y) ∧ (2019 ≤ y → loY part3 y = 15 ∧ hiY part3 y = loY part2 y) := by
  decide +kernel

/-- The bands chain: from 2019 the 65 band ends where the 63 band starts, and from 2018 the 63 band ends where the
60 requirement starts. So "до" in one row and "не менше"/"від" in the next meet at the same number. -/
theorem shape (y : Nat) :
    15 ≤ loY part1 y ∧ 15 ≤ loY part2 y ∧ loY part1 y ≤ hiY part2 y ∧
    (2018 ≤ y → loY part1 y = hiY part2 y) ∧ (2019 ≤ y → loY part3 y = 15 ∧ hiY part3 y = loY part2 y) := by
  rw [loY_cl part1 ladders_within.1, loY_cl part2 ladders_within.2.1, hiY_cl part2 ladders_within.2.1,
    loY_cl part3 ladders_within.2.2, hiY_cl part3 ladders_within.2.2]
  have h := lift shape_small y
  refine ⟨h.1, h.2.1, h.2.2.1, fun hy => h.2.2.2.1 (by unfold cl; omega),
    fun hy => h.2.2.2.2 (by unfold cl; omega)⟩

theorem step_small :
    ∀ y, y < 2030 → 2016 ≤ y → loY part1 y ≤ loY part1 (y + 1) ∧ loY part2 y ≤ loY part2 (y + 1) := by
  decide +kernel

theorem ladder_step (y : Nat) : loY part1 y ≤ loY part1 (y + 1) ∧ loY part2 y ≤ loY part2 (y + 1) := by
  rw [loY_cl part1 ladders_within.1 y, loY_cl part1 ladders_within.1 (y + 1), loY_cl part2 ladders_within.2.1 y,
    loY_cl part2 ladders_within.2.1 (y + 1)]
  by_cases h : 2016 ≤ y ∧ y < 2029
  · rw [show cl (y + 1) = cl y + 1 by unfold cl; omega]
    exact step_small (cl y) (by unfold cl; omega) (by unfold cl; omega)
  · rw [show cl (y + 1) = cl y by unfold cl; omega]
    exact ⟨Nat.le_refl _, Nat.le_refl _⟩

/-- The requirement never falls: a later year never asks less at 60 or at 63. -/
theorem ladder_mono (a b : Nat) (h : a ≤ b) : loY part1 a ≤ loY part1 b ∧ loY part2 a ≤ loY part2 b := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  induction k with
  | zero => exact ⟨Nat.le_refl _, Nat.le_refl _⟩
  | succ k ih =>
    have := ih (Nat.le_add_right a k)
    exact ⟨Nat.le_trans this.1 (ladder_step (a + k)).1, Nat.le_trans this.2 (ladder_step (a + k)).2⟩

/-! ## Women born in 1961 or earlier (#n2168 to #n2179) -/

/-- A row of the women's table: birth dates and the age, in months. -/
structure AgeRow where
  span : Span
  months : Nat
  deriving Repr

def womenAges : List AgeRow :=
  [ ⟨⟨none, some ⟨1956, 9, 30⟩⟩, 660⟩,                -- #n2169 55 років, "по 30 вересня 1956 року включно"
    ⟨⟨some ⟨1956, 10, 1⟩, some ⟨1957, 3, 31⟩⟩, 666⟩,   -- #n2170 55 років 6 місяців
    ⟨⟨some ⟨1957, 4, 1⟩, some ⟨1957, 9, 30⟩⟩, 672⟩,    -- #n2171 56 років
    ⟨⟨some ⟨1957, 10, 1⟩, some ⟨1958, 3, 31⟩⟩, 678⟩,   -- #n2172
    ⟨⟨some ⟨1958, 4, 1⟩, some ⟨1958, 9, 30⟩⟩, 684⟩,    -- #n2173
    ⟨⟨some ⟨1958, 10, 1⟩, some ⟨1959, 3, 31⟩⟩, 690⟩,   -- #n2174
    ⟨⟨some ⟨1959, 4, 1⟩, some ⟨1959, 9, 30⟩⟩, 696⟩,    -- #n2175
    ⟨⟨some ⟨1959, 10, 1⟩, some ⟨1960, 3, 31⟩⟩, 702⟩,   -- #n2176
    ⟨⟨some ⟨1960, 4, 1⟩, some ⟨1960, 9, 30⟩⟩, 708⟩,    -- #n2177
    ⟨⟨some ⟨1960, 10, 1⟩, some ⟨1961, 3, 31⟩⟩, 714⟩,   -- #n2178 59 років 6 місяців
    ⟨⟨some ⟨1961, 4, 1⟩, some ⟨1961, 12, 31⟩⟩, 720⟩ ]  -- #n2179 60 років

def womenRows (birth : Date) : List AgeRow := womenAges.filter (·.span.covers birth)

/-- Birth dates in 1955 to 1962, all checked one by one: a valid date has one row up to 1961, none in 1962. -/
def womenCheck : Bool :=
  (List.range 8).all fun i => (List.range 12).all fun m => (List.range 31).all fun d =>
    let t : Date := ⟨1955 + i, m + 1, d + 1⟩
    !t.valid || (womenRows t).length == (if t.y ≤ 1961 then 1 else 0)

theorem womenCheck_true : womenCheck = true := by decide +kernel

theorem women_bounds : womenAges.all (fun r => r.span.within' 1956 1961) := by decide +kernel

/-- Every birth date up to 31 December 1961 falls in exactly one row of the women's table, every later one in
none: the half-year steps leave no day out and count no day twice. -/
theorem women_rows_exact (t : Date) (hv : t.valid = true) :
    (womenRows t).length = (if t.y ≤ 1961 then 1 else 0) := by
  have hb := List.all_eq_true.mp women_bounds
  have hv' := Date.valid_bounds t hv
  by_cases hlo : t.y < 1955
  · rw [show womenRows t = womenRows ⟨1955, 1, 1⟩ from List.filter_congr fun r hr =>
      Span.covers_below _ 1956 1961 (hb r hr) t _ hv (by decide) (by omega) (by decide),
      ite_eq_left_of_eq_true _ _ (eq_true (by omega : t.y ≤ 1961))]
    decide +kernel
  by_cases hhi : 1962 < t.y
  · rw [show womenRows t = womenRows ⟨1962, 1, 1⟩ from List.filter_congr fun r hr =>
      Span.covers_above _ 1956 1961 (hb r hr) t _ hv (by decide) (by omega) (by decide),
      ite_eq_right_of_eq_false _ _ (eq_false (by omega : ¬ t.y ≤ 1961))]
    decide +kernel
  obtain ⟨y, m, d⟩ := t
  simp only at hv' hlo hhi ⊢
  have h := womenCheck_true
  simp only [womenCheck, List.all_eq_true, List.mem_range] at h
  have h := h (y - 1955) (by omega) (m - 1) (by omega) (d - 1) (by omega)
  rw [show 1955 + (y - 1955) = y by omega, show m - 1 + 1 = m by omega, show d - 1 + 1 = d by omega] at h
  simpa [hv] using h

/-- Half a year per row, from 55 to 60. The last row (born April to December 1961, 60 years) gives exactly the
general age of ч. 1: it changes nothing. -/
theorem women_steps :
    womenAges.map (·.months) = [660, 666, 672, 678, 684, 690, 696, 702, 708, 714, 720] := by decide

/-- The age, in months, from which ч. 1 applies: 60 years, less for women in the table. -/
def age60Months (female : Bool) (birth : Date) : Nat :=
  if female then (((womenRows birth).head?).map (·.months)).getD 720 else 720

theorem age60Months_le (female : Bool) (birth : Date) : age60Months female birth ≤ 720 := by
  unfold age60Months womenRows
  split
  · cases h : (womenAges.filter (·.span.covers birth)).head? with
    | none => simp
    | some r =>
      have hm := List.mem_of_mem_head? h
      have hr : r ∈ womenAges := (List.mem_filter.mp hm).1
      have : womenAges.all (·.months ≤ 720) := by decide
      simpa using List.all_eq_true.mp this r hr
  · exact Nat.le_refl _

/-! ## Entitlement -/

structure Person where
  female : Bool
  birth : Date
  /-- Insurance record on the date of claim, in months (ст. 24 ч. 3, #n438). -/
  record : Nat
  deriving Repr

inductive Route where
  /-- ч. 1: 60 (or a woman's reduced age) with "не менше" the row -/
  | at60
  /-- ч. 2: 63, within the band -/
  | at63
  /-- ч. 3: 65, within the band -/
  | at65
  /-- ч. 5: from 2028, 40 years of record at any age -/
  | anyAge
  deriving DecidableEq, Repr

open Route

/-- The date the person reaches the age of a route. -/
def ageDate (p : Person) : Route → Date
  | at60 => p.birth.addMonths (age60Months p.female p.birth)
  | at63 => p.birth.addYears 63
  | at65 => p.birth.addYears 65
  | anyAge => jan1 2028

def ladder : Route → List Row
  | at60 => part1
  | at63 => part2
  | at65 => part3
  | anyAge => []

/-- Record `rec` (months) against a row (years). `incl`: whether "до <hi> років" includes `hi`. -/
def inBand (incl : Bool) (r : Row) (rec : Nat) : Bool :=
  r.lo * 12 ≤ rec && r.hi.all (fun h => if incl then rec ≤ h * 12 else rec < h * 12)

/-- A route is open on the date of claim: the age is reached, and the record falls in the row in force on the
date the age was reached (#n2204). -/
def holds (incl : Bool) (p : Person) (claim : Date) : Route → Bool
  | anyAge => (jan1 2028).le claim && 480 ≤ p.record   -- #n2205
  | r => (ageDate p r).le claim && (lookup (ladder r) (ageDate p r)).any (inBand incl · p.record)

def entitled (incl : Bool) (p : Person) (claim : Date) : Bool :=
  [at60, at63, at65, anyAge].any (holds incl p claim)

/-! ### From rows to arithmetic -/

theorem addMonths_valid (t : Date) (k : Nat) (hv : t.valid = true) : (t.addMonths k).valid = true := by
  have hb := Date.valid_bounds t hv
  have hm := monthDays_bounds (t.y + (t.m - 1 + k) / 12) ((t.m - 1 + k) % 12 + 1)
  simp only [Date.valid, Bool.and_eq_true, decide_eq_true_eq]
  simp only [Date.addMonths]
  omega

theorem ageDate_valid (p : Person) (hv : p.birth.valid = true) (r : Route) : (ageDate p r).valid = true := by
  cases r
  · exact addMonths_valid _ _ hv
  · exact addMonths_valid _ _ hv
  · exact addMonths_valid _ _ hv
  · rfl

/-- The record does not move the age dates. -/
@[simp] theorem ageDate_record (p : Person) (r : Nat) (x : Route) : ageDate { p with record := r } x = ageDate p x := by
  cases x <;> rfl

/-- The three age dates come in order: 60 at least three years before 63, 63 two years before 65. -/
theorem ageDates (p : Person) (hv : p.birth.valid = true) :
    (ageDate p at60).y + 3 ≤ (ageDate p at63).y ∧ (ageDate p at63).y + 2 = (ageDate p at65).y ∧
    (ageDate p at60).key ≤ (ageDate p at63).key ∧ (ageDate p at63).key ≤ (ageDate p at65).key := by
  have hk := age60Months_le p.female p.birth
  have hb := Date.valid_bounds _ hv
  have v60 := Date.valid_bounds _ (ageDate_valid p hv at60)
  have v63 := Date.valid_bounds _ (ageDate_valid p hv at63)
  have v65 := Date.valid_bounds _ (ageDate_valid p hv at65)
  have y60 : (ageDate p at60).y = p.birth.y + (p.birth.m - 1 + age60Months p.female p.birth) / 12 := rfl
  have y63 : (ageDate p at63).y = p.birth.y + (p.birth.m - 1 + 12 * 63) / 12 := rfl
  have y65 : (ageDate p at65).y = p.birth.y + (p.birth.m - 1 + 12 * 65) / 12 := rfl
  simp only [Date.key]
  omega

theorem lookup_any (rows : List Row) (ha : rows.all (·.span.aligned) = true) (t : Date) (hv : t.valid = true)
    (incl : Bool) (rec : Nat) :
    (lookup rows t).any (inBand incl · rec) = ((rowsY rows t.y).head?).any (inBand incl · rec) := by
  unfold lookup; rw [rowsAt_eq_rowsY rows ha t hv]

/-- ч. 1 in arithmetic: record at least the row's minimum. -/
theorem any1 (y : Nat) (incl : Bool) (rec : Nat) :
    ((rowsY part1 y).head?).any (inBand incl · rec) = decide (loY part1 y * 12 ≤ rec) := by
  have hs : ∀ y, y < 2030 → 2016 ≤ y → ((rowsY part1 y).head?).all (·.hi.isNone) ∧
      ((rowsY part1 y).head?).isSome := by decide +kernel
  have h := lift hs y
  rw [← rowsY_cl part1 ladders_within.1] at h
  unfold loY
  cases hh : (rowsY part1 y).head? with
  | none => simp [hh] at h
  | some r =>
    simp only [hh, Option.all_some, Option.isNone_iff_eq_none] at h
    simp [inBand, h.1]

/-- ч. 2 in arithmetic: record in the band. -/
theorem any2 (y : Nat) (incl : Bool) (rec : Nat) :
    ((rowsY part2 y).head?).any (inBand incl · rec) =
      (decide (loY part2 y * 12 ≤ rec) && if incl then decide (rec ≤ hiY part2 y * 12)
        else decide (rec < hiY part2 y * 12)) := by
  have hs : ∀ y, y < 2030 → 2016 ≤ y → ((rowsY part2 y).head?).all (·.hi.isSome) ∧
      ((rowsY part2 y).head?).isSome := by decide +kernel
  have h := lift hs y
  rw [← rowsY_cl part2 ladders_within.2.1] at h
  unfold loY hiY
  cases hh : (rowsY part2 y).head? with
  | none => simp [hh] at h
  | some r =>
    simp only [hh, Option.all_some] at h
    obtain ⟨hi, hhi⟩ := Option.isSome_iff_exists.mp h.1
    simp [inBand, hhi]

/-- ч. 3 in arithmetic: no row before 2019, then the band. -/
theorem any3 (y : Nat) (incl : Bool) (rec : Nat) :
    ((rowsY part3 y).head?).any (inBand incl · rec) =
      (decide (2019 ≤ y) && decide (loY part3 y * 12 ≤ rec) && if incl then decide (rec ≤ hiY part3 y * 12)
        else decide (rec < hiY part3 y * 12)) := by
  have hs : ∀ y, y < 2030 → 2016 ≤ y → ((rowsY part3 y).head?).all (·.hi.isSome) ∧
      (((rowsY part3 y).head?).isSome = decide (2019 ≤ y)) := by decide +kernel
  have h := lift hs y
  rw [← rowsY_cl part3 ladders_within.2.2] at h
  have hc : decide (2019 ≤ cl y) = decide (2019 ≤ y) := by unfold cl; apply decide_eq_decide.mpr; omega
  rw [hc] at h
  unfold loY hiY
  cases hh : (rowsY part3 y).head? with
  | none =>
    simp only [hh, Option.isSome_none] at h
    have : ¬ 2019 ≤ y := by simpa using h.2.symm
    simp [this]
  | some r =>
    simp only [hh, Option.all_some, Option.isSome_some] at h
    have hy : 2019 ≤ y := by simpa using h.2.symm
    obtain ⟨hi, hhi⟩ := Option.isSome_iff_exists.mp h.1
    simp [inBand, hhi, hy]

/-- Entitlement as arithmetic over the age dates, the record and the ladder values. -/
theorem entitled_eq (incl : Bool) (p : Person) (claim : Date) (hv : p.birth.valid = true) :
    entitled incl p claim =
      ((ageDate p at60).le claim && decide (loY part1 (ageDate p at60).y * 12 ≤ p.record) ||
       ((ageDate p at63).le claim && (decide (loY part2 (ageDate p at63).y * 12 ≤ p.record) &&
          if incl then decide (p.record ≤ hiY part2 (ageDate p at63).y * 12)
          else decide (p.record < hiY part2 (ageDate p at63).y * 12)) ||
       ((ageDate p at65).le claim && (decide (2019 ≤ (ageDate p at65).y) &&
          decide (loY part3 (ageDate p at65).y * 12 ≤ p.record) &&
          if incl then decide (p.record ≤ hiY part3 (ageDate p at65).y * 12)
          else decide (p.record < hiY part3 (ageDate p at65).y * 12)) ||
       ((jan1 2028).le claim && decide (480 ≤ p.record))))) := by
  have v60 := ageDate_valid p hv at60
  have v63 := ageDate_valid p hv at63
  have v65 := ageDate_valid p hv at65
  simp only [entitled, List.any_cons, List.any_nil, Bool.or_false, holds, ladder]
  rw [lookup_any part1 ladders_aligned.1 _ v60, lookup_any part2 ladders_aligned.2.1 _ v63,
    lookup_any part3 ladders_aligned.2.2 _ v65, any1, any2, any3]

/-- All the facts the main theorems need, about one person. -/
theorem facts (p : Person) (hv : p.birth.valid = true) :
    let y60 := (ageDate p at60).y; let y63 := (ageDate p at63).y; let y65 := (ageDate p at65).y
    y60 + 3 ≤ y63 ∧ y63 + 2 = y65 ∧
    (ageDate p at60).key ≤ (ageDate p at63).key ∧ (ageDate p at63).key ≤ (ageDate p at65).key ∧
    loY part1 y60 ≤ loY part1 y63 ∧ loY part2 y63 ≤ loY part2 y65 ∧
    15 ≤ loY part1 y60 ∧ 15 ≤ loY part2 y63 ∧ loY part1 y63 ≤ hiY part2 y63 ∧
    (2019 ≤ y65 → loY part3 y65 = 15 ∧ hiY part3 y65 = loY part2 y65) ∧
    (y60 ≤ 2017 → loY part1 y60 = 15) := by
  have hd := ageDates p hv
  refine ⟨hd.1, hd.2.1, hd.2.2.1, hd.2.2.2, (ladder_mono _ _ (by omega)).1, (ladder_mono _ _ (by omega)).2,
    (shape _).1, (shape _).2.1, (shape _).2.2.1, (shape _).2.2.2.2, fun h => (before_2018 _ h).1⟩

/-! ### The main theorems -/

/-- The two readings of "від A до B років" give the same entitlement, for every person and date. The routes
differ (at exactly B years a person is in both the 60 row and the 63 band under one reading), the outcome does
not: whoever reaches the top of a band already has the next lower age's record. -/
theorem to_reading_irrelevant (p : Person) (claim : Date) (hv : p.birth.valid = true) :
    entitled true p claim = entitled false p claim := by
  have f := facts p hv
  rw [entitled_eq true p claim hv, entitled_eq false p claim hv]
  apply Bool.eq_iff_iff.mpr
  simp only [Date.le, Date.key, ↓reduceIte, Bool.false_eq_true, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_true_eq] at f ⊢
  constructor <;> intro h <;> omega

/-- Monotone: more record never takes the pension away, for any person, date and reading of "до". -/
theorem entitled_mono (incl : Bool) (p : Person) (claim : Date) (hv : p.birth.valid = true) (r : Nat)
    (hr : p.record ≤ r) (h : entitled incl p claim = true) : entitled incl { p with record := r } claim = true := by
  have f := facts p hv
  rw [entitled_eq incl p claim hv] at h
  rw [entitled_eq incl { p with record := r } claim hv]
  simp only [ageDate_record]
  cases incl <;>
  · simp only [Date.le, Date.key, ↓reduceIte, Bool.false_eq_true, Bool.or_eq_true, Bool.and_eq_true,
      decide_eq_true_eq] at f h ⊢
    omega

/-- Less than 15 years of record: never, at any age or date. -/
theorem below_15_never (incl : Bool) (p : Person) (claim : Date) (hv : p.birth.valid = true)
    (h : p.record < 15 * 12) : entitled incl p claim = false := by
  have f := facts p hv
  rw [entitled_eq incl p claim hv]
  apply Bool.eq_false_iff.mpr
  intro hc
  cases incl <;>
  · simp only [Date.le, Date.key, ↓reduceIte, Bool.false_eq_true, Bool.or_eq_true, Bool.and_eq_true,
      decide_eq_true_eq] at f hc
    omega

/-- No one falls through: 15 years of record and 65 years of age always give the pension, whatever the year,
under either reading. (Before 2019 there is no ч. 3 row, but such a person reached 60 before 2018, when 15 years
were enough.) -/
theorem from_65_always (incl : Bool) (p : Person) (claim : Date) (hv : p.birth.valid = true)
    (hr : 15 * 12 ≤ p.record) (h65 : (ageDate p at65).le claim = true) : entitled incl p claim = true := by
  have f := facts p hv
  rw [entitled_eq incl p claim hv]
  cases incl <;>
  · simp only [Date.le, Date.key, ↓reduceIte, Bool.false_eq_true, Bool.or_eq_true, Bool.and_eq_true,
      decide_eq_true_eq] at f h65 ⊢
    omega

/-! ### Examples -/

/-- The "до" boundary: a man born 10 May 1961 with exactly 31 years, claiming in 2024 at 63. He is in the 2024
63 band "від 21 до 31 року" only if "до" includes 31; either way he has had the 60 route since 2021 (28 years). -/
def man31 : Person := ⟨false, ⟨1961, 5, 10⟩, 31 * 12⟩

theorem to_boundary :
    holds true man31 ⟨2024, 6, 1⟩ at63 = true ∧ holds false man31 ⟨2024, 6, 1⟩ at63 = false ∧
    holds false man31 ⟨2024, 6, 1⟩ at60 = true := by decide +kernel

/-- #n2204 matters: a man born 10 May 1964 with 31 years. He reached 60 on 10 May 2024, when 31 years were enough.
Claiming in June 2026 he is entitled; if the row in force on the date of claim (2026: 33 years) were used, he would
not be. -/
def man64 : Person := ⟨false, ⟨1964, 5, 10⟩, 31 * 12⟩

def holdsAtClaim (p : Person) (claim : Date) : Bool :=
  (ageDate p at60).le claim && (lookup part1 claim).any (inBand false · p.record)

theorem freeze_matters :
    entitled false man64 ⟨2026, 6, 1⟩ = true ∧ holdsAtClaim man64 ⟨2026, 6, 1⟩ = false := by decide +kernel

/-- A woman and a man born on 1 March 1961, each with 27 years and 6 months. She reaches 59 years 6 months on
1 September 2020 and needs the 2020 row, 27 years; he reaches 60 on 1 March 2021 and needs 28. On 1 June 2021 she
is entitled and he is not; he is entitled at 63, in 2024. -/
def woman61 : Person := ⟨true, ⟨1961, 3, 1⟩, 330⟩
def man61 : Person := ⟨false, ⟨1961, 3, 1⟩, 330⟩

theorem reduced_age_lowers_record :
    ageDate woman61 at60 = ⟨2020, 9, 1⟩ ∧ (lookup part1 (ageDate woman61 at60)).map (·.lo) = some 27 ∧
    ageDate man61 at60 = ⟨2021, 3, 1⟩ ∧ (lookup part1 (ageDate man61 at60)).map (·.lo) = some 28 ∧
    entitled false woman61 ⟨2021, 6, 1⟩ = true ∧ entitled false man61 ⟨2021, 6, 1⟩ = false ∧
    entitled false man61 ⟨2024, 3, 1⟩ = true := by decide +kernel

/-- ч. 5: 40 years of record at 52. Not on 31 December 2027, yes on 1 January 2028. -/
def forty : Person := ⟨false, ⟨1975, 3, 15⟩, 40 * 12⟩

theorem forty_years :
    entitled false forty ⟨2027, 12, 31⟩ = false ∧ entitled false forty ⟨2028, 1, 1⟩ = true := by decide +kernel

/-- A man born 1 June 1965 with 20 years: too little at 60 (2025: 32) and below the 63 band (2028: from 25); his
first age is 65, in 2030. -/
def man65 : Person := ⟨false, ⟨1965, 6, 1⟩, 20 * 12⟩

theorem first_age_65 :
    entitled false man65 ⟨2026, 6, 1⟩ = false ∧ entitled false man65 ⟨2030, 5, 31⟩ = false ∧
    entitled false man65 ⟨2030, 6, 1⟩ = true := by decide +kernel

/-! ## Disability pension record (ст. 32) and the "pension age of art. 26" -/

/-- A row of ст. 32 ч. 1: "від <from> років до досягнення особою <to> років включно - <years>". Ages in whole
years. -/
structure DisRow where
  fromAge : Option Nat
  toAge : Nat
  years : Nat
  deriving Repr

/-- Group I, #n524 to #n533. -/
def art32I : List DisRow :=
  [⟨none, 25, 1⟩, ⟨some 26, 28, 2⟩, ⟨some 29, 31, 3⟩, ⟨some 32, 34, 4⟩, ⟨some 35, 37, 5⟩, ⟨some 38, 40, 6⟩,
   ⟨some 41, 43, 7⟩, ⟨some 44, 48, 8⟩, ⟨some 49, 53, 9⟩, ⟨some 54, 59, 10⟩]

/-- Groups II and III, #n535 to #n548. -/
def art32II : List DisRow :=
  [⟨none, 23, 1⟩, ⟨some 24, 26, 2⟩, ⟨some 27, 28, 3⟩, ⟨some 29, 31, 4⟩, ⟨some 32, 33, 5⟩, ⟨some 34, 35, 6⟩,
   ⟨some 36, 37, 7⟩, ⟨some 38, 39, 8⟩, ⟨some 40, 42, 9⟩, ⟨some 43, 45, 10⟩, ⟨some 46, 48, 11⟩,
   ⟨some 49, 51, 12⟩, ⟨some 52, 55, 13⟩, ⟨some 56, 59, 14⟩]

/-- Age in completed years. -/
def DisRow.coversAge (r : DisRow) (a : Nat) : Bool := r.fromAge.all (· ≤ a) && a ≤ r.toAge

/-- Age in months, with "до досягнення особою N років включно" read as "up to the day one turns N". -/
def DisRow.coversMonths (r : DisRow) (m : Nat) : Bool := r.fromAge.all (· * 12 ≤ m) && m ≤ r.toAge * 12

theorem art32_small : ∀ a, a < 60 →
    (art32I.filter (·.coversAge a)).length = 1 ∧ (art32II.filter (·.coversAge a)).length = 1 := by decide +kernel

/-- In completed years every age up to 59 has exactly one row in both tables, and no age from 60 has any. -/
theorem art32_rows (a : Nat) :
    (art32I.filter (·.coversAge a)).length = (if a < 60 then 1 else 0) ∧
    (art32II.filter (·.coversAge a)).length = (if a < 60 then 1 else 0) := by
  by_cases h : a < 60
  · simpa [h] using art32_small a h
  · have hI : art32I.all (·.toAge ≤ 59) := by decide
    have hII : art32II.all (·.toAge ≤ 59) := by decide
    simp only [h, ite_false, List.length_eq_zero_iff, List.filter_eq_nil_iff]
    constructor <;> intro r hr hc <;> simp only [DisRow.coversAge, Bool.and_eq_true, decide_eq_true_eq] at hc
    · have := List.all_eq_true.mp hI r hr; simp at this; omega
    · have := List.all_eq_true.mp hII r hr; simp at this; omega

/-- Read as "until the birthday", the table leaves a gap after every row: at 25 years and 6 months (306 months)
no group I row applies. -/
theorem art32_literal_gap : art32I.filter (·.coversMonths 306) = [] := by decide

/-- #n549 gives a disability pension after "пенсійного віку, передбаченого статтею 26" with the record of
"абзаці першому частини першої статті 26": the 15-year paragraph that ends "по 31 грудня 2017 року". Art. 26 sets
no single age: for `man65` it is 65. Disabled at 61 in 2026, he has no ст. 32 row (they end at 59) and has not
reached the age at which art. 26 entitles him; only the reading "pension age = 60" gives him a rule. -/
theorem disability_61_no_rule :
    (art32I.filter (·.coversAge 61)).length = 0 ∧ (art32II.filter (·.coversAge 61)).length = 0 ∧
    entitled false man65 ⟨2026, 6, 1⟩ = false ∧ (ageDate man65 at60).le ⟨2026, 6, 1⟩ = true := by
  decide +kernel

/-! ## Minimum pension (ст. 28) -/

/-- Values from the yearly budget law, in hryvnias: the monthly minimum wage and the subsistence minimum for
persons who lost the ability to work. -/
structure Budget where
  minWage : Nat
  subsistenceDisabled : Nat
  deriving Repr

/-- Закон "Про Державний бюджет України на 2026 рік" (4695-20): ст. 8 #n34 "у місячному розмірі - 8647 гривень",
ст. 7 #n31 "осіб, які втратили працездатність, - 2595 гривень". -/
def b2026 : Budget := ⟨8647, 2595⟩

/-- Full record for the minimum, in years. ст. 28 ч. 1 (#n492): "у чоловіків 35 років, а у жінок 30 років".
Розділ XV п. 4^1 (#n1897), for pensions granted before 1 October 2011 (3668-17 #n20): 25 and 20. -/
def fullRecord (female grantedBefore2011 : Bool) : Nat :=
  match grantedBefore2011, female with
  | false, false => 35
  | false, true => 30
  | true, false => 25
  | true, true => 20

/-- Minimum old-age pension a month, in kopecks, for a pension granted after 1 January 2018.
Full record: the subsistence minimum (#n492); from 65, 40 % of the minimum wage but not less (#n499).
Shorter record: proportional to the record, from the subsistence minimum (#n500), paid only from 65 (#n2207). -/
def minPension (b : Budget) (female age65 : Bool) (rec : Nat) : Nat :=
  let full := fullRecord female false * 12
  if full ≤ rec then
    (if age65 then max (b.minWage * 40) (b.subsistenceDisabled * 100) else b.subsistenceDisabled * 100)
  else if age65 then b.subsistenceDisabled * 100 * rec / full else 0

/-- 2026: with 30 years at 65 a woman gets 3458.80 a month, a man 2224.28 (30/35 of 2595). Before 65 the man gets
no minimum at all. Art. 26 asks the same record of both sexes; art. 28 does not. -/
theorem min_pension_2026 :
    minPension b2026 true true (30 * 12) = 345880 ∧ minPension b2026 false true (30 * 12) = 222428 ∧
    minPension b2026 true false (30 * 12) = 259500 ∧ minPension b2026 false false (30 * 12) = 0 ∧
    minPension b2026 false true (35 * 12) = 345880 := by decide

/-- From 2028 a woman with exactly 30 years has the full record for the minimum (art. 28) but not the record for
the pension at 60 (art. 26: 35); she gets it at 63. -/
def woman68 : Person := ⟨true, ⟨1968, 1, 1⟩, 30 * 12⟩

theorem woman_30_years :
    fullRecord true false * 12 ≤ woman68.record ∧ entitled false woman68 ⟨2028, 1, 1⟩ = false ∧
    entitled false woman68 ⟨2031, 1, 1⟩ = true := by decide +kernel

/-- Two numbers for the same threshold: 35/30 in art. 28, 25/20 in розділ XV п. 4^1. -/
theorem two_thresholds :
    fullRecord false false = 35 ∧ fullRecord true false = 30 ∧ fullRecord false true = 25 ∧
    fullRecord true true = 20 := by decide

end UaLaw.Rules.Pension
