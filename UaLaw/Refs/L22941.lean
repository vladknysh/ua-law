import UaLaw.Acts.L22941
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про колективне сільськогосподарське підприємство". -/
namespace UaLaw.Refs.L22941
open UaLaw

/-- References from L22941 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨84, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L22941
