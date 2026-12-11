import UaLaw.Acts.L471912
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про запобігання та протидію домашньому насильству". -/
namespace UaLaw.Refs.L471912
open UaLaw

/-- References from L471912 to L471912 that resolve (chunk 0). -/
def ok_L471912_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 24, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 25, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 22, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨10, 0⟩, line := 13, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨11, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨12, 0⟩, line := 14, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨13, 0⟩, line := 8, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨16, 0⟩, line := 14, tgt := { art := ⟨16, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 15, tgt := { art := ⟨16, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 16, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨25, 0⟩, line := 18, tgt := { art := ⟨25, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 18, tgt := { art := ⟨25, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 16, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 16, tgt := { art := ⟨26, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨350, 4⟩, line := 7, tgt := { art := ⟨350, 4⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } }
]

theorem ok_L471912_0_resolve : allResolve L471912.act ok_L471912_0 = true := by decide +kernel

/-- References from L471912 to KK that provably fail, each with its fault. -/
def broken_KK : List (Ref × Fault) := [
  ({ src := ⟨28, 0⟩, line := 12, tgt := { art := ⟨76, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } }, .noPoint)
]

theorem broken_KK_fail : allFail KK.act broken_KK = true := by decide +kernel

end UaLaw.Refs.L471912
