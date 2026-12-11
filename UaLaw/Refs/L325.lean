import UaLaw.Acts.L325
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про оренду землі". -/
namespace UaLaw.Refs.L325
open UaLaw

/-- References from L325 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 5, tgt := { art := ⟨17, 2⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨120, 0⟩, part := ⟨16, 0⟩ } },
  { src := ⟨8, 0⟩, line := 8, tgt := { art := ⟨120, 1⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨135, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨136, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨137, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨138, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨139, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨135, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨130, 1⟩ } },
  { src := ⟨31, 0⟩, line := 21, tgt := { art := ⟨148, 1⟩ } },
  { src := ⟨32, 1⟩, line := 5, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨32, 2⟩, line := 3, tgt := { art := ⟨126, 1⟩ } },
  { src := ⟨33, 0⟩, line := 7, tgt := { art := ⟨122, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from L325 to L325 that resolve (chunk 0). -/
def ok_L325_0 : List Ref := [
  { src := ⟨8, 1⟩, line := 3, tgt := { art := ⟨8, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 2⟩, line := 6, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨8, 2⟩, line := 6, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨31, 0⟩, line := 7, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨32, 1⟩, line := 5, tgt := { art := ⟨32, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨33, 0⟩, line := 8, tgt := { art := ⟨33, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨33, 0⟩, line := 8, tgt := { art := ⟨33, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L325_0_resolve : allResolve L325.act ok_L325_0 = true := by decide +kernel

end UaLaw.Refs.L325
