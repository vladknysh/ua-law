import UaLaw.Acts.L386259

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про засади запобігання та протидії дискримінації в Україні". -/
namespace UaLaw.Refs.L386259
open UaLaw

/-- References from L386259 to L386259 that resolve (chunk 0). -/
def ok_L386259_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L386259_0_resolve : allResolve L386259.act ok_L386259_0 = true := by decide +kernel

end UaLaw.Refs.L386259
