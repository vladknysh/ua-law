import UaLaw.Acts.L18515

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про відповідальність за правопорушення у сфері містобудівної діяльності". -/
namespace UaLaw.Refs.L18515
open UaLaw

/-- References from L18515 to L18515 that resolve (chunk 0). -/
def ok_L18515_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 53, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 53, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 53, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 53, tgt := { art := ⟨2, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 53, tgt := { art := ⟨2, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 53, tgt := { art := ⟨2, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨2, 0⟩, line := 53, tgt := { art := ⟨2, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨2, 0⟩, line := 53, tgt := { art := ⟨2, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L18515_0_resolve : allResolve L18515.act ok_L18515_0 = true := by decide +kernel

end UaLaw.Refs.L18515
