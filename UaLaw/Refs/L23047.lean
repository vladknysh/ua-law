import UaLaw.Acts.L23047
import UaLaw.Acts.L11440
import UaLaw.Acts.KK
import UaLaw.Acts.L18215
import UaLaw.Acts.L552059
import UaLaw.Acts.L22817
import UaLaw.Acts.L499296
import UaLaw.Acts.L432363
import UaLaw.Acts.TsPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про соціальний і правовий захист військовослужбовців та членів їх сімей". -/
namespace UaLaw.Refs.L23047
open UaLaw

/-- References from L23047 to L23047 that resolve (chunk 0). -/
def ok_L23047_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 12, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨9, 0⟩, line := 19, tgt := { art := ⟨16, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 32, tgt := { art := ⟨10, 1⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨10, 1⟩, line := 6, tgt := { art := ⟨10, 1⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 1⟩, line := 16, tgt := { art := ⟨10, 1⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨10, 1⟩, line := 16, tgt := { art := ⟨10, 1⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨10, 1⟩, line := 41, tgt := { art := ⟨10, 1⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 1⟩, line := 43, tgt := { art := ⟨10, 1⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 1⟩, line := 43, tgt := { art := ⟨10, 1⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨10, 1⟩, line := 57, tgt := { art := ⟨10, 1⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 1⟩, line := 57, tgt := { art := ⟨10, 1⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨10, 1⟩, line := 57, tgt := { art := ⟨10, 1⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨10, 1⟩, line := 65, tgt := { art := ⟨10, 1⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 1⟩, line := 73, tgt := { art := ⟨10, 1⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨10, 1⟩, line := 73, tgt := { art := ⟨10, 1⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨10, 1⟩, line := 75, tgt := { art := ⟨10, 1⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 1⟩, line := 75, tgt := { art := ⟨10, 1⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨10, 1⟩, line := 77, tgt := { art := ⟨10, 1⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨10, 1⟩, line := 78, tgt := { art := ⟨10, 1⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨10, 1⟩, line := 80, tgt := { art := ⟨10, 1⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 1⟩, line := 80, tgt := { art := ⟨10, 1⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨10, 1⟩, line := 82, tgt := { art := ⟨10, 1⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨10, 1⟩, line := 83, tgt := { art := ⟨10, 1⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨10, 1⟩, line := 84, tgt := { art := ⟨10, 1⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 1⟩, line := 86, tgt := { art := ⟨10, 1⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨10, 1⟩, line := 86, tgt := { art := ⟨10, 1⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨10, 1⟩, line := 92, tgt := { art := ⟨9, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 1⟩, line := 102, tgt := { art := ⟨10, 1⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨11, 0⟩, line := 12, tgt := { art := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 20, tgt := { art := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 32, tgt := { art := ⟨12, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨16, 0⟩, line := 20, tgt := { art := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 21, tgt := { art := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 1⟩, line := 3, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 1⟩, line := 3, tgt := { art := ⟨16, 1⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨16, 1⟩, line := 6, tgt := { art := ⟨16, 1⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨16, 1⟩, line := 7, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 2⟩, line := 4, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 2⟩, line := 5, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 2⟩, line := 6, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 2⟩, line := 8, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 2⟩, line := 8, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 2⟩, line := 12, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 2⟩, line := 12, tgt := { art := ⟨16, 2⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 3⟩, line := 3, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 3⟩, line := 4, tgt := { art := ⟨16, 1⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨16, 3⟩, line := 4, tgt := { art := ⟨16, 3⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨16, 3⟩, line := 5, tgt := { art := ⟨16, 1⟩ } },
  { src := ⟨16, 3⟩, line := 6, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 3⟩, line := 6, tgt := { art := ⟨16, 1⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 3⟩, line := 7, tgt := { art := ⟨16, 3⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨16, 3⟩, line := 11, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 17, tgt := { art := ⟨9, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_L23047_0_resolve : allResolve L23047.act ok_L23047_0 = true := by decide +kernel

/-- References from L23047 to L11440 that resolve (chunk 0). -/
def ok_L11440_0 : List Ref := [
  { src := ⟨10, 1⟩, line := 45, tgt := { art := ⟨16, 2⟩ } },
  { src := ⟨10, 1⟩, line := 57, tgt := { art := ⟨19, 1⟩ } },
  { src := ⟨10, 1⟩, line := 70, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨10, 1⟩, line := 89, tgt := { art := ⟨16, 2⟩ } },
  { src := ⟨10, 1⟩, line := 92, tgt := { art := ⟨16, 2⟩ } }
]

theorem ok_L11440_0_resolve : allResolve L11440.act ok_L11440_0 = true := by decide +kernel

/-- References from L23047 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨10, 1⟩, line := 97, tgt := { art := ⟨81, 1⟩ } },
  { src := ⟨10, 1⟩, line := 98, tgt := { art := ⟨81, 1⟩ } },
  { src := ⟨10, 1⟩, line := 103, tgt := { art := ⟨81, 1⟩ } },
  { src := ⟨14, 0⟩, line := 32, tgt := { art := ⟨51, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 32, tgt := { art := ⟨51, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 32, tgt := { art := ⟨51, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 32, tgt := { art := ⟨51, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 32, tgt := { art := ⟨51, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨14, 0⟩, line := 32, tgt := { art := ⟨51, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 32, tgt := { art := ⟨51, 0⟩, point := some ⟨12, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L23047 to L18215 that resolve (chunk 0). -/
def ok_L18215_0 : List Ref := [
  { src := ⟨10, 1⟩, line := 98, tgt := { art := ⟨8, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L18215_0_resolve : allResolve L18215.act ok_L18215_0 = true := by decide +kernel

/-- References from L23047 to L552059 that resolve (chunk 0). -/
def ok_L552059_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 32, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨12, 0⟩, line := 32, tgt := { art := ⟨35, 0⟩ } }
]

theorem ok_L552059_0_resolve : allResolve L552059.act ok_L552059_0 = true := by decide +kernel

/-- References from L23047 to L22817 that resolve (chunk 0). -/
def ok_L22817_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 12, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 25, tgt := { art := ⟨26, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨15, 0⟩, line := 32, tgt := { art := ⟨26, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨15, 0⟩, line := 37, tgt := { art := ⟨26, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨15, 0⟩, line := 57, tgt := { art := ⟨20, 2⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L22817_0_resolve : allResolve L22817.act ok_L22817_0 = true := by decide +kernel

/-- References from L23047 to L499296 that resolve (chunk 0). -/
def ok_L499296_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 20, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 20, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨15, 0⟩, line := 21, tgt := { art := ⟨36, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 21, tgt := { art := ⟨36, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_L499296_0_resolve : allResolve L499296.act ok_L499296_0 = true := by decide +kernel

/-- References from L23047 to L432363 that resolve (chunk 0). -/
def ok_L432363_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 55, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 55, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L432363_0_resolve : allResolve L432363.act ok_L432363_0 = true := by decide +kernel

/-- References from L23047 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 58, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

end UaLaw.Refs.L23047
