import UaLaw.Acts.L517157

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про засади державної антикорупційної політики на 2021-2025 роки". -/
namespace UaLaw.Refs.L517157
open UaLaw

/-- References from L517157 to L517157 that provably fail, each with its fault. -/
def broken_L517157 : List (Ref × Fault) := [
  ({ src := ⟨18, 3⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } }, .noArticle)
]

theorem broken_L517157_fail : allFail L517157.act broken_L517157 = true := by decide +kernel

end UaLaw.Refs.L517157
