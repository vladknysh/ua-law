import UaLaw.Acts.L22243

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про охорону атмосферного повітря". -/
namespace UaLaw.Refs.L22243
open UaLaw

/-- References from L22243 to L22243 that resolve (chunk 0). -/
def ok_L22243_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 16, tgt := { art := ⟨11, 0⟩, part := ⟨19, 0⟩ } }
]

theorem ok_L22243_0_resolve : allResolve L22243.act ok_L22243_0 = true := by decide +kernel

end UaLaw.Refs.L22243
