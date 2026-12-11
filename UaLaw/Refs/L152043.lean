import UaLaw.Acts.L152043
import UaLaw.Acts.L379944
import UaLaw.Acts.L546977
import UaLaw.Acts.L488839
import UaLaw.Acts.L518757
import UaLaw.Acts.L127404
import UaLaw.Acts.L374963
import UaLaw.Acts.L128648
import UaLaw.Acts.ZK
import UaLaw.Acts.L126592
import UaLaw.Acts.L507914

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну реєстрацію речових прав на нерухоме майно та їх обтяжень". -/
namespace UaLaw.Refs.L152043
open UaLaw

/-- References from L152043 to L379944 that resolve (chunk 0). -/
def ok_L379944_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 29, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨24, 0⟩, line := 95, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨31, 9⟩, line := 2, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨31, 9⟩, line := 3, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨31, 9⟩, line := 4, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨31, 9⟩, line := 5, tgt := { art := ⟨14, 1⟩, part := ⟨18, 0⟩, point := some ⟨3, 0⟩ } }
]

theorem ok_L379944_0_resolve : allResolve L379944.act ok_L379944_0 = true := by decide +kernel

/-- References from L152043 to L152043 that resolve (chunk 0). -/
def ok_L152043_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 16, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 16, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨3, 0⟩, line := 21, tgt := { art := ⟨31, 2⟩ } },
  { src := ⟨4, 0⟩, line := 44, tgt := { art := ⟨27, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 46, tgt := { art := ⟨27, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 9, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨10, 0⟩, line := 22, tgt := { art := ⟨27, 2⟩ } },
  { src := ⟨10, 0⟩, line := 54, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨14, 0⟩, line := 12, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨18, 0⟩, line := 82, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨27, 2⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨27, 3⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨31, 2⟩ } },
  { src := ⟨19, 0⟩, line := 8, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨27, 2⟩ } },
  { src := ⟨20, 0⟩, line := 30, tgt := { art := ⟨27, 2⟩ } },
  { src := ⟨20, 0⟩, line := 30, tgt := { art := ⟨27, 3⟩ } },
  { src := ⟨20, 0⟩, line := 30, tgt := { art := ⟨31, 2⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨34, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 20, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 15, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 42, tgt := { art := ⟨27, 2⟩ } },
  { src := ⟨24, 0⟩, line := 49, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 59, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨24, 0⟩, line := 83, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨24, 0⟩, line := 97, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 98, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 16, tgt := { art := ⟨31, 1⟩ } },
  { src := ⟨25, 0⟩, line := 21, tgt := { art := ⟨25, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨26, 0⟩, line := 13, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 17, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 18, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 19, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 19, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 20, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨26, 0⟩, line := 22, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 22, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 26, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨27, 2⟩, line := 20, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨27, 2⟩, line := 20, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨27, 2⟩, line := 20, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨27, 2⟩, line := 20, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨27, 2⟩, line := 20, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨27, 2⟩, line := 22, tgt := { art := ⟨27, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨4, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨5, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨6, 0⟩ } },
  { src := ⟨27, 2⟩, line := 29, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨27, 3⟩, line := 12, tgt := { art := ⟨27, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨27, 3⟩, line := 18, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨31, 2⟩, line := 9, tgt := { art := ⟨3, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨31, 2⟩, line := 13, tgt := { art := ⟨31, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨31, 2⟩, line := 14, tgt := { art := ⟨31, 2⟩, part := ⟨7, 0⟩ } },
  { src := ⟨31, 2⟩, line := 14, tgt := { art := ⟨31, 2⟩, part := ⟨8, 0⟩ } },
  { src := ⟨31, 3⟩, line := 4, tgt := { art := ⟨31, 3⟩, part := ⟨1, 0⟩ } },
  { src := ⟨34, 0⟩, line := 6, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨34, 0⟩, line := 20, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨34, 0⟩, line := 36, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨34, 0⟩, line := 66, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨37, 0⟩, line := 24, tgt := { art := ⟨37, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨37, 0⟩, line := 65, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 65, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 1⟩ } },
  { src := ⟨37, 0⟩, line := 65, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 82, tgt := { art := ⟨26, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨37, 0⟩, line := 84, tgt := { art := ⟨26, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 86, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨37, 0⟩, line := 88, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 88, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨37, 0⟩, line := 89, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨37, 0⟩, line := 90, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 91, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨37, 0⟩, line := 91, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨37, 1⟩, line := 14, tgt := { art := ⟨37, 1⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨37, 1⟩, line := 14, tgt := { art := ⟨37, 1⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨37, 1⟩, line := 15, tgt := { art := ⟨37, 1⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨37, 1⟩, line := 15, tgt := { art := ⟨37, 1⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨37, 1⟩, line := 15, tgt := { art := ⟨37, 1⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_L152043_0_resolve : allResolve L152043.act ok_L152043_0 = true := by decide +kernel

/-- References from L152043 to L546977 that resolve (chunk 0). -/
def ok_L546977_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 42, tgt := { art := ⟨52, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨29, 1⟩, line := 6, tgt := { art := ⟨53, 0⟩ } }
]

theorem ok_L546977_0_resolve : allResolve L546977.act ok_L546977_0 = true := by decide +kernel

/-- References from L152043 to L488839 that provably fail, each with its fault. -/
def broken_L488839 : List (Ref × Fault) := [
  ({ src := ⟨4, 0⟩, line := 42, tgt := { art := ⟨55, 1⟩, part := ⟨17, 0⟩ } }, .noArticle)
]

theorem broken_L488839_fail : allFail L488839.act broken_L488839 = true := by decide +kernel

/-- References from L152043 to L518757 that resolve (chunk 0). -/
def ok_L518757_0 : List Ref := [
  { src := ⟨18, 0⟩, line := 54, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨27, 2⟩, line := 16, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L518757_0_resolve : allResolve L518757.act ok_L518757_0 = true := by decide +kernel

/-- References from L152043 to L127404 that resolve (chunk 0). -/
def ok_L127404_0 : List Ref := [
  { src := ⟨24, 0⟩, line := 75, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨24, 0⟩, line := 75, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨24, 0⟩, line := 75, tgt := { art := ⟨35, 0⟩ } },
  { src := ⟨24, 0⟩, line := 75, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨24, 0⟩, line := 75, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨24, 0⟩, line := 75, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨24, 0⟩, line := 99, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨24, 0⟩, line := 99, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨24, 0⟩, line := 99, tgt := { art := ⟨35, 0⟩ } },
  { src := ⟨24, 0⟩, line := 99, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨24, 0⟩, line := 99, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨24, 0⟩, line := 99, tgt := { art := ⟨38, 0⟩ } }
]

theorem ok_L127404_0_resolve : allResolve L127404.act ok_L127404_0 = true := by decide +kernel

/-- References from L152043 to L374963 that resolve (chunk 0). -/
def ok_L374963_0 : List Ref := [
  { src := ⟨24, 0⟩, line := 100, tgt := { art := ⟨52, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨27, 0⟩, line := 24, tgt := { art := ⟨42, 0⟩ } }
]

theorem ok_L374963_0_resolve : allResolve L374963.act ok_L374963_0 = true := by decide +kernel

/-- References from L152043 to L128648 that resolve (chunk 0). -/
def ok_L128648_0 : List Ref := [
  { src := ⟨27, 2⟩, line := 22, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨27, 3⟩, line := 16, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L128648_0_resolve : allResolve L128648.act ok_L128648_0 = true := by decide +kernel

/-- References from L152043 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨29, 1⟩, line := 4, tgt := { art := ⟨122, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from L152043 to L126592 that resolve (chunk 0). -/
def ok_L126592_0 : List Ref := [
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨30, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨30, 0⟩, line := 4, tgt := { art := ⟨14, 1⟩ } }
]

theorem ok_L126592_0_resolve : allResolve L126592.act ok_L126592_0 = true := by decide +kernel

/-- References from L152043 to L507914 that resolve (chunk 0). -/
def ok_L507914_0 : List Ref := [
  { src := ⟨31, 8⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L507914_0_resolve : allResolve L507914.act ok_L507914_0 = true := by decide +kernel

end UaLaw.Refs.L152043
