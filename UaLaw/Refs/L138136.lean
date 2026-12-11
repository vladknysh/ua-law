import UaLaw.Acts.L138136
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про оцінку земель". -/
namespace UaLaw.Refs.L138136
open UaLaw

/-- References from L138136 to L138136 that resolve (chunk 0). -/
def ok_L138136_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨13, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L138136_0_resolve : allResolve L138136.act ok_L138136_0 = true := by decide +kernel

/-- References from L138136 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨11, 1⟩, line := 3, tgt := { art := ⟨17, 2⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L138136
