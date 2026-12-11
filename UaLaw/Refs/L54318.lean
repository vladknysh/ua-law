import UaLaw.Acts.L54318
import UaLaw.Acts.L325
import UaLaw.Acts.L23176
import UaLaw.Acts.L34449
import UaLaw.Acts.L28160
import UaLaw.Acts.L41801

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
  { src := ⟨55, 0⟩, line := 4, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨60, 0⟩, line := 5, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨60, 0⟩, line := 5, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨60, 0⟩, line := 6, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L54318_0_resolve : allResolve L54318.act ok_L54318_0 = true := by decide +kernel

/-- References from L54318 to L325 that resolve (chunk 0). -/
def ok_L325_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 6, tgt := { art := ⟨19, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L325_0_resolve : allResolve L325.act ok_L325_0 = true := by decide +kernel

/-- References from L54318 to L23176 that provably fail, each with its fault. -/
def broken_L23176 : List (Ref × Fault) := [
  ({ src := ⟨16, 0⟩, line := 8, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } }, .partRepealed)
]

theorem broken_L23176_fail : allFail L23176.act broken_L23176 = true := by decide +kernel

/-- References from L54318 to L34449 that resolve (chunk 0). -/
def ok_L34449_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L34449_0_resolve : allResolve L34449.act ok_L34449_0 = true := by decide +kernel

/-- References from L54318 to L28160 that resolve (chunk 0). -/
def ok_L28160_0 : List Ref := [
  { src := ⟨31, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L28160_0_resolve : allResolve L28160.act ok_L28160_0 = true := by decide +kernel

/-- References from L54318 to L41801 that resolve (chunk 0). -/
def ok_L41801_0 : List Ref := [
  { src := ⟨34, 0⟩, line := 3, tgt := { art := ⟨44, 0⟩ } }
]

theorem ok_L41801_0_resolve : allResolve L41801.act ok_L41801_0 = true := by decide +kernel

end UaLaw.Refs.L54318
