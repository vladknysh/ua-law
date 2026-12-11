import UaLaw.Acts.L48664

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про заходи щодо державної підтримки суднобудівної промисловості в Україні". -/
namespace UaLaw.Refs.L48664
open UaLaw

/-- References from L48664 to L48664 that provably fail, each with its fault. -/
def broken_L48664 : List (Ref × Fault) := [
  ({ src := ⟨2, 1⟩, line := 4, tgt := { art := ⟨1, 0⟩ } }, .articleRepealed)
]

theorem broken_L48664_fail : allFail L48664.act broken_L48664 = true := by decide +kernel

end UaLaw.Refs.L48664
