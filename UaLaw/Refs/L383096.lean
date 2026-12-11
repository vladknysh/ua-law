import UaLaw.Acts.L383096
import UaLaw.Acts.L440334
import UaLaw.Acts.L386260

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про індустріальні парки". -/
namespace UaLaw.Refs.L383096
open UaLaw

/-- References from L383096 to L440334 that resolve (chunk 0). -/
def ok_L440334_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 1⟩ } },
  { src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } }
]

theorem ok_L440334_0_resolve : allResolve L440334.act ok_L440334_0 = true := by decide +kernel

/-- References from L383096 to L440334 that provably fail, each with its fault. -/
def broken_L440334 : List (Ref × Fault) := [
  ({ src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } }, .pointRepealed),
  ({ src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨32, 0⟩ } }, .pointRepealed)
]

theorem broken_L440334_fail : allFail L440334.act broken_L440334 = true := by decide +kernel

/-- References from L383096 to L386260 that resolve (chunk 0). -/
def ok_L386260_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 15, tgt := { art := ⟨18, 0⟩ } }
]

theorem ok_L386260_0_resolve : allResolve L386260.act ok_L386260_0 = true := by decide +kernel

/-- References from L383096 to L383096 that resolve (chunk 0). -/
def ok_L383096_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨16, 0⟩, line := 14, tgt := { art := ⟨14, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨16, 1⟩, line := 4, tgt := { art := ⟨37, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L383096_0_resolve : allResolve L383096.act ok_L383096_0 = true := by decide +kernel

end UaLaw.Refs.L383096
