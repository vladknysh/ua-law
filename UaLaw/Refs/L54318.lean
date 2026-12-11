import UaLaw.Acts.L54318
import UaLaw.Acts.LK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 2000 рік". -/
namespace UaLaw.Refs.L54318
open UaLaw

/-- References from L54318 to L54318 that resolve (chunk 0). -/
def ok_L54318_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 28, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨5, 0⟩, line := 29, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨5, 0⟩, line := 34, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨29, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨29, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨29, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨29, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨29, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨38, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨38, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨40, 0⟩, line := 3, tgt := { art := ⟨25, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 6, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨41, 0⟩, line := 11, tgt := { art := ⟨42, 0⟩ } },
  { src := ⟨60, 0⟩, line := 5, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨60, 0⟩, line := 5, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨60, 0⟩, line := 6, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L54318_0_resolve : allResolve L54318.act ok_L54318_0 = true := by decide +kernel

/-- References from L54318 to L54318 that provably fail, each with its fault. -/
def broken_L54318 : List (Ref × Fault) := [
  ({ src := ⟨55, 0⟩, line := 4, tgt := { art := ⟨32, 0⟩ } }, .noArticle)
]

theorem broken_L54318_fail : allFail L54318.act broken_L54318 = true := by decide +kernel

/-- References from L54318 to LK that provably fail, each with its fault. -/
def broken_LK : List (Ref × Fault) := [
  ({ src := ⟨16, 0⟩, line := 5, tgt := { art := ⟨90, 0⟩, part := ⟨3, 0⟩ } }, .noPart)
]

theorem broken_LK_fail : allFail LK.act broken_LK = true := by decide +kernel

end UaLaw.Refs.L54318
