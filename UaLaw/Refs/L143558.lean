import UaLaw.Acts.L143558

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про закордонних українців". -/
namespace UaLaw.Refs.L143558
open UaLaw

/-- References from L143558 to L143558 that resolve (chunk 0). -/
def ok_L143558_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 10, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 10, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_L143558_0_resolve : allResolve L143558.act ok_L143558_0 = true := by decide +kernel

end UaLaw.Refs.L143558
