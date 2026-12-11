import UaLaw.Acts.L81073
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про автомобільний транспорт". -/
namespace UaLaw.Refs.L81073
open UaLaw

/-- References from L81073 to L81073 that resolve (chunk 0). -/
def ok_L81073_0 : List Ref := [
  { src := ⟨9, 3⟩, line := 7, tgt := { art := ⟨9, 3⟩, part := ⟨4, 0⟩ } },
  { src := ⟨34, 0⟩, line := 6, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨44, 0⟩, line := 10, tgt := { art := ⟨44, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨44, 0⟩, line := 12, tgt := { art := ⟨44, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨45, 0⟩, line := 7, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨48, 0⟩, line := 17, tgt := { art := ⟨48, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨56, 1⟩, line := 3, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨56, 1⟩, line := 4, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨60, 0⟩, line := 6, tgt := { art := ⟨39, 0⟩ } },
  { src := ⟨60, 0⟩, line := 6, tgt := { art := ⟨48, 0⟩ } },
  { src := ⟨60, 0⟩, line := 12, tgt := { art := ⟨53, 0⟩ } },
  { src := ⟨60, 0⟩, line := 14, tgt := { art := ⟨57, 0⟩ } },
  { src := ⟨60, 0⟩, line := 30, tgt := { art := ⟨60, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨60, 0⟩, line := 38, tgt := { art := ⟨60, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L81073_0_resolve : allResolve L81073.act ok_L81073_0 = true := by decide +kernel

/-- References from L81073 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

end UaLaw.Refs.L81073
