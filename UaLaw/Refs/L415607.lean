import UaLaw.Acts.L415607
import UaLaw.Acts.BK
import UaLaw.Acts.L151977

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 2014 рік". -/
namespace UaLaw.Refs.L415607
open UaLaw

/-- References from L415607 to BK that resolve (chunk 0). -/
def ok_BK_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_BK_0_resolve : allResolve BK.act ok_BK_0 = true := by decide +kernel

/-- References from L415607 to BK that provably fail, each with its fault. -/
def broken_BK : List (Ref × Fault) := [
  ({ src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } }, .pointRepealed),
  ({ src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } }, .pointRepealed)
]

theorem broken_BK_fail : allFail BK.act broken_BK = true := by decide +kernel

/-- References from L415607 to L415607 that resolve (chunk 0). -/
def ok_L415607_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨11, 0⟩, line := 19, tgt := { art := ⟨14, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨11, 0⟩, line := 20, tgt := { art := ⟨14, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨11, 0⟩, line := 28, tgt := { art := ⟨11, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 28, tgt := { art := ⟨11, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 28, tgt := { art := ⟨11, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 28, tgt := { art := ⟨11, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 28, tgt := { art := ⟨11, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨12, 0⟩, line := 8, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨11, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 11, tgt := { art := ⟨11, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 12, tgt := { art := ⟨11, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨12, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨12, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨13, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 18, tgt := { art := ⟨13, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 20, tgt := { art := ⟨12, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 22, tgt := { art := ⟨11, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨14, 0⟩, line := 23, tgt := { art := ⟨11, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨14, 0⟩, line := 23, tgt := { art := ⟨13, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨14, 0⟩, line := 25, tgt := { art := ⟨13, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨14, 0⟩, line := 26, tgt := { art := ⟨11, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 27, tgt := { art := ⟨11, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 28, tgt := { art := ⟨11, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨14, 0⟩, line := 29, tgt := { art := ⟨12, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 29, tgt := { art := ⟨11, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨14, 0⟩, line := 29, tgt := { art := ⟨11, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨14, 0⟩, line := 29, tgt := { art := ⟨11, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨14, 0⟩, line := 29, tgt := { art := ⟨11, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨14, 0⟩, line := 29, tgt := { art := ⟨11, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨14, 0⟩, line := 29, tgt := { art := ⟨13, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨14, 0⟩, line := 34, tgt := { art := ⟨11, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨16, 0⟩, line := 6, tgt := { art := ⟨14, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨23, 1⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨24, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L415607_0_resolve : allResolve L415607.act ok_L415607_0 = true := by decide +kernel

/-- References from L415607 to L415607 that provably fail, each with its fault. -/
def broken_L415607 : List (Ref × Fault) := [
  ({ src := ⟨11, 0⟩, line := 28, tgt := { art := ⟨11, 0⟩, point := some ⟨10, 0⟩ } }, .pointRepealed)
]

theorem broken_L415607_fail : allFail L415607.act broken_L415607 = true := by decide +kernel

/-- References from L415607 to L151977 that resolve (chunk 0). -/
def ok_L151977_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L151977_0_resolve : allResolve L151977.act ok_L151977_0 = true := by decide +kernel

end UaLaw.Refs.L415607
