import UaLaw.Acts.L151978

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про молоко та молочні продукти". -/
namespace UaLaw.Refs.L151978
open UaLaw

/-- References from L151978 to L151978 that resolve (chunk 0). -/
def ok_L151978_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 17, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L151978_0_resolve : allResolve L151978.act ok_L151978_0 = true := by decide +kernel

end UaLaw.Refs.L151978
