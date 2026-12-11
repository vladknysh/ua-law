import UaLaw.Acts.L510729

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про енергетичну ефективність". -/
namespace UaLaw.Refs.L510729
open UaLaw

/-- References from L510729 to L510729 that resolve (chunk 0). -/
def ok_L510729_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 15, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 10, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 10, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 32, tgt := { art := ⟨9, 0⟩, part := ⟨7, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 40, tgt := { art := ⟨10, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L510729_0_resolve : allResolve L510729.act ok_L510729_0 = true := by decide +kernel

/-- References from L510729 to L510729 that provably fail, each with its fault. -/
def broken_L510729 : List (Ref × Fault) := [
  ({ src := ⟨6, 0⟩, line := 16, tgt := { art := ⟨21, 0⟩, point := some ⟨6, 0⟩ } }, .noPoint)
]

theorem broken_L510729_fail : allFail L510729.act broken_L510729 = true := by decide +kernel

end UaLaw.Refs.L510729
