import UaLaw.Acts.L127978
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про охорону земель". -/
namespace UaLaw.Refs.L127978
open UaLaw

/-- References from L127978 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨18, 2⟩, line := 3, tgt := { art := ⟨17, 2⟩ } },
  { src := ⟨51, 0⟩, line := 14, tgt := { art := ⟨122, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L127978
