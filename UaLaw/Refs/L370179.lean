import UaLaw.Acts.L370179
import UaLaw.Acts.BK
import UaLaw.Acts.L177797
import UaLaw.Acts.L151977

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 2012 рік". -/
namespace UaLaw.Refs.L370179
open UaLaw

/-- References from L370179 to BK that resolve (chunk 0). -/
def ok_BK_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨64, 1⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨66, 0⟩ } }
]

theorem ok_BK_0_resolve : allResolve BK.act ok_BK_0 = true := by decide +kernel

/-- References from L370179 to BK that provably fail, each with its fault. -/
def broken_BK : List (Ref × Fault) := [
  ({ src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨69, 0⟩, part := ⟨1, 0⟩ } }, .articleRepealed),
  ({ src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨69, 0⟩, part := ⟨2, 0⟩ } }, .articleRepealed)
]

theorem broken_BK_fail : allFail BK.act broken_BK = true := by decide +kernel

/-- References from L370179 to L370179 that resolve (chunk 0). -/
def ok_L370179_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, point := some ⟨29, 0⟩ } },
  { src := ⟨4, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, point := some ⟨39, 0⟩ } },
  { src := ⟨4, 0⟩, line := 33, tgt := { art := ⟨4, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨4, 0⟩, line := 40, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨4, 0⟩, line := 42, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨4, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨9, 0⟩, line := 13, tgt := { art := ⟨4, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨9, 0⟩, line := 14, tgt := { art := ⟨4, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨9, 0⟩, line := 15, tgt := { art := ⟨4, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨9, 0⟩, line := 16, tgt := { art := ⟨4, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨9, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, point := some ⟨29, 0⟩ } },
  { src := ⟨9, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨9, 0⟩, line := 18, tgt := { art := ⟨4, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨9, 0⟩, line := 18, tgt := { art := ⟨4, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨9, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨9, 0⟩, line := 20, tgt := { art := ⟨4, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨9, 0⟩, line := 21, tgt := { art := ⟨7, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 21, tgt := { art := ⟨4, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨9, 0⟩, line := 21, tgt := { art := ⟨8, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨9, 0⟩, line := 22, tgt := { art := ⟨4, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨9, 0⟩, line := 23, tgt := { art := ⟨4, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨9, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨9, 0⟩, line := 25, tgt := { art := ⟨4, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨9, 0⟩, line := 26, tgt := { art := ⟨4, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨9, 0⟩, line := 27, tgt := { art := ⟨4, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨9, 0⟩, line := 28, tgt := { art := ⟨4, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨9, 0⟩, line := 29, tgt := { art := ⟨4, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨9, 0⟩, line := 30, tgt := { art := ⟨4, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨9, 0⟩, line := 31, tgt := { art := ⟨4, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨9, 0⟩, line := 31, tgt := { art := ⟨7, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 32, tgt := { art := ⟨4, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨9, 0⟩, line := 33, tgt := { art := ⟨4, 0⟩, point := some ⟨27, 0⟩ } },
  { src := ⟨9, 0⟩, line := 33, tgt := { art := ⟨4, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨9, 0⟩, line := 34, tgt := { art := ⟨4, 0⟩, point := some ⟨27, 0⟩ } },
  { src := ⟨9, 0⟩, line := 34, tgt := { art := ⟨4, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨9, 0⟩, line := 35, tgt := { art := ⟨4, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨9, 0⟩, line := 36, tgt := { art := ⟨4, 0⟩, point := some ⟨31, 0⟩ } },
  { src := ⟨9, 0⟩, line := 37, tgt := { art := ⟨4, 0⟩, point := some ⟨32, 0⟩ } },
  { src := ⟨9, 0⟩, line := 38, tgt := { art := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 39, tgt := { art := ⟨8, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 41, tgt := { art := ⟨8, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 42, tgt := { art := ⟨8, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨8, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨8, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 44, tgt := { art := ⟨8, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 45, tgt := { art := ⟨8, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 46, tgt := { art := ⟨7, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 46, tgt := { art := ⟨8, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 47, tgt := { art := ⟨8, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 48, tgt := { art := ⟨8, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨9, 0⟩, line := 49, tgt := { art := ⟨8, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨9, 0⟩, line := 50, tgt := { art := ⟨4, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨9, 0⟩, line := 51, tgt := { art := ⟨7, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 52, tgt := { art := ⟨4, 0⟩, point := some ⟨34, 0⟩ } },
  { src := ⟨9, 0⟩, line := 52, tgt := { art := ⟨4, 0⟩, point := some ⟨35, 0⟩ } },
  { src := ⟨9, 0⟩, line := 52, tgt := { art := ⟨4, 0⟩, point := some ⟨36, 0⟩ } },
  { src := ⟨9, 0⟩, line := 52, tgt := { art := ⟨4, 0⟩, point := some ⟨37, 0⟩ } },
  { src := ⟨9, 0⟩, line := 52, tgt := { art := ⟨4, 0⟩, point := some ⟨38, 0⟩ } },
  { src := ⟨9, 0⟩, line := 52, tgt := { art := ⟨4, 0⟩, point := some ⟨39, 0⟩ } },
  { src := ⟨9, 0⟩, line := 52, tgt := { art := ⟨4, 0⟩, point := some ⟨40, 0⟩ } },
  { src := ⟨9, 0⟩, line := 52, tgt := { art := ⟨8, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, point := some ⟨48, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩, point := some ⟨7, 0⟩ } }
]

theorem ok_L370179_0_resolve : allResolve L370179.act ok_L370179_0 = true := by decide +kernel

/-- References from L370179 to L177797 that resolve (chunk 0). -/
def ok_L177797_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 40, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨4, 0⟩, line := 42, tgt := { art := ⟨10, 0⟩ } }
]

theorem ok_L177797_0_resolve : allResolve L177797.act ok_L177797_0 = true := by decide +kernel

/-- References from L370179 to L151977 that resolve (chunk 0). -/
def ok_L151977_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 21, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L151977_0_resolve : allResolve L151977.act ok_L151977_0 = true := by decide +kernel

end UaLaw.Refs.L370179
