import UaLaw.Acts.L536454

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про застосування англійської мови в Україні". -/
namespace UaLaw.Refs.L536454
open UaLaw

/-- References from L536454 to L536454 that resolve (chunk 0). -/
def ok_L536454_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 16, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 16, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 9, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 9, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L536454_0_resolve : allResolve L536454.act ok_L536454_0 = true := by decide +kernel

end UaLaw.Refs.L536454
