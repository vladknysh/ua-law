import UaLaw.Acts.L442579

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про засудження комуністичного та націонал-соціалістичного (нацистського) тоталітарних режимів в Україні та заборону пропаганди їхньої символіки". -/
namespace UaLaw.Refs.L442579
open UaLaw

/-- References from L442579 to L442579 that resolve (chunk 0). -/
def ok_L442579_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L442579_0_resolve : allResolve L442579.act ok_L442579_0 = true := by decide +kernel

end UaLaw.Refs.L442579
