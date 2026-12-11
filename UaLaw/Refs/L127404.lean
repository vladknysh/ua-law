import UaLaw.Acts.L127404
import UaLaw.Acts.L524285

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про іпотеку". -/
namespace UaLaw.Refs.L127404
open UaLaw

/-- References from L127404 to L127404 that resolve (chunk 0). -/
def ok_L127404_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨23, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨28, 0⟩, line := 9, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨33, 0⟩, line := 3, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨35, 0⟩, line := 5, tgt := { art := ⟨35, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨35, 0⟩, line := 6, tgt := { art := ⟨35, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨36, 0⟩, line := 8, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨36, 0⟩, line := 10, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨36, 0⟩, line := 13, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨36, 0⟩, line := 14, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨38, 0⟩, line := 16, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 16, tgt := { art := ⟨42, 0⟩ } },
  { src := ⟨42, 0⟩, line := 5, tgt := { art := ⟨42, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 14, tgt := { art := ⟨47, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨49, 0⟩, line := 4, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨49, 0⟩, line := 5, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨50, 0⟩, line := 3, tgt := { art := ⟨38, 0⟩ } }
]

theorem ok_L127404_0_resolve : allResolve L127404.act ok_L127404_0 = true := by decide +kernel

/-- References from L127404 to L524285 that resolve (chunk 0). -/
def ok_L524285_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 21, tgt := { art := ⟨8, 0⟩, part := ⟨17, 0⟩ } }
]

theorem ok_L524285_0_resolve : allResolve L524285.act ok_L524285_0 = true := by decide +kernel

end UaLaw.Refs.L127404
