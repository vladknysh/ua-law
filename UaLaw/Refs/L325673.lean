import UaLaw.Acts.L325673
import UaLaw.Acts.SK
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державну програму економічного і соціального розвитку України на 2010 рік". -/
namespace UaLaw.Refs.L325673
open UaLaw

/-- References from L325673 to SK that resolve (chunk 0). -/
def ok_SK_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 22, tgt := { art := ⟨219, 0⟩ } },
  { src := ⟨1, 0⟩, line := 22, tgt := { art := ⟨211, 0⟩ } }
]

theorem ok_SK_0_resolve : allResolve SK.act ok_SK_0 = true := by decide +kernel

/-- References from L325673 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 92, tgt := { art := ⟨46, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L325673
