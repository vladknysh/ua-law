import UaLaw.Acts.L148833
import UaLaw.Acts.L20722

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну соціальну допомогу особам, які не мають права на пенсію, та особам з інвалідністю". -/
namespace UaLaw.Refs.L148833
open UaLaw

/-- References from L148833 to L148833 that resolve (chunk 0). -/
def ok_L148833_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 24, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 10, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L148833_0_resolve : allResolve L148833.act ok_L148833_0 = true := by decide +kernel

/-- References from L148833 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

end UaLaw.Refs.L148833
