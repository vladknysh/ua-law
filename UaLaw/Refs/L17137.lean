import UaLaw.Acts.L17137
import UaLaw.Acts.KpN
import UaLaw.Acts.L23329

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 1995 рік". -/
namespace UaLaw.Refs.L17137
open UaLaw

/-- References from L17137 to KpN that provably fail, each with its fault. -/
def broken_KpN : List (Ref × Fault) := [
  ({ src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨31, 0⟩, point := some ⟨3, 0⟩ } }, .noPoint),
  ({ src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨31, 0⟩, point := some ⟨4, 0⟩ } }, .noPoint)
]

theorem broken_KpN_fail : allFail KpN.act broken_KpN = true := by decide +kernel

/-- References from L17137 to L17137 that resolve (chunk 0). -/
def ok_L17137_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L17137_0_resolve : allResolve L17137.act ok_L17137_0 = true := by decide +kernel

/-- References from L17137 to L23329 that provably fail, each with its fault. -/
def broken_L23329 : List (Ref × Fault) := [
  ({ src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩ } }, .articleRepealed)
]

theorem broken_L23329_fail : allFail L23329.act broken_L23329 = true := by decide +kernel

end UaLaw.Refs.L17137
