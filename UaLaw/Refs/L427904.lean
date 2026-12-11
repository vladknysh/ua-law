import UaLaw.Acts.L427904
import UaLaw.Acts.L516490

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про метрологію та метрологічну діяльність". -/
namespace UaLaw.Refs.L427904
open UaLaw

/-- References from L427904 to L427904 that resolve (chunk 0). -/
def ok_L427904_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 67, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 70, tgt := { art := ⟨18, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨18, 0⟩, line := 74, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 74, tgt := { art := ⟨18, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨18, 0⟩, line := 74, tgt := { art := ⟨18, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨18, 0⟩, line := 75, tgt := { art := ⟨18, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨18, 0⟩, line := 95, tgt := { art := ⟨17, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨28, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L427904_0_resolve : allResolve L427904.act ok_L427904_0 = true := by decide +kernel

/-- References from L427904 to L516490 that resolve (chunk 0). -/
def ok_L516490_0 : List Ref := [
  { src := ⟨18, 0⟩, line := 105, tgt := { art := ⟨45, 0⟩ } }
]

theorem ok_L516490_0_resolve : allResolve L516490.act ok_L516490_0 = true := by decide +kernel

end UaLaw.Refs.L427904
