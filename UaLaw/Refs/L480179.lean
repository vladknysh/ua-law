import UaLaw.Acts.L480179

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про прилеглу зону України". -/
namespace UaLaw.Refs.L480179
open UaLaw

/-- References from L480179 to L480179 that resolve (chunk 0). -/
def ok_L480179_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 11, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 11, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 11, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L480179_0_resolve : allResolve L480179.act ok_L480179_0 = true := by decide +kernel

end UaLaw.Refs.L480179
