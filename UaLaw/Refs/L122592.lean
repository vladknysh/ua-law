import UaLaw.Acts.L122592
import UaLaw.Acts.L23139

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державну прикордонну службу України". -/
namespace UaLaw.Refs.L122592
open UaLaw

/-- References from L122592 to L23139 that resolve (chunk 0). -/
def ok_L23139_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 15, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L23139_0_resolve : allResolve L23139.act ok_L23139_0 = true := by decide +kernel

/-- References from L122592 to L122592 that resolve (chunk 0). -/
def ok_L122592_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 19, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 4⟩, line := 18, tgt := { art := ⟨21, 4⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨21, 5⟩, line := 18, tgt := { art := ⟨21, 5⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L122592_0_resolve : allResolve L122592.act ok_L122592_0 = true := by decide +kernel

end UaLaw.Refs.L122592
