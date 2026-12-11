import UaLaw.Acts.L93262

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про введення мораторію на примусову реалізацію майна". -/
namespace UaLaw.Refs.L93262
open UaLaw

/-- References from L93262 to L93262 that resolve (chunk 0). -/
def ok_L93262_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L93262_0_resolve : allResolve L93262.act ok_L93262_0 = true := by decide +kernel

end UaLaw.Refs.L93262
