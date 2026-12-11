import UaLaw.Acts.L451382

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про систему іномовлення України". -/
namespace UaLaw.Refs.L451382
open UaLaw

/-- References from L451382 to L451382 that resolve (chunk 0). -/
def ok_L451382_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 8, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L451382_0_resolve : allResolve L451382.act ok_L451382_0 = true := by decide +kernel

end UaLaw.Refs.L451382
