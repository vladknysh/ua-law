import UaLaw.Acts.L17594

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про статус гірських населених пунктів в Україні". -/
namespace UaLaw.Refs.L17594
open UaLaw

/-- References from L17594 to L17594 that resolve (chunk 0). -/
def ok_L17594_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L17594_0_resolve : allResolve L17594.act ok_L17594_0 = true := by decide +kernel

end UaLaw.Refs.L17594
