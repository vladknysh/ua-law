import UaLaw.Acts.L383703
import UaLaw.Acts.L433082

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про адвокатуру та адвокатську діяльність". -/
namespace UaLaw.Refs.L383703
open UaLaw

/-- References from L383703 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

/-- References from L383703 to L383703 that resolve (chunk 0). -/
def ok_L383703_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 11, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 21, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 23, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 23, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 23, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨31, 0⟩, line := 5, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨31, 0⟩, line := 14, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨31, 0⟩, line := 15, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 15, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨31, 0⟩, line := 16, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨31, 0⟩, line := 20, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨31, 0⟩, line := 21, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 22, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨31, 0⟩, line := 24, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨32, 0⟩, line := 17, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 18, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 18, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨32, 0⟩, line := 19, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨32, 0⟩, line := 19, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨32, 0⟩, line := 20, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨32, 0⟩, line := 20, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨32, 0⟩, line := 21, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨32, 0⟩, line := 21, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨32, 0⟩, line := 23, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨32, 0⟩, line := 23, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨32, 0⟩, line := 23, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨59, 0⟩, line := 5, tgt := { art := ⟨59, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨59, 0⟩, line := 9, tgt := { art := ⟨59, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨60, 0⟩, line := 3, tgt := { art := ⟨60, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L383703_0_resolve : allResolve L383703.act ok_L383703_0 = true := by decide +kernel

end UaLaw.Refs.L383703
