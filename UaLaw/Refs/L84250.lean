import UaLaw.Acts.L84250
import UaLaw.Acts.TsPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про службу в органах місцевого самоврядування". -/
namespace UaLaw.Refs.L84250
open UaLaw

/-- References from L84250 to L84250 that resolve (chunk 0). -/
def ok_L84250_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨20, 0⟩, line := 8, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨21, 0⟩, line := 16, tgt := { art := ⟨21, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L84250_0_resolve : allResolve L84250.act ok_L84250_0 = true := by decide +kernel

/-- References from L84250 to L84250 that provably fail, each with its fault. -/
def broken_L84250 : List (Ref × Fault) := [
  ({ src := ⟨20, 0⟩, line := 11, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } }, .partRepealed)
]

theorem broken_L84250_fail : allFail L84250.act broken_L84250 = true := by decide +kernel

/-- References from L84250 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 11, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

end UaLaw.Refs.L84250
