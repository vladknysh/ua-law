import UaLaw.Acts.L351392

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про волонтерську діяльність". -/
namespace UaLaw.Refs.L351392
open UaLaw

/-- References from L351392 to L351392 that resolve (chunk 0). -/
def ok_L351392_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 14, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 18, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 15, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 16, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L351392_0_resolve : allResolve L351392.act ok_L351392_0 = true := by decide +kernel

end UaLaw.Refs.L351392
