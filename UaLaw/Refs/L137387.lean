import UaLaw.Acts.L137387
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про використання земель оборони". -/
namespace UaLaw.Refs.L137387
open UaLaw

/-- References from L137387 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨5, 1⟩, line := 3, tgt := { art := ⟨17, 2⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L137387
