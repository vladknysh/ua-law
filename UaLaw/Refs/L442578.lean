import UaLaw.Acts.L442578

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про увічнення перемоги над нацизмом у Другій світовій війні 1939-1945 років". -/
namespace UaLaw.Refs.L442578
open UaLaw

/-- References from L442578 to L442578 that resolve (chunk 0). -/
def ok_L442578_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L442578_0_resolve : allResolve L442578.act ok_L442578_0 = true := by decide +kernel

end UaLaw.Refs.L442578
