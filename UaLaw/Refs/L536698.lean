import UaLaw.Acts.L536698

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про дошкільну освіту". -/
namespace UaLaw.Refs.L536698
open UaLaw

/-- References from L536698 to L536698 that resolve (chunk 0). -/
def ok_L536698_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 15, tgt := { art := ⟨16, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 23, tgt := { art := ⟨16, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨17, 0⟩, line := 21, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 21, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 21, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 34, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 6, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L536698_0_resolve : allResolve L536698.act ok_L536698_0 = true := by decide +kernel

end UaLaw.Refs.L536698
