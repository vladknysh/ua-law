import UaLaw.Acts.L44052
import UaLaw.Acts.L499299
import UaLaw.Acts.L129651
import UaLaw.Acts.L17256

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про загальнообов'язкове державне соціальне страхування". -/
namespace UaLaw.Refs.L44052
open UaLaw

/-- References from L44052 to L44052 that resolve (chunk 0). -/
def ok_L44052_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨15, 0⟩, line := 17, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 17, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨15, 0⟩, line := 24, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨36, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨28, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨28, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨28, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨28, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨28, 0⟩, line := 16, tgt := { art := ⟨28, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨28, 0⟩, line := 16, tgt := { art := ⟨28, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨28, 0⟩, line := 20, tgt := { art := ⟨28, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 8, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 10, tgt := { art := ⟨33, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 10, tgt := { art := ⟨33, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨34, 0⟩, line := 5, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨35, 0⟩, line := 4, tgt := { art := ⟨35, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨36, 0⟩, line := 5, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨36, 0⟩, line := 58, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨36, 0⟩, line := 59, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨40, 0⟩, line := 12, tgt := { art := ⟨40, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨40, 0⟩, line := 12, tgt := { art := ⟨40, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨46, 0⟩, line := 12, tgt := { art := ⟨46, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L44052_0_resolve : allResolve L44052.act ok_L44052_0 = true := by decide +kernel

/-- References from L44052 to L499299 that resolve (chunk 0). -/
def ok_L499299_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 8, tgt := { art := ⟨20, 0⟩ } }
]

theorem ok_L499299_0_resolve : allResolve L499299.act ok_L499299_0 = true := by decide +kernel

/-- References from L44052 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨35, 0⟩, line := 7, tgt := { art := ⟨26, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

/-- References from L44052 to L17256 that resolve (chunk 0). -/
def ok_L17256_0 : List Ref := [
  { src := ⟨41, 0⟩, line := 14, tgt := { art := ⟨34, 0⟩ } }
]

theorem ok_L17256_0_resolve : allResolve L17256.act ok_L17256_0 = true := by decide +kernel

end UaLaw.Refs.L44052
