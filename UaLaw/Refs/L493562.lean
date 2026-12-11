import UaLaw.Acts.L493562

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

end UaLaw.Refs.L493562
