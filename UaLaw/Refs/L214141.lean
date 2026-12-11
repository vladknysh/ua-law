import UaLaw.Acts.L214141
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.L75648
import UaLaw.Acts.L518308
import UaLaw.Acts.L453145
import UaLaw.Acts.L509522
import UaLaw.Acts.L451287
import UaLaw.Acts.TsK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про управління об'єктами державної власності". -/
namespace UaLaw.Refs.L214141
open UaLaw

/-- References from L214141 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L214141 to L214141 that resolve (chunk 0). -/
def ok_L214141_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 27, tgt := { art := ⟨11, 2⟩, part := ⟨8, 0⟩ } },
  { src := ⟨3, 0⟩, line := 27, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 27, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 90, tgt := { art := ⟨11, 7⟩ } },
  { src := ⟨6, 0⟩, line := 42, tgt := { art := ⟨11, 5⟩ } },
  { src := ⟨6, 0⟩, line := 42, tgt := { art := ⟨11, 5⟩ } },
  { src := ⟨6, 0⟩, line := 99, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 1⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 2⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 1⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 2⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨34, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨4, 2⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨20, 1⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨20, 2⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨20, 3⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨20, 4⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨20, 5⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨20, 6⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨23, 1⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨27, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨29, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨31, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨32, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨32, 1⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨34, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨35, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨37, 1⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨38, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨9, 8⟩, line := 7, tgt := { art := ⟨11, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 8⟩, line := 9, tgt := { art := ⟨9, 8⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 8⟩, line := 9, tgt := { art := ⟨9, 8⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 9⟩, line := 3, tgt := { art := ⟨9, 9⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 9⟩, line := 3, tgt := { art := ⟨9, 9⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 9⟩, line := 9, tgt := { art := ⟨9, 9⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 9⟩, line := 19, tgt := { art := ⟨9, 9⟩, part := ⟨8, 0⟩ } },
  { src := ⟨11, 0⟩, line := 37, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 48, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨11, 2⟩, line := 5, tgt := { art := ⟨11, 2⟩ } },
  { src := ⟨11, 2⟩, line := 40, tgt := { art := ⟨11, 2⟩, part := ⟨7, 0⟩ } },
  { src := ⟨11, 2⟩, line := 41, tgt := { art := ⟨11, 7⟩ } },
  { src := ⟨11, 2⟩, line := 53, tgt := { art := ⟨11, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 2⟩, line := 55, tgt := { art := ⟨11, 7⟩ } },
  { src := ⟨11, 3⟩, line := 21, tgt := { art := ⟨11, 3⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨11, 3⟩, line := 21, tgt := { art := ⟨11, 3⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨11, 3⟩, line := 21, tgt := { art := ⟨11, 3⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨11, 3⟩, line := 21, tgt := { art := ⟨11, 3⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨11, 3⟩, line := 21, tgt := { art := ⟨11, 3⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨11, 3⟩, line := 21, tgt := { art := ⟨11, 3⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨11, 3⟩, line := 21, tgt := { art := ⟨11, 3⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨11, 3⟩, line := 21, tgt := { art := ⟨11, 3⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨11, 3⟩, line := 21, tgt := { art := ⟨11, 3⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨11, 3⟩, line := 21, tgt := { art := ⟨11, 3⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨11, 4⟩, line := 47, tgt := { art := ⟨11, 2⟩ } },
  { src := ⟨11, 4⟩, line := 57, tgt := { art := ⟨11, 4⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 7⟩, line := 3, tgt := { art := ⟨11, 2⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨11, 2⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨16, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L214141_0_resolve : allResolve L214141.act ok_L214141_0 = true := by decide +kernel

/-- References from L214141 to L214141 that provably fail, each with its fault. -/
def broken_L214141 : List (Ref × Fault) := [
  ({ src := ⟨6, 0⟩, line := 101, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } }, .pointRepealed),
  ({ src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, point := some ⟨14, 0⟩ } }, .pointRepealed)
]

theorem broken_L214141_fail : allFail L214141.act broken_L214141 = true := by decide +kernel

/-- References from L214141 to L75648 that resolve (chunk 0). -/
def ok_L75648_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 27, tgt := { art := ⟨7, 0⟩ } }
]

theorem ok_L75648_0_resolve : allResolve L75648.act ok_L75648_0 = true := by decide +kernel

/-- References from L214141 to L518308 that resolve (chunk 0). -/
def ok_L518308_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 45, tgt := { art := ⟨39, 0⟩ } },
  { src := ⟨5, 0⟩, line := 88, tgt := { art := ⟨70, 0⟩ } },
  { src := ⟨5, 0⟩, line := 90, tgt := { art := ⟨70, 0⟩ } },
  { src := ⟨5, 0⟩, line := 127, tgt := { art := ⟨70, 0⟩ } },
  { src := ⟨9, 1⟩, line := 9, tgt := { art := ⟨72, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L518308_0_resolve : allResolve L518308.act ok_L518308_0 = true := by decide +kernel

/-- References from L214141 to L453145 that resolve (chunk 0). -/
def ok_L453145_0 : List Ref := [
  { src := ⟨9, 6⟩, line := 31, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L453145_0_resolve : allResolve L453145.act ok_L453145_0 = true := by decide +kernel

/-- References from L214141 to L509522 that resolve (chunk 0). -/
def ok_L509522_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 37, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L509522_0_resolve : allResolve L509522.act ok_L509522_0 = true := by decide +kernel

/-- References from L214141 to L451287 that resolve (chunk 0). -/
def ok_L451287_0 : List Ref := [
  { src := ⟨11, 1⟩, line := 4, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨11, 1⟩, line := 14, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L451287_0_resolve : allResolve L451287.act ok_L451287_0 = true := by decide +kernel

/-- References from L214141 to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨11, 2⟩, line := 51, tgt := { art := ⟨92, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

end UaLaw.Refs.L214141
