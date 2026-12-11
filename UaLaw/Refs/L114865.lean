import UaLaw.Acts.L114865

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Товариство Червоного Хреста України". -/
namespace UaLaw.Refs.L114865
open UaLaw

/-- References from L114865 to L114865 that resolve (chunk 0). -/
def ok_L114865_0 : List Ref := [
  { src := ⟨36, 0⟩, line := 3, tgt := { art := ⟨28, 0⟩ } }
]

theorem ok_L114865_0_resolve : allResolve L114865.act ok_L114865_0 = true := by decide +kernel

end UaLaw.Refs.L114865
