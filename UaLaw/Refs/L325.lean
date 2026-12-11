import UaLaw.Acts.L325
import UaLaw.Acts.ZK
import UaLaw.Acts.L443589
import UaLaw.Acts.L379944
import UaLaw.Acts.L308521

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

/-- References from L325 to L443589 that resolve (chunk 0). -/
def ok_L443589_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 16, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L443589_0_resolve : allResolve L443589.act ok_L443589_0 = true := by decide +kernel

/-- References from L325 to L379944 that resolve (chunk 0). -/
def ok_L379944_0 : List Ref := [
  { src := ⟨31, 0⟩, line := 15, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨14, 1⟩ } }
]

theorem ok_L379944_0_resolve : allResolve L379944.act ok_L379944_0 = true := by decide +kernel

/-- References from L325 to L308521 that resolve (chunk 0). -/
def ok_L308521_0 : List Ref := [
  { src := ⟨32, 1⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L308521_0_resolve : allResolve L308521.act ok_L308521_0 = true := by decide +kernel

end UaLaw.Refs.L325
