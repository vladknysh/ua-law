import UaLaw.Acts.L341257
import UaLaw.Acts.L525291

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про культуру". -/
namespace UaLaw.Refs.L341257
open UaLaw

/-- References from L341257 to L341257 that resolve (chunk 0). -/
def ok_L341257_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨21, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 10, tgt := { art := ⟨21, 5⟩, part := ⟨16, 0⟩ } },
  { src := ⟨21, 4⟩, line := 11, tgt := { art := ⟨21, 4⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 4⟩, line := 13, tgt := { art := ⟨21, 4⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 5⟩, line := 9, tgt := { art := ⟨21, 1⟩ } },
  { src := ⟨21, 5⟩, line := 24, tgt := { art := ⟨21, 1⟩ } },
  { src := ⟨21, 5⟩, line := 24, tgt := { art := ⟨21, 2⟩ } },
  { src := ⟨21, 5⟩, line := 24, tgt := { art := ⟨21, 3⟩ } },
  { src := ⟨21, 5⟩, line := 24, tgt := { art := ⟨21, 4⟩ } },
  { src := ⟨21, 5⟩, line := 24, tgt := { art := ⟨21, 5⟩ } }
]

theorem ok_L341257_0_resolve : allResolve L341257.act ok_L341257_0 = true := by decide +kernel

/-- References from L341257 to L525291 that resolve (chunk 0). -/
def ok_L525291_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L525291_0_resolve : allResolve L525291.act ok_L525291_0 = true := by decide +kernel

end UaLaw.Refs.L341257
