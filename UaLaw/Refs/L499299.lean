import UaLaw.Acts.L499299

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про безпеку та якість донорської крові та компонентів крові". -/
namespace UaLaw.Refs.L499299
open UaLaw

/-- References from L499299 to L499299 that resolve (chunk 0). -/
def ok_L499299_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 7, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 7, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 7, tgt := { art := ⟨22, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 8, tgt := { art := ⟨22, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 8, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 8, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 8, tgt := { art := ⟨22, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 8, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 5, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 4, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L499299_0_resolve : allResolve L499299.act ok_L499299_0 = true := by decide +kernel

end UaLaw.Refs.L499299
