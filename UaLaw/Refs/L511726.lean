import UaLaw.Acts.L511726

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про медіацію". -/
namespace UaLaw.Refs.L511726
open UaLaw

/-- References from L511726 to L511726 that resolve (chunk 0). -/
def ok_L511726_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 15, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L511726_0_resolve : allResolve L511726.act ok_L511726_0 = true := by decide +kernel

end UaLaw.Refs.L511726
