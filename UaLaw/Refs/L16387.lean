import UaLaw.Acts.L16387

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про застосування реєстраторів розрахункових операцій у сфері торгівлі, громадського харчування та послуг". -/
namespace UaLaw.Refs.L16387
open UaLaw

/-- References from L16387 to L16387 that resolve (chunk 0). -/
def ok_L16387_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨12, 1⟩, line := 3, tgt := { art := ⟨3, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨12, 1⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨17, 1⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨29, 0⟩, line := 13, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨29, 0⟩, line := 20, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨29, 0⟩, line := 33, tgt := { art := ⟨17, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 41, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L16387_0_resolve : allResolve L16387.act ok_L16387_0 = true := by decide +kernel

end UaLaw.Refs.L16387
