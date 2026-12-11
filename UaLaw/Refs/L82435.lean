import UaLaw.Acts.L82435
import UaLaw.Acts.L20722
import UaLaw.Acts.SK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про охорону дитинства". -/
namespace UaLaw.Refs.L82435
open UaLaw

/-- References from L82435 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 43, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨19, 0⟩, line := 23, tgt := { art := ⟨10, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

/-- References from L82435 to L82435 that resolve (chunk 0). -/
def ok_L82435_0 : List Ref := [
  { src := ⟨10, 1⟩, line := 13, tgt := { art := ⟨10, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 1⟩, line := 14, tgt := { art := ⟨10, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 1⟩, line := 15, tgt := { art := ⟨10, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 14, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 26, tgt := { art := ⟨13, 0⟩, part := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨20, 1⟩, line := 4, tgt := { art := ⟨20, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 7, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L82435_0_resolve : allResolve L82435.act ok_L82435_0 = true := by decide +kernel

/-- References from L82435 to SK that resolve (chunk 0). -/
def ok_SK_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨177, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 7, tgt := { art := ⟨177, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 17, tgt := { art := ⟨177, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_SK_0_resolve : allResolve SK.act ok_SK_0 = true := by decide +kernel

end UaLaw.Refs.L82435
