import UaLaw.Acts.L8983
import UaLaw.Acts.KpN

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 1997 рік". -/
namespace UaLaw.Refs.L8983
open UaLaw

/-- References from L8983 to KpN that provably fail, each with its fault. -/
def broken_KpN : List (Ref × Fault) := [
  ({ src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨31, 0⟩, point := some ⟨3, 0⟩ } }, .noPoint),
  ({ src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨31, 0⟩, point := some ⟨4, 0⟩ } }, .noPoint)
]

theorem broken_KpN_fail : allFail KpN.act broken_KpN = true := by decide +kernel

/-- References from L8983 to L8983 that resolve (chunk 0). -/
def ok_L8983_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨10, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨30, 0⟩, line := 4, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L8983_0_resolve : allResolve L8983.act ok_L8983_0 = true := by decide +kernel

end UaLaw.Refs.L8983
