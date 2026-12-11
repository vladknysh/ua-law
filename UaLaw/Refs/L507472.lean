import UaLaw.Acts.L507472

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про корінні народи України". -/
namespace UaLaw.Refs.L507472
open UaLaw

/-- References from L507472 to L507472 that resolve (chunk 0). -/
def ok_L507472_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L507472_0_resolve : allResolve L507472.act ok_L507472_0 = true := by decide +kernel

end UaLaw.Refs.L507472
