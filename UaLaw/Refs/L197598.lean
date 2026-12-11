import UaLaw.Acts.L197598

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Дисциплінарний статут органів внутрішніх справ України". -/
namespace UaLaw.Refs.L197598
open UaLaw

/-- References from L197598 to L197598 that resolve (chunk 0). -/
def ok_L197598_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 16, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L197598_0_resolve : allResolve L197598.act ok_L197598_0 = true := by decide +kernel

end UaLaw.Refs.L197598
