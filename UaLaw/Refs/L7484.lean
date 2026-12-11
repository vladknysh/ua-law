import UaLaw.Acts.L7484

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про професійних творчих працівників та творчі спілки". -/
namespace UaLaw.Refs.L7484
open UaLaw

/-- References from L7484 to L7484 that resolve (chunk 0). -/
def ok_L7484_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L7484_0_resolve : allResolve L7484.act ok_L7484_0 = true := by decide +kernel

end UaLaw.Refs.L7484
