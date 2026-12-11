import UaLaw.Acts.L83389

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про акредитацію органів з оцінки відповідності". -/
namespace UaLaw.Refs.L83389
open UaLaw

/-- References from L83389 to L83389 that resolve (chunk 0). -/
def ok_L83389_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 3⟩, line := 13, tgt := { art := ⟨6, 3⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 3⟩, line := 13, tgt := { art := ⟨6, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 3⟩, line := 15, tgt := { art := ⟨6, 4⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 4⟩, line := 5, tgt := { art := ⟨6, 1⟩ } },
  { src := ⟨6, 4⟩, line := 9, tgt := { art := ⟨6, 1⟩ } },
  { src := ⟨10, 0⟩, line := 19, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 19, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 17, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L83389_0_resolve : allResolve L83389.act ok_L83389_0 = true := by decide +kernel

end UaLaw.Refs.L83389
