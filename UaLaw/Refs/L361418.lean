import UaLaw.Acts.L361418
import UaLaw.Acts.BK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про пріоритетні напрями інноваційної діяльності в Україні". -/
namespace UaLaw.Refs.L361418
open UaLaw

/-- References from L361418 to BK that resolve (chunk 0). -/
def ok_BK_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨105, 0⟩ } }
]

theorem ok_BK_0_resolve : allResolve BK.act ok_BK_0 = true := by decide +kernel

end UaLaw.Refs.L361418
