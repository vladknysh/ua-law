import UaLaw.Acts.L476372

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про правовий статус осіб, зниклих безвісти за особливих обставин". -/
namespace UaLaw.Refs.L476372
open UaLaw

/-- References from L476372 to L476372 that resolve (chunk 0). -/
def ok_L476372_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L476372_0_resolve : allResolve L476372.act ok_L476372_0 = true := by decide +kernel

end UaLaw.Refs.L476372
