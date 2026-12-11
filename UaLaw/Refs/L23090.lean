import UaLaw.Acts.L23090

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про товарні біржі". -/
namespace UaLaw.Refs.L23090
open UaLaw

/-- References from L23090 to L23090 that resolve (chunk 0). -/
def ok_L23090_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 12, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨9, 0⟩, line := 33, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 33, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 8, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 1⟩, line := 33, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨15, 0⟩, line := 19, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨20, 0⟩, line := 7, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 9, tgt := { art := ⟨20, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_L23090_0_resolve : allResolve L23090.act ok_L23090_0 = true := by decide +kernel

/-- References from L23090 to L23090 that provably fail, each with its fault. -/
def broken_L23090 : List (Ref × Fault) := [
  ({ src := ⟨9, 0⟩, line := 13, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } }, .noPoint),
  ({ src := ⟨11, 0⟩, line := 12, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } }, .noPoint)
]

theorem broken_L23090_fail : allFail L23090.act broken_L23090 = true := by decide +kernel

end UaLaw.Refs.L23090
