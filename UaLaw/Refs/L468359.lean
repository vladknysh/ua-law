import UaLaw.Acts.L468359
import UaLaw.Acts.L510729

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про енергетичну ефективність будівель". -/
namespace UaLaw.Refs.L468359
open UaLaw

/-- References from L468359 to L468359 that resolve (chunk 0). -/
def ok_L468359_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 13, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 1⟩, line := 25, tgt := { art := ⟨12, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 24, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 2⟩, line := 19, tgt := { art := ⟨15, 1⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L468359_0_resolve : allResolve L468359.act ok_L468359_0 = true := by decide +kernel

/-- References from L468359 to L510729 that resolve (chunk 0). -/
def ok_L510729_0 : List Ref := [
  { src := ⟨12, 1⟩, line := 4, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 1⟩, line := 4, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L510729_0_resolve : allResolve L510729.act ok_L510729_0 = true := by decide +kernel

end UaLaw.Refs.L468359
