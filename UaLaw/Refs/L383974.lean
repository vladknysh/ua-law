import UaLaw.Acts.L383974
import UaLaw.Acts.L129651
import UaLaw.Acts.L341530
import UaLaw.Acts.L55253
import UaLaw.Acts.KZpP
import UaLaw.Acts.L451439

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про зайнятість населення". -/
namespace UaLaw.Refs.L383974
open UaLaw

/-- References from L383974 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 26, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨14, 0⟩, line := 15, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨30, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨30, 0⟩, line := 7, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨30, 0⟩, line := 9, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨43, 0⟩, line := 8, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨45, 0⟩, line := 22, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨49, 0⟩, line := 3, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨49, 0⟩, line := 3, tgt := { art := ⟨28, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨49, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

/-- References from L383974 to L383974 that resolve (chunk 0). -/
def ok_L383974_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 33, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 34, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 1⟩, line := 5, tgt := { art := ⟨24, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 1⟩, line := 8, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 1⟩, line := 14, tgt := { art := ⟨24, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 1⟩, line := 15, tgt := { art := ⟨24, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨26, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨26, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨26, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨26, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 7, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 7, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 7, tgt := { art := ⟨26, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 1⟩, line := 5, tgt := { art := ⟨26, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 6, tgt := { art := ⟨26, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 6, tgt := { art := ⟨26, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 4, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 24, tgt := { art := ⟨38, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨38, 0⟩, line := 36, tgt := { art := ⟨38, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨38, 0⟩, line := 37, tgt := { art := ⟨38, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨38, 0⟩, line := 37, tgt := { art := ⟨38, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨42, 2⟩, line := 17, tgt := { art := ⟨42, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨42, 2⟩, line := 17, tgt := { art := ⟨42, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨42, 5⟩, line := 11, tgt := { art := ⟨42, 5⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨42, 5⟩, line := 12, tgt := { art := ⟨42, 5⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨42, 5⟩, line := 15, tgt := { art := ⟨42, 5⟩, part := ⟨1, 0⟩ } },
  { src := ⟨42, 7⟩, line := 6, tgt := { art := ⟨42, 8⟩, part := ⟨3, 0⟩ } },
  { src := ⟨42, 7⟩, line := 6, tgt := { art := ⟨42, 6⟩ } },
  { src := ⟨42, 8⟩, line := 6, tgt := { art := ⟨42, 8⟩, part := ⟨2, 0⟩ } },
  { src := ⟨42, 8⟩, line := 19, tgt := { art := ⟨42, 8⟩, part := ⟨2, 0⟩ } },
  { src := ⟨42, 8⟩, line := 22, tgt := { art := ⟨42, 6⟩ } },
  { src := ⟨42, 9⟩, line := 6, tgt := { art := ⟨42, 6⟩, part := ⟨2, 0⟩ } },
  { src := ⟨42, 9⟩, line := 8, tgt := { art := ⟨42, 10⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨42, 9⟩, line := 8, tgt := { art := ⟨42, 10⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨42, 9⟩, line := 8, tgt := { art := ⟨42, 10⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨42, 9⟩, line := 8, tgt := { art := ⟨42, 10⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨42, 9⟩, line := 11, tgt := { art := ⟨42, 10⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨42, 9⟩, line := 11, tgt := { art := ⟨42, 10⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨42, 9⟩, line := 11, tgt := { art := ⟨42, 10⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨42, 10⟩, line := 15, tgt := { art := ⟨42, 10⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨42, 10⟩, line := 15, tgt := { art := ⟨42, 10⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨42, 10⟩, line := 15, tgt := { art := ⟨42, 10⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨42, 10⟩, line := 19, tgt := { art := ⟨42, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨42, 10⟩, line := 19, tgt := { art := ⟨42, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨42, 10⟩, line := 31, tgt := { art := ⟨42, 10⟩, part := ⟨1, 0⟩ } },
  { src := ⟨42, 10⟩, line := 31, tgt := { art := ⟨42, 10⟩, part := ⟨2, 0⟩ } },
  { src := ⟨43, 0⟩, line := 13, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨44, 0⟩, line := 20, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨45, 0⟩, line := 34, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨45, 0⟩, line := 34, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨45, 0⟩, line := 34, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨45, 0⟩, line := 34, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨45, 0⟩, line := 34, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 1⟩ } },
  { src := ⟨45, 0⟩, line := 34, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨45, 0⟩, line := 34, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨46, 0⟩, line := 18, tgt := { art := ⟨50, 0⟩, part := ⟨4, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨47, 0⟩, line := 11, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨50, 0⟩, line := 17, tgt := { art := ⟨48, 0⟩ } },
  { src := ⟨50, 0⟩, line := 32, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨52, 0⟩, line := 8, tgt := { art := ⟨42, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨52, 0⟩, line := 8, tgt := { art := ⟨42, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨53, 0⟩, line := 11, tgt := { art := ⟨50, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨53, 0⟩, line := 12, tgt := { art := ⟨37, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨53, 0⟩, line := 16, tgt := { art := ⟨53, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨53, 0⟩, line := 16, tgt := { art := ⟨53, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨53, 0⟩, line := 16, tgt := { art := ⟨53, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨53, 0⟩, line := 16, tgt := { art := ⟨53, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨53, 0⟩, line := 16, tgt := { art := ⟨53, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨53, 0⟩, line := 18, tgt := { art := ⟨53, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨53, 0⟩, line := 18, tgt := { art := ⟨53, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L383974_0_resolve : allResolve L383974.act ok_L383974_0 = true := by decide +kernel

/-- References from L383974 to L383974 that provably fail, each with its fault. -/
def broken_L383974 : List (Ref × Fault) := [
  ({ src := ⟨42, 9⟩, line := 8, tgt := { art := ⟨42, 10⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } }, .pointRepealed)
]

theorem broken_L383974_fail : allFail L383974.act broken_L383974 = true := by decide +kernel

/-- References from L383974 to L341530 that resolve (chunk 0). -/
def ok_L341530_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L341530_0_resolve : allResolve L341530.act ok_L341530_0 = true := by decide +kernel

/-- References from L383974 to L55253 that resolve (chunk 0). -/
def ok_L55253_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨7, 1⟩ } },
  { src := ⟨24, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨24, 0⟩, line := 24, tgt := { art := ⟨7, 0⟩ } }
]

theorem ok_L55253_0_resolve : allResolve L55253.act ok_L55253_0 = true := by decide +kernel

/-- References from L383974 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨24, 1⟩, line := 14, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 1⟩, line := 14, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 5, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 5, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 18, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 18, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 12, tgt := { art := ⟨38, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨47, 0⟩, line := 12, tgt := { art := ⟨36, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 12, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨50, 0⟩, line := 17, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨50, 0⟩, line := 24, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

/-- References from L383974 to L451439 that resolve (chunk 0). -/
def ok_L451439_0 : List Ref := [
  { src := ⟨50, 0⟩, line := 24, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨50, 0⟩, line := 24, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } }
]

theorem ok_L451439_0_resolve : allResolve L451439.act ok_L451439_0 = true := by decide +kernel

end UaLaw.Refs.L383974
