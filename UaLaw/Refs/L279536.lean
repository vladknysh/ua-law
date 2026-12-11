import UaLaw.Acts.L279536
import UaLaw.Acts.L57563
import UaLaw.Acts.L151977
import UaLaw.Acts.L24059
import UaLaw.Acts.L17749

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 2009 рік". -/
namespace UaLaw.Refs.L279536
open UaLaw

/-- References from L279536 to L279536 that resolve (chunk 0). -/
def ok_L279536_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨82, 0⟩ } },
  { src := ⟨2, 0⟩, line := 24, tgt := { art := ⟨6, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨2, 0⟩, line := 24, tgt := { art := ⟨48, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 39, tgt := { art := ⟨35, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨2, 0⟩, line := 40, tgt := { art := ⟨35, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨2, 0⟩, line := 41, tgt := { art := ⟨2, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨2, 0⟩, line := 47, tgt := { art := ⟨6, 0⟩, point := some ⟨45, 0⟩ } },
  { src := ⟨6, 0⟩, line := 23, tgt := { art := ⟨6, 0⟩, point := some ⟨40, 0⟩ } },
  { src := ⟨6, 0⟩, line := 45, tgt := { art := ⟨6, 0⟩, point := some ⟨41, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨25, 0⟩, line := 4, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 11, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨34, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨34, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨34, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨36, 0⟩ } },
  { src := ⟨34, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨34, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨34, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨34, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨34, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨34, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨34, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨34, 0⟩, line := 9, tgt := { art := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨34, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨34, 0⟩, line := 11, tgt := { art := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨34, 0⟩, line := 12, tgt := { art := ⟨20, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨34, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨34, 0⟩, line := 12, tgt := { art := ⟨33, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨34, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨34, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨34, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨34, 0⟩, line := 16, tgt := { art := ⟨6, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨34, 0⟩, line := 17, tgt := { art := ⟨6, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨34, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨34, 0⟩, line := 19, tgt := { art := ⟨6, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨34, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨34, 0⟩, line := 21, tgt := { art := ⟨6, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨34, 0⟩, line := 22, tgt := { art := ⟨6, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨34, 0⟩, line := 23, tgt := { art := ⟨6, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨34, 0⟩, line := 23, tgt := { art := ⟨6, 0⟩, point := some ⟨27, 0⟩ } },
  { src := ⟨34, 0⟩, line := 23, tgt := { art := ⟨6, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨34, 0⟩, line := 24, tgt := { art := ⟨6, 0⟩, point := some ⟨32, 0⟩ } },
  { src := ⟨34, 0⟩, line := 24, tgt := { art := ⟨6, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨34, 0⟩, line := 25, tgt := { art := ⟨6, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨34, 0⟩, line := 26, tgt := { art := ⟨6, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨34, 0⟩, line := 27, tgt := { art := ⟨6, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨34, 0⟩, line := 28, tgt := { art := ⟨6, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨34, 0⟩, line := 29, tgt := { art := ⟨6, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨34, 0⟩, line := 30, tgt := { art := ⟨6, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨34, 0⟩, line := 31, tgt := { art := ⟨33, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨34, 0⟩, line := 32, tgt := { art := ⟨20, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨34, 0⟩, line := 33, tgt := { art := ⟨33, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨34, 0⟩, line := 34, tgt := { art := ⟨33, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 35, tgt := { art := ⟨33, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨34, 0⟩, line := 36, tgt := { art := ⟨33, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨34, 0⟩, line := 36, tgt := { art := ⟨33, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨34, 0⟩, line := 37, tgt := { art := ⟨33, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨34, 0⟩, line := 38, tgt := { art := ⟨6, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨34, 0⟩, line := 39, tgt := { art := ⟨6, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨34, 0⟩, line := 40, tgt := { art := ⟨6, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨34, 0⟩, line := 41, tgt := { art := ⟨6, 0⟩, point := some ⟨29, 0⟩ } },
  { src := ⟨34, 0⟩, line := 42, tgt := { art := ⟨33, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨34, 0⟩, line := 43, tgt := { art := ⟨6, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨34, 0⟩, line := 44, tgt := { art := ⟨6, 0⟩, point := some ⟨31, 0⟩ } },
  { src := ⟨34, 0⟩, line := 45, tgt := { art := ⟨6, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨34, 0⟩, line := 46, tgt := { art := ⟨33, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨34, 0⟩, line := 47, tgt := { art := ⟨6, 0⟩, point := some ⟨35, 0⟩ } },
  { src := ⟨34, 0⟩, line := 48, tgt := { art := ⟨6, 0⟩, point := some ⟨37, 0⟩ } },
  { src := ⟨34, 0⟩, line := 49, tgt := { art := ⟨6, 0⟩, point := some ⟨34, 0⟩ } },
  { src := ⟨34, 0⟩, line := 50, tgt := { art := ⟨6, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨34, 0⟩, line := 50, tgt := { art := ⟨6, 0⟩, point := some ⟨42, 0⟩ } },
  { src := ⟨34, 0⟩, line := 50, tgt := { art := ⟨20, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨34, 0⟩, line := 51, tgt := { art := ⟨6, 0⟩, point := some ⟨38, 0⟩ } },
  { src := ⟨34, 0⟩, line := 52, tgt := { art := ⟨33, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨34, 0⟩, line := 53, tgt := { art := ⟨6, 0⟩, point := some ⟨39, 0⟩ } },
  { src := ⟨34, 0⟩, line := 54, tgt := { art := ⟨20, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨34, 0⟩, line := 54, tgt := { art := ⟨6, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨34, 0⟩, line := 54, tgt := { art := ⟨33, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨34, 0⟩, line := 55, tgt := { art := ⟨33, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨34, 0⟩, line := 56, tgt := { art := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨34, 0⟩, line := 57, tgt := { art := ⟨6, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨34, 0⟩, line := 57, tgt := { art := ⟨20, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 57, tgt := { art := ⟨20, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨34, 0⟩, line := 57, tgt := { art := ⟨20, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨34, 0⟩, line := 58, tgt := { art := ⟨6, 0⟩, point := some ⟨41, 0⟩ } },
  { src := ⟨34, 0⟩, line := 59, tgt := { art := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨34, 0⟩, line := 60, tgt := { art := ⟨6, 0⟩, point := some ⟨40, 0⟩ } },
  { src := ⟨34, 0⟩, line := 61, tgt := { art := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨34, 0⟩, line := 61, tgt := { art := ⟨6, 0⟩, point := some ⟨40, 0⟩ } },
  { src := ⟨34, 0⟩, line := 62, tgt := { art := ⟨6, 0⟩, point := some ⟨41, 0⟩ } },
  { src := ⟨34, 0⟩, line := 62, tgt := { art := ⟨6, 0⟩, point := some ⟨42, 0⟩ } },
  { src := ⟨34, 0⟩, line := 62, tgt := { art := ⟨6, 0⟩, point := some ⟨43, 0⟩ } },
  { src := ⟨34, 0⟩, line := 63, tgt := { art := ⟨6, 0⟩, point := some ⟨44, 0⟩ } },
  { src := ⟨34, 0⟩, line := 64, tgt := { art := ⟨6, 0⟩, point := some ⟨45, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, point := some ⟨41, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, point := some ⟨42, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, point := some ⟨43, 0⟩ } },
  { src := ⟨42, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨48, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, point := some ⟨40, 0⟩ } },
  { src := ⟨51, 0⟩, line := 5, tgt := { art := ⟨51, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨53, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, point := some ⟨41, 0⟩ } },
  { src := ⟨60, 0⟩, line := 5, tgt := { art := ⟨59, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨61, 0⟩, line := 8, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨76, 0⟩, line := 38, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨76, 0⟩, line := 39, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨79, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨85, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩ } }
]

theorem ok_L279536_0_resolve : allResolve L279536.act ok_L279536_0 = true := by decide +kernel

/-- References from L279536 to L57563 that resolve (chunk 0). -/
def ok_L57563_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L57563_0_resolve : allResolve L57563.act ok_L57563_0 = true := by decide +kernel

/-- References from L279536 to L151977 that resolve (chunk 0). -/
def ok_L151977_0 : List Ref := [
  { src := ⟨34, 0⟩, line := 54, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L151977_0_resolve : allResolve L151977.act ok_L151977_0 = true := by decide +kernel

/-- References from L279536 to L24059 that resolve (chunk 0). -/
def ok_L24059_0 : List Ref := [
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L24059_0_resolve : allResolve L24059.act ok_L24059_0 = true := by decide +kernel

/-- References from L279536 to L17749 that resolve (chunk 0). -/
def ok_L17749_0 : List Ref := [
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L17749_0_resolve : allResolve L17749.act ok_L17749_0 = true := by decide +kernel

end UaLaw.Refs.L279536
