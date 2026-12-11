import UaLaw.Acts.L150905
import UaLaw.Acts.TsPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Центральну виборчу комісію". -/
namespace UaLaw.Refs.L150905
open UaLaw

/-- References from L150905 to L150905 that resolve (chunk 0). -/
def ok_L150905_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 12, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 12, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 12, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 13, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨14, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨14, 0⟩, line := 25, tgt := { art := ⟨14, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 45, tgt := { art := ⟨14, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨30, 0⟩, line := 15, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 15, tgt := { art := ⟨7, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨30, 0⟩, line := 26, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨30, 0⟩, line := 26, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 26, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨30, 0⟩, line := 26, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨30, 0⟩, line := 26, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨30, 0⟩, line := 26, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨30, 0⟩, line := 26, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨30, 0⟩, line := 26, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨30, 0⟩, line := 26, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨30, 0⟩, line := 28, tgt := { art := ⟨30, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨30, 0⟩, line := 30, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨30, 0⟩, line := 30, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨30, 0⟩, line := 32, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨31, 0⟩, line := 7, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 9, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 10, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨35, 0⟩, line := 3, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 9, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 9, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨37, 0⟩, line := 9, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨37, 0⟩, line := 9, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨37, 0⟩, line := 9, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨10, 0⟩ } }
]

theorem ok_L150905_0_resolve : allResolve L150905.act ok_L150905_0 = true := by decide +kernel

/-- References from L150905 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨30, 0⟩, line := 20, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

end UaLaw.Refs.L150905
