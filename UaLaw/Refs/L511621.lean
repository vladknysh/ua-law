import UaLaw.Acts.L511621

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про мультимодальні перевезення". -/
namespace UaLaw.Refs.L511621
open UaLaw

/-- References from L511621 to L511621 that resolve (chunk 0). -/
def ok_L511621_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L511621_0_resolve : allResolve L511621.act ok_L511621_0 = true := by decide +kernel

end UaLaw.Refs.L511621
