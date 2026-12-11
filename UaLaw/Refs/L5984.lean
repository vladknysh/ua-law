import UaLaw.Acts.L5984
import UaLaw.Acts.TsPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Уповноваженого Верховної Ради України з прав людини". -/
namespace UaLaw.Refs.L5984
open UaLaw

/-- References from L5984 to L5984 that resolve (chunk 0). -/
def ok_L5984_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 34, tgt := { art := ⟨13, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨19, 1⟩, line := 5, tgt := { art := ⟨13, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨19, 1⟩, line := 6, tgt := { art := ⟨13, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨19, 1⟩, line := 7, tgt := { art := ⟨13, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨19, 1⟩, line := 8, tgt := { art := ⟨13, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨19, 1⟩, line := 10, tgt := { art := ⟨19, 1⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨19, 1⟩, line := 10, tgt := { art := ⟨13, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨19, 1⟩, line := 11, tgt := { art := ⟨13, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨19, 1⟩, line := 11, tgt := { art := ⟨19, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 1⟩, line := 12, tgt := { art := ⟨13, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨19, 1⟩, line := 13, tgt := { art := ⟨13, 0⟩, point := some ⟨8, 0⟩ } }
]

theorem ok_L5984_0_resolve : allResolve L5984.act ok_L5984_0 = true := by decide +kernel

/-- References from L5984 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

end UaLaw.Refs.L5984
