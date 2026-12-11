import UaLaw.Acts.L97059
import UaLaw.Acts.L23259

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Червону книгу України". -/
namespace UaLaw.Refs.L97059
open UaLaw

/-- References from L97059 to L23259 that resolve (chunk 0). -/
def ok_L23259_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨42, 0⟩ } }
]

theorem ok_L23259_0_resolve : allResolve L23259.act ok_L23259_0 = true := by decide +kernel

end UaLaw.Refs.L97059
