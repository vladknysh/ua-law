import UaLaw.Acts.L16459
import UaLaw.Acts.L341257

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про музеї та музейну справу". -/
namespace UaLaw.Refs.L16459
open UaLaw

/-- References from L16459 to L16459 that resolve (chunk 0). -/
def ok_L16459_0 : List Ref := [
  { src := ⟨7, 2⟩, line := 14, tgt := { art := ⟨7, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨7, 3⟩, line := 7, tgt := { art := ⟨7, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 24, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 8, tgt := { art := ⟨15, 2⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L16459_0_resolve : allResolve L16459.act ok_L16459_0 = true := by decide +kernel

/-- References from L16459 to L341257 that resolve (chunk 0). -/
def ok_L341257_0 : List Ref := [
  { src := ⟨26, 0⟩, line := 24, tgt := { art := ⟨21, 1⟩ } },
  { src := ⟨26, 0⟩, line := 24, tgt := { art := ⟨21, 2⟩ } },
  { src := ⟨26, 0⟩, line := 24, tgt := { art := ⟨21, 3⟩ } },
  { src := ⟨26, 0⟩, line := 24, tgt := { art := ⟨21, 4⟩ } },
  { src := ⟨26, 0⟩, line := 24, tgt := { art := ⟨21, 5⟩ } },
  { src := ⟨26, 0⟩, line := 26, tgt := { art := ⟨21, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L341257_0_resolve : allResolve L341257.act ok_L341257_0 = true := by decide +kernel

end UaLaw.Refs.L16459
