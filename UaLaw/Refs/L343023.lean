import UaLaw.Acts.L343023
import UaLaw.Acts.BK
import UaLaw.Acts.L507729

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про доступ до публічної інформації". -/
namespace UaLaw.Refs.L343023
open UaLaw

/-- References from L343023 to BK that resolve (chunk 0). -/
def ok_BK_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 14, tgt := { art := ⟨31, 0⟩ } }
]

theorem ok_BK_0_resolve : allResolve BK.act ok_BK_0 = true := by decide +kernel

/-- References from L343023 to L507729 that resolve (chunk 0). -/
def ok_L507729_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 14, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L507729_0_resolve : allResolve L507729.act ok_L507729_0 = true := by decide +kernel

/-- References from L343023 to L343023 that resolve (chunk 0). -/
def ok_L343023_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 14, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 27, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 27, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 29, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨21, 0⟩, line := 6, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 6, tgt := { art := ⟨21, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 6, tgt := { art := ⟨21, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 6, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨22, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨23, 0⟩, line := 10, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨24, 0⟩, line := 7, tgt := { art := ⟨15, 0⟩ } }
]

theorem ok_L343023_0_resolve : allResolve L343023.act ok_L343023_0 = true := by decide +kernel

end UaLaw.Refs.L343023
