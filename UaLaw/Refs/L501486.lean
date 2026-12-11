import UaLaw.Acts.L501486

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про реабілітацію у сфері охорони здоров'я". -/
namespace UaLaw.Refs.L501486
open UaLaw

/-- References from L501486 to L501486 that resolve (chunk 0). -/
def ok_L501486_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 12, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L501486_0_resolve : allResolve L501486.act ok_L501486_0 = true := by decide +kernel

end UaLaw.Refs.L501486
