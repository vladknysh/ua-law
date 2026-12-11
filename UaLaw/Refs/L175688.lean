import UaLaw.Acts.L175688
import UaLaw.Acts.L341257

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про театри і театральну справу". -/
namespace UaLaw.Refs.L175688
open UaLaw

/-- References from L175688 to L175688 that resolve (chunk 0). -/
def ok_L175688_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 13, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L175688_0_resolve : allResolve L175688.act ok_L175688_0 = true := by decide +kernel

/-- References from L175688 to L341257 that resolve (chunk 0). -/
def ok_L341257_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨21, 1⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨21, 2⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨21, 3⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨21, 4⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨21, 5⟩ } }
]

theorem ok_L341257_0_resolve : allResolve L341257.act ok_L341257_0 = true := by decide +kernel

end UaLaw.Refs.L175688
