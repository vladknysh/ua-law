import UaLaw.Acts.L357418

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості оренди об'єктів паливно-енергетичного комплексу, що перебувають у державній власності". -/
namespace UaLaw.Refs.L357418
open UaLaw

/-- References from L357418 to L357418 that resolve (chunk 0). -/
def ok_L357418_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 39, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L357418_0_resolve : allResolve L357418.act ok_L357418_0 = true := by decide +kernel

end UaLaw.Refs.L357418
