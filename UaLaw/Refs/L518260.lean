import UaLaw.Acts.L518260
import UaLaw.Acts.L129651

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про щомісячну грошову виплату деяким категоріям громадян". -/
namespace UaLaw.Refs.L518260
open UaLaw

/-- References from L518260 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨114, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

/-- References from L518260 to L518260 that resolve (chunk 0). -/
def ok_L518260_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 7, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L518260_0_resolve : allResolve L518260.act ok_L518260_0 = true := by decide +kernel

/-- References from L518260 to L518260 that provably fail, each with its fault. -/
def broken_L518260 : List (Ref × Fault) := [
  ({ src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } }, .noPoint)
]

theorem broken_L518260_fail : allFail L518260.act broken_L518260 = true := by decide +kernel

end UaLaw.Refs.L518260
