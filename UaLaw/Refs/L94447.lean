import UaLaw.Acts.L94447
import UaLaw.Acts.KpN
import UaLaw.Acts.LK
import UaLaw.Acts.VK
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 2002 рік". -/
namespace UaLaw.Refs.L94447
open UaLaw

/-- References from L94447 to L94447 that resolve (chunk 0). -/
def ok_L94447_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨32, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨32, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨32, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨32, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨32, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨32, 0⟩, line := 9, tgt := { art := ⟨8, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨32, 0⟩, line := 10, tgt := { art := ⟨8, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨32, 0⟩, line := 10, tgt := { art := ⟨15, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨32, 0⟩, line := 11, tgt := { art := ⟨8, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨32, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨32, 0⟩, line := 13, tgt := { art := ⟨8, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨32, 0⟩, line := 14, tgt := { art := ⟨8, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨32, 0⟩, line := 15, tgt := { art := ⟨8, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨32, 0⟩, line := 16, tgt := { art := ⟨31, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 17, tgt := { art := ⟨31, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 18, tgt := { art := ⟨8, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨32, 0⟩, line := 19, tgt := { art := ⟨8, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨32, 0⟩, line := 20, tgt := { art := ⟨8, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨32, 0⟩, line := 20, tgt := { art := ⟨8, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨32, 0⟩, line := 21, tgt := { art := ⟨8, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨32, 0⟩, line := 22, tgt := { art := ⟨8, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨32, 0⟩, line := 23, tgt := { art := ⟨8, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨32, 0⟩, line := 24, tgt := { art := ⟨15, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 25, tgt := { art := ⟨15, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 26, tgt := { art := ⟨15, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨32, 0⟩, line := 26, tgt := { art := ⟨15, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨32, 0⟩, line := 26, tgt := { art := ⟨15, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨32, 0⟩, line := 26, tgt := { art := ⟨15, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨32, 0⟩, line := 26, tgt := { art := ⟨15, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨32, 0⟩, line := 26, tgt := { art := ⟨15, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨32, 0⟩, line := 27, tgt := { art := ⟨15, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨32, 0⟩, line := 28, tgt := { art := ⟨15, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨32, 0⟩, line := 29, tgt := { art := ⟨31, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨32, 0⟩, line := 30, tgt := { art := ⟨31, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨32, 0⟩, line := 30, tgt := { art := ⟨31, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨32, 0⟩, line := 31, tgt := { art := ⟨31, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨32, 0⟩, line := 32, tgt := { art := ⟨31, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨32, 0⟩, line := 33, tgt := { art := ⟨8, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨32, 0⟩, line := 34, tgt := { art := ⟨31, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨32, 0⟩, line := 35, tgt := { art := ⟨15, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨32, 0⟩, line := 36, tgt := { art := ⟨8, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨33, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 8, tgt := { art := ⟨43, 0⟩ } },
  { src := ⟨44, 0⟩, line := 3, tgt := { art := ⟨45, 0⟩ } }
]

theorem ok_L94447_0_resolve : allResolve L94447.act ok_L94447_0 = true := by decide +kernel

/-- References from L94447 to KpN that provably fail, each with its fault. -/
def broken_KpN : List (Ref × Fault) := [
  ({ src := ⟨55, 0⟩, line := 9, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }, .noPoint)
]

theorem broken_KpN_fail : allFail KpN.act broken_KpN = true := by decide +kernel

/-- References from L94447 to LK that resolve (chunk 0). -/
def ok_LK_0 : List Ref := [
  { src := ⟨55, 0⟩, line := 10, tgt := { art := ⟨91, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 10, tgt := { art := ⟨91, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_LK_0_resolve : allResolve LK.act ok_LK_0 = true := by decide +kernel

/-- References from L94447 to VK that provably fail, each with its fault. -/
def broken_VK : List (Ref × Fault) := [
  ({ src := ⟨55, 0⟩, line := 12, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } }, .articleRepealed),
  ({ src := ⟨55, 0⟩, line := 12, tgt := { art := ⟨32, 0⟩, part := ⟨2, 0⟩ } }, .articleRepealed),
  ({ src := ⟨55, 0⟩, line := 12, tgt := { art := ⟨32, 0⟩, part := ⟨6, 0⟩ } }, .articleRepealed)
]

theorem broken_VK_fail : allFail VK.act broken_VK = true := by decide +kernel

/-- References from L94447 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨55, 0⟩, line := 31, tgt := { art := ⟨209, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L94447
