import UaLaw.Acts.L549776

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Єдину інформаційну систему соціальної сфери". -/
namespace UaLaw.Refs.L549776
open UaLaw

/-- References from L549776 to L549776 that resolve (chunk 0). -/
def ok_L549776_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 26, tgt := { art := ⟨7, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 11, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨24, 0⟩, line := 10, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L549776_0_resolve : allResolve L549776.act ok_L549776_0 = true := by decide +kernel

end UaLaw.Refs.L549776
