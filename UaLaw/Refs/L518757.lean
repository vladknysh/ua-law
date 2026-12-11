import UaLaw.Acts.L518757
import UaLaw.Acts.L152043
import UaLaw.Acts.L546977
import UaLaw.Acts.L488839
import UaLaw.Acts.L128648

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про гарантування речових прав на об'єкти нерухомого майна, які будуть споруджені в майбутньому". -/
namespace UaLaw.Refs.L518757
open UaLaw

/-- References from L518757 to L152043 that resolve (chunk 0). -/
def ok_L152043_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨27, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨27, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 87, tgt := { art := ⟨27, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 21, tgt := { art := ⟨27, 2⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L152043_0_resolve : allResolve L152043.act ok_L152043_0 = true := by decide +kernel

/-- References from L518757 to L546977 that resolve (chunk 0). -/
def ok_L546977_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨52, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨52, 0⟩ } },
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨53, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨53, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨53, 0⟩ } },
  { src := ⟨15, 0⟩, line := 8, tgt := { art := ⟨53, 0⟩ } }
]

theorem ok_L546977_0_resolve : allResolve L546977.act ok_L546977_0 = true := by decide +kernel

/-- References from L518757 to L488839 that provably fail, each with its fault. -/
def broken_L488839 : List (Ref × Fault) := [
  ({ src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨55, 1⟩, part := ⟨17, 0⟩ } }, .noArticle)
]

theorem broken_L488839_fail : allFail L488839.act broken_L488839 = true := by decide +kernel

/-- References from L518757 to L518757 that resolve (chunk 0). -/
def ok_L518757_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 18, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 24, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 30, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 30, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 31, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 32, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 33, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 34, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 35, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 36, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 37, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 39, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 47, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 51, tgt := { art := ⟨8, 0⟩, part := ⟨15, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨21, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 19, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 19, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨13, 0⟩, line := 13, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 92, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 92, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 18, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 19, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_L518757_0_resolve : allResolve L518757.act ok_L518757_0 = true := by decide +kernel

/-- References from L518757 to L128648 that resolve (chunk 0). -/
def ok_L128648_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨10, 0⟩ } }
]

theorem ok_L128648_0_resolve : allResolve L128648.act ok_L128648_0 = true := by decide +kernel

end UaLaw.Refs.L518757
