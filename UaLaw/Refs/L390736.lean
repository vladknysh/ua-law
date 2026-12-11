import UaLaw.Acts.L390736
import UaLaw.Acts.BK
import UaLaw.Acts.L151977

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 2013 рік". -/
namespace UaLaw.Refs.L390736
open UaLaw

/-- References from L390736 to BK that resolve (chunk 0). -/
def ok_BK_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_BK_0_resolve : allResolve BK.act ok_BK_0 = true := by decide +kernel

/-- References from L390736 to BK that provably fail, each with its fault. -/
def broken_BK : List (Ref × Fault) := [
  ({ src := ⟨11, 0⟩, line := 9, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } }, .pointRepealed)
]

theorem broken_BK_fail : allFail BK.act broken_BK = true := by decide +kernel

/-- References from L390736 to L390736 that resolve (chunk 0). -/
def ok_L390736_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨14, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨11, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨14, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨14, 0⟩, line := 11, tgt := { art := ⟨11, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨14, 0⟩, line := 12, tgt := { art := ⟨11, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨12, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨12, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 15, tgt := { art := ⟨12, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 18, tgt := { art := ⟨13, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 20, tgt := { art := ⟨13, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 21, tgt := { art := ⟨12, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 22, tgt := { art := ⟨11, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨21, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L390736_0_resolve : allResolve L390736.act ok_L390736_0 = true := by decide +kernel

/-- References from L390736 to L151977 that resolve (chunk 0). -/
def ok_L151977_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L151977_0_resolve : allResolve L151977.act ok_L151977_0 = true := by decide +kernel

end UaLaw.Refs.L390736
