import UaLaw.Acts.L536419

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про міжнародне територіальне співробітництво України". -/
namespace UaLaw.Refs.L536419
open UaLaw

/-- References from L536419 to L536419 that resolve (chunk 0). -/
def ok_L536419_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 11, tgt := { art := ⟨13, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 34, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 35, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 39, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L536419_0_resolve : allResolve L536419.act ok_L536419_0 = true := by decide +kernel

end UaLaw.Refs.L536419
