import UaLaw.Acts.L494731

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про національну інфраструктуру геопросторових даних". -/
namespace UaLaw.Refs.L494731
open UaLaw

/-- References from L494731 to L494731 that resolve (chunk 0). -/
def ok_L494731_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L494731_0_resolve : allResolve L494731.act ok_L494731_0 = true := by decide +kernel

end UaLaw.Refs.L494731
