import UaLaw.Acts.L119242

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про рибу, інші водні живі ресурси та харчову продукцію з них". -/
namespace UaLaw.Refs.L119242
open UaLaw

/-- References from L119242 to L119242 that resolve (chunk 0). -/
def ok_L119242_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩ } }
]

theorem ok_L119242_0_resolve : allResolve L119242.act ok_L119242_0 = true := by decide +kernel

end UaLaw.Refs.L119242
