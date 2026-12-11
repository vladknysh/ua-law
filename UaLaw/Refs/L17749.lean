import UaLaw.Acts.L17749
import UaLaw.Acts.L341257

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про бібліотеки і бібліотечну справу". -/
namespace UaLaw.Refs.L17749
open UaLaw

/-- References from L17749 to L341257 that resolve (chunk 0). -/
def ok_L341257_0 : List Ref := [
  { src := ⟨24, 0⟩, line := 6, tgt := { art := ⟨21, 1⟩ } },
  { src := ⟨24, 0⟩, line := 6, tgt := { art := ⟨21, 2⟩ } },
  { src := ⟨24, 0⟩, line := 6, tgt := { art := ⟨21, 3⟩ } },
  { src := ⟨24, 0⟩, line := 6, tgt := { art := ⟨21, 4⟩ } },
  { src := ⟨24, 0⟩, line := 6, tgt := { art := ⟨21, 5⟩ } }
]

theorem ok_L341257_0_resolve : allResolve L341257.act ok_L341257_0 = true := by decide +kernel

/-- References from L17749 to L17749 that resolve (chunk 0). -/
def ok_L17749_0 : List Ref := [
  { src := ⟨30, 0⟩, line := 6, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L17749_0_resolve : allResolve L17749.act ok_L17749_0 = true := by decide +kernel

end UaLaw.Refs.L17749
