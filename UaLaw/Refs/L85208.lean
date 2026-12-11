import UaLaw.Acts.L85208

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про соціальну роботу з сім'ями, дітьми та молоддю". -/
namespace UaLaw.Refs.L85208
open UaLaw

/-- References from L85208 to L85208 that resolve (chunk 0). -/
def ok_L85208_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩ } }
]

theorem ok_L85208_0_resolve : allResolve L85208.act ok_L85208_0 = true := by decide +kernel

end UaLaw.Refs.L85208
