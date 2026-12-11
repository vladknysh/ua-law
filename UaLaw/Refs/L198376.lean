import UaLaw.Acts.L198376
import UaLaw.Acts.L445864

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державну службу спеціального зв'язку та захисту інформації України". -/
namespace UaLaw.Refs.L198376
open UaLaw

/-- References from L198376 to L198376 that resolve (chunk 0). -/
def ok_L198376_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 8, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L198376_0_resolve : allResolve L198376.act ok_L198376_0 = true := by decide +kernel

/-- References from L198376 to L445864 that resolve (chunk 0). -/
def ok_L445864_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨46, 0⟩ } }
]

theorem ok_L445864_0_resolve : allResolve L445864.act ok_L445864_0 = true := by decide +kernel

end UaLaw.Refs.L198376
