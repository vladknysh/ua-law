import UaLaw.Acts.L65020

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про позашкільну освіту". -/
namespace UaLaw.Refs.L65020
open UaLaw

/-- References from L65020 to L65020 that resolve (chunk 0). -/
def ok_L65020_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 19, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L65020_0_resolve : allResolve L65020.act ok_L65020_0 = true := by decide +kernel

end UaLaw.Refs.L65020
