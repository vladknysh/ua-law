import UaLaw.Acts.L12889
import UaLaw.Acts.L470639
import UaLaw.Acts.L488839

/-!
# Three drafting errors, stated as theorems (found 12 Dec 2026)

Each rests on the act models generated from the Rada's official text (`UaLaw/Acts/*.lean`), so a later edition that
fixes the error breaks the proof at the next regeneration. Hand-written; the act models are generated.
-/
namespace UaLaw.Cases.Night
open UaLaw

/-- Law "Про рекламу" (270/96-ВР), art. 27 part 10 (zakon.rada.gov.ua/laws/show/270/96-вр#n1202): the consumer-protection
authority fines advertising "розміщеної з порушенням вимог частини одинадцятої статті 8 цього Закону". Art. 8 has
parts 1 to 10 and no part 11 (both restated by Law 3136-IX of 30.05.2023): the fine rests on nothing. -/
theorem advertising_fine_dead : check L12889.act { art := ⟨8, 0⟩, part := ⟨11, 0⟩ } = some .noPart := by decide +kernel

/-- …while part 10, the rule the fine plainly means (advertising on websites in the national list of infringers), is there. -/
theorem advertising_part10_exists : check L12889.act { art := ⟨8, 0⟩, part := ⟨10, 0⟩ } = none := by decide +kernel

/-- Criminal Code, note to art. 259 (laws/show/2341-14#n3839): "критично важливі об'єкти інфраструктури" is used in the
meaning of the cybersecurity law (2163-VIII). That law defined it in art. 1 part 1 point 16, repealed by Law 1882-IX of
16.11.2021 (laws/show/2163-19#n22): the term an offence rests on has no definition left. -/
theorem kk259_definition_repealed : check L470639.act { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 0⟩ } = some .pointRepealed := by decide +kernel

/-- Two laws (1952-IV art. 4, 2518-IX art. 2) cite "частиною сімнадцятою статті 55^1 Закону України "Про концесію"",
words Law 4510-IX of 19.06.2025 put into both. The Law on concession has no art. 55¹; art. 56¹ part 17 is the rule. -/
theorem concession_55_1_missing : check L488839.act { art := ⟨55, 1⟩, part := ⟨17, 0⟩ } = some .noArticle := by decide +kernel
theorem concession_56_1_17_exists : check L488839.act { art := ⟨56, 1⟩, part := ⟨17, 0⟩ } = none := by decide +kernel

/-- Law "Про пенсійне забезпечення" (1788-XII), art. 55 point "е" (laws/show/1788-12#n524 to #n530): birth-date rows of
the long-service pension age, as yyyymmdd ranges with the age in months. Hand-copied from the official text. -/
def art55e : List (Nat × Nat × Nat) :=
  [(19690101, 19690630, 53 * 12), (19690701, 19691231, 53 * 12 + 6), (19700101, 19700630, 54 * 12), (19690701, 19701231, 54 * 12 + 6)]

/-- The ages the ladder gives a birth date. -/
def ages55e (d : Nat) : List Nat := art55e.filterMap fun (a, b, age) => if a ≤ d ∧ d ≤ b then some age else none

/-- Born 15 September 1969: two ages, 53½ and 54½. Born 15 March 1970: 54 and 54½. -/
theorem art55e_double_1969 : ages55e 19690915 = [53 * 12 + 6, 54 * 12 + 6] := by decide
theorem art55e_double_1970 : ages55e 19700315 = [54 * 12, 54 * 12 + 6] := by decide

end UaLaw.Cases.Night
