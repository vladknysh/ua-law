import UaLaw.Acts.L346888
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про правовий режим земель охоронних зон об'єктів магістральних трубопроводів". -/
namespace UaLaw.Refs.L346888
open UaLaw

/-- References from L346888 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨4, 1⟩, line := 3, tgt := { art := ⟨17, 2⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L346888
