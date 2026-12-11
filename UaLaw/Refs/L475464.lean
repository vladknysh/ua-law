import UaLaw.Acts.L475464

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про дипломатичну службу". -/
namespace UaLaw.Refs.L475464
open UaLaw

/-- References from L475464 to L475464 that resolve (chunk 0). -/
def ok_L475464_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨16, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 12, tgt := { art := ⟨16, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 6, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 9, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 10, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨22, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 6, tgt := { art := ⟨18, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 8, tgt := { art := ⟨25, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨23, 0⟩, line := 4, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 14, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 18, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨28, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨28, 0⟩, line := 8, tgt := { art := ⟨21, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨28, 0⟩, line := 9, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨34, 0⟩, line := 8, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L475464_0_resolve : allResolve L475464.act ok_L475464_0 = true := by decide +kernel

end UaLaw.Refs.L475464
