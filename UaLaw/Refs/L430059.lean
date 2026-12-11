import UaLaw.Acts.L430059

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про здійснення правосуддя та кримінального провадження у зв'язку з проведенням антитерористичної операції". -/
namespace UaLaw.Refs.L430059
open UaLaw

/-- References from L430059 to L430059 that resolve (chunk 0). -/
def ok_L430059_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 11, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 11, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L430059_0_resolve : allResolve L430059.act ok_L430059_0 = true := by decide +kernel

end UaLaw.Refs.L430059
