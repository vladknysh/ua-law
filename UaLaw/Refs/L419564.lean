import UaLaw.Acts.L419564

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Національну гвардію України". -/
namespace UaLaw.Refs.L419564
open UaLaw

/-- References from L419564 to L419564 that resolve (chunk 0). -/
def ok_L419564_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 36, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 18, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨18, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨21, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L419564_0_resolve : allResolve L419564.act ok_L419564_0 = true := by decide +kernel

end UaLaw.Refs.L419564
