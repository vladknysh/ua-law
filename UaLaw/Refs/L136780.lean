import UaLaw.Acts.L136780
import UaLaw.Acts.L57563
import UaLaw.Acts.L23047
import UaLaw.Acts.ZK
import UaLaw.Acts.L20592
import UaLaw.Acts.VK
import UaLaw.Acts.L16459
import UaLaw.Acts.L17749
import UaLaw.Acts.L8999
import UaLaw.Acts.L65020
import UaLaw.Acts.L82435
import UaLaw.Acts.L23176
import UaLaw.Acts.L325
import UaLaw.Acts.L41801
import UaLaw.Acts.L23259
import UaLaw.Acts.L77675
import UaLaw.Acts.L16387
import UaLaw.Acts.L22253
import UaLaw.Acts.L48664

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 2004 рік". -/
namespace UaLaw.Refs.L136780
open UaLaw

/-- References from L136780 to L57563 that resolve (chunk 0). -/
def ok_L57563_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨80, 0⟩, line := 28, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L57563_0_resolve : allResolve L57563.act ok_L57563_0 = true := by decide +kernel

/-- References from L136780 to L136780 that resolve (chunk 0). -/
def ok_L136780_0 : List Ref := [
  { src := ⟨10, 903⟩, line := 3, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨23, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨26, 0⟩, line := 2, tgt := { art := ⟨22, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 2, tgt := { art := ⟨23, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 2, tgt := { art := ⟨23, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 2, tgt := { art := ⟨23, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨51, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨51, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨51, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨51, 0⟩, line := 6, tgt := { art := ⟨14, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨51, 0⟩, line := 7, tgt := { art := ⟨14, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨51, 0⟩, line := 8, tgt := { art := ⟨14, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨51, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨51, 0⟩, line := 10, tgt := { art := ⟨14, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨51, 0⟩, line := 11, tgt := { art := ⟨14, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨51, 0⟩, line := 12, tgt := { art := ⟨14, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨51, 0⟩, line := 13, tgt := { art := ⟨14, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨51, 0⟩, line := 14, tgt := { art := ⟨14, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨51, 0⟩, line := 15, tgt := { art := ⟨14, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨51, 0⟩, line := 16, tgt := { art := ⟨14, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨51, 0⟩, line := 17, tgt := { art := ⟨14, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨51, 0⟩, line := 18, tgt := { art := ⟨14, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨51, 0⟩, line := 19, tgt := { art := ⟨14, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨51, 0⟩, line := 20, tgt := { art := ⟨14, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨51, 0⟩, line := 21, tgt := { art := ⟨14, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨51, 0⟩, line := 22, tgt := { art := ⟨14, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨51, 0⟩, line := 23, tgt := { art := ⟨14, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨51, 0⟩, line := 23, tgt := { art := ⟨14, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨51, 0⟩, line := 24, tgt := { art := ⟨14, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨51, 0⟩, line := 25, tgt := { art := ⟨14, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨51, 0⟩, line := 26, tgt := { art := ⟨14, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨51, 0⟩, line := 27, tgt := { art := ⟨14, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨51, 0⟩, line := 28, tgt := { art := ⟨14, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨51, 0⟩, line := 29, tgt := { art := ⟨23, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨51, 0⟩, line := 30, tgt := { art := ⟨23, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨51, 0⟩, line := 30, tgt := { art := ⟨23, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨51, 0⟩, line := 30, tgt := { art := ⟨23, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨51, 0⟩, line := 31, tgt := { art := ⟨23, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨51, 0⟩, line := 32, tgt := { art := ⟨23, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨51, 0⟩, line := 33, tgt := { art := ⟨50, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨51, 0⟩, line := 34, tgt := { art := ⟨50, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨51, 0⟩, line := 35, tgt := { art := ⟨50, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨51, 0⟩, line := 36, tgt := { art := ⟨50, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨51, 0⟩, line := 36, tgt := { art := ⟨50, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨51, 0⟩, line := 37, tgt := { art := ⟨50, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨51, 0⟩, line := 38, tgt := { art := ⟨50, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨51, 0⟩, line := 39, tgt := { art := ⟨50, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨51, 0⟩, line := 40, tgt := { art := ⟨14, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨51, 0⟩, line := 40, tgt := { art := ⟨14, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨51, 0⟩, line := 41, tgt := { art := ⟨50, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨51, 0⟩, line := 41, tgt := { art := ⟨50, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨51, 0⟩, line := 42, tgt := { art := ⟨14, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨51, 0⟩, line := 43, tgt := { art := ⟨14, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨51, 0⟩, line := 44, tgt := { art := ⟨14, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨51, 0⟩, line := 45, tgt := { art := ⟨23, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨71, 0⟩, line := 2, tgt := { art := ⟨98, 0⟩ } },
  { src := ⟨75, 0⟩, line := 6, tgt := { art := ⟨75, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L136780_0_resolve : allResolve L136780.act ok_L136780_0 = true := by decide +kernel

/-- References from L136780 to L23047 that resolve (chunk 0). -/
def ok_L23047_0 : List Ref := [
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨80, 0⟩, line := 44, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L23047_0_resolve : allResolve L23047.act ok_L23047_0 = true := by decide +kernel

/-- References from L136780 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨75, 0⟩, line := 6, tgt := { art := ⟨149, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from L136780 to L20592 that resolve (chunk 0). -/
def ok_L20592_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 5, tgt := { art := ⟨28, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L20592_0_resolve : allResolve L20592.act ok_L20592_0 = true := by decide +kernel

/-- References from L136780 to VK that provably fail, each with its fault. -/
def broken_VK : List (Ref × Fault) := [
  ({ src := ⟨80, 0⟩, line := 9, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } }, .articleRepealed),
  ({ src := ⟨80, 0⟩, line := 9, tgt := { art := ⟨32, 0⟩, part := ⟨2, 0⟩ } }, .articleRepealed),
  ({ src := ⟨80, 0⟩, line := 9, tgt := { art := ⟨32, 0⟩, part := ⟨6, 0⟩ } }, .articleRepealed)
]

theorem broken_VK_fail : allFail VK.act broken_VK = true := by decide +kernel

/-- References from L136780 to L16459 that resolve (chunk 0). -/
def ok_L16459_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 12, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L16459_0_resolve : allResolve L16459.act ok_L16459_0 = true := by decide +kernel

/-- References from L136780 to L17749 that resolve (chunk 0). -/
def ok_L17749_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 13, tgt := { art := ⟨30, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L17749_0_resolve : allResolve L17749.act ok_L17749_0 = true := by decide +kernel

/-- References from L136780 to L8999 that resolve (chunk 0). -/
def ok_L8999_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L8999_0_resolve : allResolve L8999.act ok_L8999_0 = true := by decide +kernel

/-- References from L136780 to L65020 that resolve (chunk 0). -/
def ok_L65020_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 16, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨80, 0⟩, line := 16, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨80, 0⟩, line := 65, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨80, 0⟩, line := 65, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L65020_0_resolve : allResolve L65020.act ok_L65020_0 = true := by decide +kernel

/-- References from L136780 to L82435 that resolve (chunk 0). -/
def ok_L82435_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 20, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨80, 0⟩, line := 20, tgt := { art := ⟨25, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨80, 0⟩, line := 65, tgt := { art := ⟨25, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L82435_0_resolve : allResolve L82435.act ok_L82435_0 = true := by decide +kernel

/-- References from L136780 to L23176 that resolve (chunk 0). -/
def ok_L23176_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 23, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L23176_0_resolve : allResolve L23176.act ok_L23176_0 = true := by decide +kernel

/-- References from L136780 to L23176 that provably fail, each with its fault. -/
def broken_L23176 : List (Ref × Fault) := [
  ({ src := ⟨80, 0⟩, line := 23, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } }, .partRepealed)
]

theorem broken_L23176_fail : allFail L23176.act broken_L23176 = true := by decide +kernel

/-- References from L136780 to L325 that provably fail, each with its fault. -/
def broken_L325 : List (Ref × Fault) := [
  ({ src := ⟨80, 0⟩, line := 24, tgt := { art := ⟨21, 0⟩, part := ⟨4, 0⟩ } }, .partRepealed)
]

theorem broken_L325_fail : allFail L325.act broken_L325 = true := by decide +kernel

/-- References from L136780 to L41801 that resolve (chunk 0). -/
def ok_L41801_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 25, tgt := { art := ⟨44, 0⟩ } }
]

theorem ok_L41801_0_resolve : allResolve L41801.act ok_L41801_0 = true := by decide +kernel

/-- References from L136780 to L23259 that resolve (chunk 0). -/
def ok_L23259_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 29, tgt := { art := ⟨47, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L23259_0_resolve : allResolve L23259.act ok_L23259_0 = true := by decide +kernel

/-- References from L136780 to L77675 that resolve (chunk 0). -/
def ok_L77675_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 35, tgt := { art := ⟨56, 0⟩, part := ⟨8, 0⟩ } }
]

theorem ok_L77675_0_resolve : allResolve L77675.act ok_L77675_0 = true := by decide +kernel

/-- References from L136780 to L16387 that resolve (chunk 0). -/
def ok_L16387_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 36, tgt := { art := ⟨25, 0⟩ } }
]

theorem ok_L16387_0_resolve : allResolve L16387.act ok_L16387_0 = true := by decide +kernel

/-- References from L136780 to L22253 that resolve (chunk 0). -/
def ok_L22253_0 : List Ref := [
  { src := ⟨80, 0⟩, line := 47, tgt := { art := ⟨19, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L22253_0_resolve : allResolve L22253.act ok_L22253_0 = true := by decide +kernel

/-- References from L136780 to L48664 that provably fail, each with its fault. -/
def broken_L48664 : List (Ref × Fault) := [
  ({ src := ⟨80, 0⟩, line := 69, tgt := { art := ⟨1, 0⟩ } }, .articleRepealed)
]

theorem broken_L48664_fail : allFail L48664.act broken_L48664 = true := by decide +kernel

end UaLaw.Refs.L136780
