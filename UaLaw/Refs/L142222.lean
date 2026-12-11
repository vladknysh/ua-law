import UaLaw.Acts.L142222
import UaLaw.Acts.L75648

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про врегулювання заборгованості за вкладами фізичних осіб - вкладників Комерційного акціонерного банку "Слов'янський"". -/
namespace UaLaw.Refs.L142222
open UaLaw

/-- References from L142222 to L75648 that provably fail, each with its fault. -/
def broken_L75648 : List (Ref × Fault) := [
  ({ src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨96, 0⟩ } }, .noArticle)
]

theorem broken_L75648_fail : allFail L75648.act broken_L75648 = true := by decide +kernel

end UaLaw.Refs.L142222
