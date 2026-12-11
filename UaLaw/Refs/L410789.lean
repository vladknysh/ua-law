import UaLaw.Acts.L410789
import UaLaw.Acts.L23178

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості провадження інвестиційної діяльності на території Автономної Республіки Крим". -/
namespace UaLaw.Refs.L410789
open UaLaw

/-- References from L410789 to L23178 that provably fail, each with its fault. -/
def broken_L23178 : List (Ref × Fault) := [
  ({ src := ⟨5, 0⟩, line := 16, tgt := { art := ⟨12, 2⟩, part := ⟨2, 0⟩ } }, .articleRepealed)
]

theorem broken_L23178_fail : allFail L23178.act broken_L23178 = true := by decide +kernel

end UaLaw.Refs.L410789
