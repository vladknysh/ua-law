import UaLaw.Acts.L64061
import UaLaw.Acts.L9419
import UaLaw.Acts.L442578
import UaLaw.Acts.L341257

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про охорону культурної спадщини". -/
namespace UaLaw.Refs.L64061
open UaLaw

/-- References from L64061 to L9419 that resolve (chunk 0). -/
def ok_L9419_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 20, tgt := { art := ⟨32, 0⟩ } }
]

theorem ok_L9419_0_resolve : allResolve L9419.act ok_L9419_0 = true := by decide +kernel

/-- References from L64061 to L442578 that resolve (chunk 0). -/
def ok_L442578_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨15, 1⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨15, 1⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L442578_0_resolve : allResolve L442578.act ok_L442578_0 = true := by decide +kernel

/-- References from L64061 to L64061 that resolve (chunk 0). -/
def ok_L64061_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 14, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 1⟩, line := 10, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 54, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 8, tgt := { art := ⟨15, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 11, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 13, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 72, tgt := { art := ⟨32, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 72, tgt := { art := ⟨32, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨33, 1⟩, line := 8, tgt := { art := ⟨33, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 3⟩, line := 5, tgt := { art := ⟨33, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨37, 4⟩, line := 18, tgt := { art := ⟨37, 4⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨37, 4⟩, line := 18, tgt := { art := ⟨37, 4⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨37, 4⟩, line := 18, tgt := { art := ⟨37, 4⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨38, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨38, 0⟩, line := 4, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨44, 0⟩ } },
  { src := ⟨45, 0⟩, line := 5, tgt := { art := ⟨44, 0⟩ } },
  { src := ⟨45, 0⟩, line := 6, tgt := { art := ⟨45, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨45, 0⟩, line := 7, tgt := { art := ⟨44, 0⟩ } }
]

theorem ok_L64061_0_resolve : allResolve L64061.act ok_L64061_0 = true := by decide +kernel

/-- References from L64061 to L341257 that resolve (chunk 0). -/
def ok_L341257_0 : List Ref := [
  { src := ⟨33, 2⟩, line := 9, tgt := { art := ⟨21, 1⟩ } },
  { src := ⟨33, 2⟩, line := 9, tgt := { art := ⟨21, 2⟩ } },
  { src := ⟨33, 2⟩, line := 9, tgt := { art := ⟨21, 3⟩ } },
  { src := ⟨33, 2⟩, line := 9, tgt := { art := ⟨21, 4⟩ } },
  { src := ⟨33, 2⟩, line := 9, tgt := { art := ⟨21, 5⟩ } }
]

theorem ok_L341257_0_resolve : allResolve L341257.act ok_L341257_0 = true := by decide +kernel

end UaLaw.Refs.L64061
