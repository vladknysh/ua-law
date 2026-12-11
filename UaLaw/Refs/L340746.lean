import UaLaw.Acts.L340746
import UaLaw.Acts.BK
import UaLaw.Acts.L151977
import UaLaw.Acts.L63708
import UaLaw.Acts.L75648
import UaLaw.Acts.L161257
import UaLaw.Acts.L22774

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 2011 рік". -/
namespace UaLaw.Refs.L340746
open UaLaw

/-- References from L340746 to BK that resolve (chunk 0). -/
def ok_BK_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨64, 1⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨66, 0⟩ } }
]

theorem ok_BK_0_resolve : allResolve BK.act ok_BK_0 = true := by decide +kernel

/-- References from L340746 to BK that provably fail, each with its fault. -/
def broken_BK : List (Ref × Fault) := [
  ({ src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨69, 0⟩, part := ⟨1, 0⟩ } }, .articleRepealed),
  ({ src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨69, 0⟩, part := ⟨2, 0⟩ } }, .articleRepealed)
]

theorem broken_BK_fail : allFail BK.act broken_BK = true := by decide +kernel

/-- References from L340746 to L340746 that resolve (chunk 0). -/
def ok_L340746_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 18, tgt := { art := ⟨4, 0⟩, point := some ⟨36, 0⟩ } },
  { src := ⟨4, 0⟩, line := 38, tgt := { art := ⟨4, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, point := some ⟨27, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, point := some ⟨27, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨14, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨14, 0⟩, line := 12, tgt := { art := ⟨4, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨4, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨4, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 15, tgt := { art := ⟨4, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨4, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨14, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨14, 0⟩, line := 18, tgt := { art := ⟨4, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨14, 0⟩, line := 18, tgt := { art := ⟨4, 0⟩, point := some ⟨36, 0⟩ } },
  { src := ⟨14, 0⟩, line := 18, tgt := { art := ⟨4, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨14, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨14, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨14, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨14, 0⟩, line := 20, tgt := { art := ⟨4, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨14, 0⟩, line := 21, tgt := { art := ⟨4, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨14, 0⟩, line := 22, tgt := { art := ⟨4, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨14, 0⟩, line := 23, tgt := { art := ⟨10, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 23, tgt := { art := ⟨4, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨14, 0⟩, line := 23, tgt := { art := ⟨13, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨14, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨14, 0⟩, line := 25, tgt := { art := ⟨4, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨14, 0⟩, line := 26, tgt := { art := ⟨4, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨14, 0⟩, line := 27, tgt := { art := ⟨4, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨14, 0⟩, line := 28, tgt := { art := ⟨4, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨14, 0⟩, line := 29, tgt := { art := ⟨4, 0⟩, point := some ⟨29, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨4, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨14, 0⟩, line := 31, tgt := { art := ⟨4, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨14, 0⟩, line := 32, tgt := { art := ⟨4, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨14, 0⟩, line := 33, tgt := { art := ⟨4, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨14, 0⟩, line := 34, tgt := { art := ⟨4, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨14, 0⟩, line := 35, tgt := { art := ⟨4, 0⟩, point := some ⟨31, 0⟩ } },
  { src := ⟨14, 0⟩, line := 35, tgt := { art := ⟨10, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 36, tgt := { art := ⟨4, 0⟩, point := some ⟨31, 0⟩ } },
  { src := ⟨14, 0⟩, line := 37, tgt := { art := ⟨4, 0⟩, point := some ⟨32, 0⟩ } },
  { src := ⟨14, 0⟩, line := 38, tgt := { art := ⟨4, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨14, 0⟩, line := 39, tgt := { art := ⟨4, 0⟩, point := some ⟨34, 0⟩ } },
  { src := ⟨14, 0⟩, line := 39, tgt := { art := ⟨4, 0⟩, point := some ⟨35, 0⟩ } },
  { src := ⟨14, 0⟩, line := 39, tgt := { art := ⟨4, 0⟩, point := some ⟨42, 0⟩ } },
  { src := ⟨14, 0⟩, line := 40, tgt := { art := ⟨4, 0⟩, point := some ⟨34, 0⟩ } },
  { src := ⟨14, 0⟩, line := 40, tgt := { art := ⟨4, 0⟩, point := some ⟨35, 0⟩ } },
  { src := ⟨14, 0⟩, line := 41, tgt := { art := ⟨4, 0⟩, point := some ⟨37, 0⟩ } },
  { src := ⟨14, 0⟩, line := 42, tgt := { art := ⟨4, 0⟩, point := some ⟨38, 0⟩ } },
  { src := ⟨14, 0⟩, line := 43, tgt := { art := ⟨4, 0⟩, point := some ⟨39, 0⟩ } },
  { src := ⟨14, 0⟩, line := 44, tgt := { art := ⟨4, 0⟩, point := some ⟨39, 0⟩ } },
  { src := ⟨14, 0⟩, line := 45, tgt := { art := ⟨10, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 46, tgt := { art := ⟨13, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 47, tgt := { art := ⟨13, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 48, tgt := { art := ⟨13, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 49, tgt := { art := ⟨13, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 49, tgt := { art := ⟨13, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 50, tgt := { art := ⟨13, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 51, tgt := { art := ⟨13, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 52, tgt := { art := ⟨13, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 53, tgt := { art := ⟨4, 0⟩, point := some ⟨41, 0⟩ } },
  { src := ⟨14, 0⟩, line := 53, tgt := { art := ⟨4, 0⟩, point := some ⟨43, 0⟩ } },
  { src := ⟨14, 0⟩, line := 53, tgt := { art := ⟨13, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨14, 0⟩, line := 54, tgt := { art := ⟨13, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨14, 0⟩, line := 55, tgt := { art := ⟨13, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 56, tgt := { art := ⟨4, 0⟩, point := some ⟨40, 0⟩ } },
  { src := ⟨14, 0⟩, line := 57, tgt := { art := ⟨4, 0⟩, point := some ⟨44, 0⟩ } },
  { src := ⟨15, 0⟩, line := 5, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨33, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L340746_0_resolve : allResolve L340746.act ok_L340746_0 = true := by decide +kernel

/-- References from L340746 to L151977 that resolve (chunk 0). -/
def ok_L151977_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 23, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L151977_0_resolve : allResolve L151977.act ok_L151977_0 = true := by decide +kernel

/-- References from L340746 to L63708 that resolve (chunk 0). -/
def ok_L63708_0 : List Ref := [
  { src := ⟨23, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L63708_0_resolve : allResolve L63708.act ok_L63708_0 = true := by decide +kernel

/-- References from L340746 to L75648 that provably fail, each with its fault. -/
def broken_L75648 : List (Ref × Fault) := [
  ({ src := ⟨33, 0⟩, line := 3, tgt := { art := ⟨80, 0⟩ } }, .noArticle)
]

theorem broken_L75648_fail : allFail L75648.act broken_L75648 = true := by decide +kernel

/-- References from L340746 to L161257 that resolve (chunk 0). -/
def ok_L161257_0 : List Ref := [
  { src := ⟨34, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L161257_0_resolve : allResolve L161257.act ok_L161257_0 = true := by decide +kernel

/-- References from L340746 to L22774 that resolve (chunk 0). -/
def ok_L22774_0 : List Ref := [
  { src := ⟨34, 0⟩, line := 10, tgt := { art := ⟨43, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L22774_0_resolve : allResolve L22774.act ok_L22774_0 = true := by decide +kernel

end UaLaw.Refs.L340746
