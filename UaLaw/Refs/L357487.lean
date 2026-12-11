import UaLaw.Acts.L357487
import UaLaw.Acts.ZK
import UaLaw.Acts.L379944

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний земельний кадастр". -/
namespace UaLaw.Refs.L357487
open UaLaw

/-- References from L357487 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 20, tgt := { art := ⟨17, 2⟩ } },
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨79, 1⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨107, 0⟩ } },
  { src := ⟨21, 0⟩, line := 29, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨24, 0⟩, line := 16, tgt := { art := ⟨118, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 29, tgt := { art := ⟨20, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨28, 0⟩, line := 36, tgt := { art := ⟨147, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from L357487 to L357487 that resolve (chunk 0). -/
def ok_L357487_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 14, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 29, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 8, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨24, 0⟩, line := 33, tgt := { art := ⟨24, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨24, 0⟩, line := 44, tgt := { art := ⟨24, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨26, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨28, 0⟩, line := 27, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨29, 0⟩, line := 19, tgt := { art := ⟨29, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨32, 0⟩, line := 13, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 14, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨34, 0⟩, line := 23, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨36, 0⟩, line := 3, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨36, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨36, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨36, 0⟩, line := 3, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨36, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨36, 0⟩, line := 4, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨36, 0⟩, line := 9, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 24, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 40, tgt := { art := ⟨38, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨38, 0⟩, line := 42, tgt := { art := ⟨36, 0⟩ } }
]

theorem ok_L357487_0_resolve : allResolve L357487.act ok_L357487_0 = true := by decide +kernel

/-- References from L357487 to L379944 that resolve (chunk 0). -/
def ok_L379944_0 : List Ref := [
  { src := ⟨24, 0⟩, line := 18, tgt := { art := ⟨14, 1⟩ } }
]

theorem ok_L379944_0_resolve : allResolve L379944.act ok_L379944_0 = true := by decide +kernel

end UaLaw.Refs.L357487
