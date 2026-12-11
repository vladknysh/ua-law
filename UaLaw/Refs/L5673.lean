import UaLaw.Acts.L5673

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про кінематографію". -/
namespace UaLaw.Refs.L5673
open UaLaw

/-- References from L5673 to L5673 that resolve (chunk 0). -/
def ok_L5673_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 75, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨10, 1⟩, line := 48, tgt := { art := ⟨10, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 1⟩, line := 48, tgt := { art := ⟨10, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 1⟩, line := 48, tgt := { art := ⟨10, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 1⟩, line := 49, tgt := { art := ⟨10, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 1⟩, line := 49, tgt := { art := ⟨10, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 1⟩, line := 50, tgt := { art := ⟨10, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 1⟩, line := 50, tgt := { art := ⟨10, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 1⟩, line := 51, tgt := { art := ⟨10, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 1⟩, line := 52, tgt := { art := ⟨10, 1⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 32, tgt := { art := ⟨15, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 32, tgt := { art := ⟨15, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 32, tgt := { art := ⟨15, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 35, tgt := { art := ⟨15, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨15, 1⟩, line := 4, tgt := { art := ⟨15, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 1⟩, line := 11, tgt := { art := ⟨15, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 1⟩, line := 12, tgt := { art := ⟨15, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨15, 1⟩ } }
]

theorem ok_L5673_0_resolve : allResolve L5673.act ok_L5673_0 = true := by decide +kernel

end UaLaw.Refs.L5673
