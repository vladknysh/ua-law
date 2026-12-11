import UaLaw.Acts.L514111

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про забезпечення участі цивільних осіб у захисті України". -/
namespace UaLaw.Refs.L514111
open UaLaw

/-- References from L514111 to L514111 that resolve (chunk 0). -/
def ok_L514111_0 : List Ref := [
  { src := ⟨1, 2⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨1, 2⟩, line := 4, tgt := { art := ⟨1, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 12, tgt := { art := ⟨3, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨1, 1⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L514111_0_resolve : allResolve L514111.act ok_L514111_0 = true := by decide +kernel

end UaLaw.Refs.L514111
