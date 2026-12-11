import UaLaw.Acts.L176291

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про теплопостачання". -/
namespace UaLaw.Refs.L176291
open UaLaw

/-- References from L176291 to L176291 that resolve (chunk 0). -/
def ok_L176291_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 9, tgt := { art := ⟨19, 1⟩ } },
  { src := ⟨28, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨31, 0⟩, line := 33, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L176291_0_resolve : allResolve L176291.act ok_L176291_0 = true := by decide +kernel

end UaLaw.Refs.L176291
