import UaLaw.Acts.L23178
import UaLaw.Acts.L382986

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про інвестиційну діяльність". -/
namespace UaLaw.Refs.L23178
open UaLaw

/-- References from L23178 to L23178 that resolve (chunk 0). -/
def ok_L23178_0 : List Ref := [
  { src := ⟨12, 1⟩, line := 13, tgt := { art := ⟨15, 0⟩ } }
]

theorem ok_L23178_0_resolve : allResolve L23178.act ok_L23178_0 = true := by decide +kernel

/-- References from L23178 to L382986 that resolve (chunk 0). -/
def ok_L382986_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩ } }
]

theorem ok_L382986_0_resolve : allResolve L382986.act ok_L382986_0 = true := by decide +kernel

end UaLaw.Refs.L23178
