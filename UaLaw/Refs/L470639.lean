import UaLaw.Acts.L470639

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основні засади забезпечення кібербезпеки України". -/
namespace UaLaw.Refs.L470639
open UaLaw

/-- References from L470639 to L470639 that resolve (chunk 0). -/
def ok_L470639_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 9, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L470639_0_resolve : allResolve L470639.act ok_L470639_0 = true := by decide +kernel

end UaLaw.Refs.L470639
