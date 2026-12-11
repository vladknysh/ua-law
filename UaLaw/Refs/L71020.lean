import UaLaw.Acts.L71020

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про курорти". -/
namespace UaLaw.Refs.L71020
open UaLaw

/-- References from L71020 to L71020 that resolve (chunk 0). -/
def ok_L71020_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L71020_0_resolve : allResolve L71020.act ok_L71020_0 = true := by decide +kernel

end UaLaw.Refs.L71020
