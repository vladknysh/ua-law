import UaLaw.Acts.L388169

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну підтримку розвитку індустрії програмної продукції". -/
namespace UaLaw.Refs.L388169
open UaLaw

/-- References from L388169 to L388169 that resolve (chunk 0). -/
def ok_L388169_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L388169_0_resolve : allResolve L388169.act ok_L388169_0 = true := by decide +kernel

end UaLaw.Refs.L388169
