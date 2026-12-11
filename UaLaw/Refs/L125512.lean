import UaLaw.Acts.L125512
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особисте селянське господарство". -/
namespace UaLaw.Refs.L125512
open UaLaw

/-- References from L125512 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨121, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L125512
