import UaLaw.Acts.L423625
import UaLaw.Acts.TsK
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про забезпечення прав і свобод громадян та правовий режим на тимчасово окупованій території України". -/
namespace UaLaw.Refs.L423625
open UaLaw

/-- References from L423625 to L423625 that resolve (chunk 0). -/
def ok_L423625_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 13, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨11, 1⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 1⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 1⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 1⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 1⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 1⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 1⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 1⟩, line := 6, tgt := { art := ⟨13, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 1⟩, line := 6, tgt := { art := ⟨13, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 1⟩, line := 7, tgt := { art := ⟨13, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 1⟩, line := 7, tgt := { art := ⟨13, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 1⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 11, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 12, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 14, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L423625_0_resolve : allResolve L423625.act ok_L423625_0 = true := by decide +kernel

/-- References from L423625 to L423625 that provably fail, each with its fault. -/
def broken_L423625 : List (Ref × Fault) := [
  ({ src := ⟨15, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } }, .partRepealed)
]

theorem broken_L423625_fail : allFail L423625.act broken_L423625 = true := by decide +kernel

/-- References from L423625 to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨215, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

/-- References from L423625 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 17, tgt := { art := ⟨96, 4⟩, part := ⟨2, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L423625
