import UaLaw.Acts.L325478
import UaLaw.Acts.L343023
import UaLaw.Acts.L466159

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про захист персональних даних". -/
namespace UaLaw.Refs.L325478
open UaLaw

/-- References from L325478 to L343023 that resolve (chunk 0). -/
def ok_L343023_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L343023_0_resolve : allResolve L343023.act ok_L343023_0 = true := by decide +kernel

/-- References from L325478 to L325478 that resolve (chunk 0). -/
def ok_L325478_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 19, tgt := { art := ⟨16, 0⟩, part := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L325478_0_resolve : allResolve L325478.act ok_L325478_0 = true := by decide +kernel

/-- References from L325478 to L466159 that resolve (chunk 0). -/
def ok_L466159_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 21, tgt := { art := ⟨7, 0⟩ } }
]

theorem ok_L466159_0_resolve : allResolve L466159.act ok_L466159_0 = true := by decide +kernel

end UaLaw.Refs.L325478
