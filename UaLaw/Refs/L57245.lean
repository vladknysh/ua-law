import UaLaw.Acts.L57245
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про захист населення від інфекційних хвороб". -/
namespace UaLaw.Refs.L57245
open UaLaw

/-- References from L57245 to L57245 that resolve (chunk 0). -/
def ok_L57245_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 9, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 4, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 11, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 13, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 15, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 18, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 18, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 18, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 18, tgt := { art := ⟨39, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L57245_0_resolve : allResolve L57245.act ok_L57245_0 = true := by decide +kernel

/-- References from L57245 to L57245 that provably fail, each with its fault. -/
def broken_L57245 : List (Ref × Fault) := [
  ({ src := ⟨39, 0⟩, line := 18, tgt := { art := ⟨39, 0⟩, part := ⟨6, 0⟩ } }, .partRepealed)
]

theorem broken_L57245_fail : allFail L57245.act broken_L57245 = true := by decide +kernel

/-- References from L57245 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨39, 0⟩, line := 18, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

end UaLaw.Refs.L57245
