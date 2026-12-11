import UaLaw.Acts.L43757

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про правовий режим майна у Збройних Силах України". -/
namespace UaLaw.Refs.L43757
open UaLaw

/-- References from L43757 to L43757 that resolve (chunk 0). -/
def ok_L43757_0 : List Ref := [
  { src := ⟨3, 1⟩, line := 4, tgt := { art := ⟨6, 1⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨4, 0⟩, line := 23, tgt := { art := ⟨4, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L43757_0_resolve : allResolve L43757.act ok_L43757_0 = true := by decide +kernel

end UaLaw.Refs.L43757
