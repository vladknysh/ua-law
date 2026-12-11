import UaLaw.Acts.L22553

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про приватизацію державного житлового фонду". -/
namespace UaLaw.Refs.L22553
open UaLaw

/-- References from L22553 to L22553 that resolve (chunk 0). -/
def ok_L22553_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L22553_0_resolve : allResolve L22553.act ok_L22553_0 = true := by decide +kernel

end UaLaw.Refs.L22553
