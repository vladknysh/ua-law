import UaLaw.Acts.L182946
import UaLaw.Acts.L471912
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про забезпечення рівних прав та можливостей жінок і чоловіків". -/
namespace UaLaw.Refs.L182946
open UaLaw

/-- References from L182946 to L182946 that resolve (chunk 0). -/
def ok_L182946_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 5⟩, line := 13, tgt := { art := ⟨21, 5⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 5⟩, line := 13, tgt := { art := ⟨21, 5⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L182946_0_resolve : allResolve L182946.act ok_L182946_0 = true := by decide +kernel

/-- References from L182946 to L471912 that resolve (chunk 0). -/
def ok_L471912_0 : List Ref := [
  { src := ⟨7, 1⟩, line := 26, tgt := { art := ⟨16, 0⟩ } }
]

theorem ok_L471912_0_resolve : allResolve L471912.act ok_L471912_0 = true := by decide +kernel

/-- References from L182946 to KK that provably fail, each with its fault. -/
def broken_KK : List (Ref × Fault) := [
  ({ src := ⟨21, 8⟩, line := 12, tgt := { art := ⟨76, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } }, .noPoint)
]

theorem broken_KK_fail : allFail KK.act broken_KK = true := by decide +kernel

end UaLaw.Refs.L182946
