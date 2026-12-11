import UaLaw.Acts.L493562
import UaLaw.Acts.L469700

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про повну загальну середню освіту". -/
namespace UaLaw.Refs.L493562
open UaLaw

/-- References from L493562 to L493562 that resolve (chunk 0). -/
def ok_L493562_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 7, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 8, tgt := { art := ⟨26, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨31, 0⟩, line := 32, tgt := { art := ⟨60, 0⟩ } },
  { src := ⟨31, 0⟩, line := 40, tgt := { art := ⟨60, 0⟩ } },
  { src := ⟨41, 1⟩, line := 9, tgt := { art := ⟨41, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 1⟩, line := 22, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L493562_0_resolve : allResolve L493562.act ok_L493562_0 = true := by decide +kernel

/-- References from L493562 to L469700 that resolve (chunk 0). -/
def ok_L469700_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨70, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨31, 0⟩, line := 27, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨41, 1⟩, line := 11, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨44, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨52, 0⟩, line := 5, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨52, 0⟩, line := 6, tgt := { art := ⟨75, 0⟩ } }
]

theorem ok_L469700_0_resolve : allResolve L469700.act ok_L469700_0 = true := by decide +kernel

end UaLaw.Refs.L493562
