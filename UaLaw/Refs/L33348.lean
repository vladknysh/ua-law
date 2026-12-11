import UaLaw.Acts.L33348

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про металобрухт". -/
namespace UaLaw.Refs.L33348
open UaLaw

/-- References from L33348 to L33348 that resolve (chunk 0). -/
def ok_L33348_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L33348_0_resolve : allResolve L33348.act ok_L33348_0 = true := by decide +kernel

end UaLaw.Refs.L33348
