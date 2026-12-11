import UaLaw.Acts.L17623

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про наукову і науково-технічну експертизу". -/
namespace UaLaw.Refs.L17623
open UaLaw

/-- References from L17623 to L17623 that resolve (chunk 0). -/
def ok_L17623_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L17623_0_resolve : allResolve L17623.act ok_L17623_0 = true := by decide +kernel

end UaLaw.Refs.L17623
