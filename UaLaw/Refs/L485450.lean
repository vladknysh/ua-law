import UaLaw.Acts.L485450

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про фахову передвищу освіту". -/
namespace UaLaw.Refs.L485450
open UaLaw

/-- References from L485450 to L485450 that resolve (chunk 0). -/
def ok_L485450_0 : List Ref := [
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨46, 0⟩, line := 11, tgt := { art := ⟨46, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨67, 0⟩, line := 3, tgt := { art := ⟨66, 0⟩ } },
  { src := ⟨72, 0⟩, line := 12, tgt := { art := ⟨72, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨72, 0⟩, line := 16, tgt := { art := ⟨72, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L485450_0_resolve : allResolve L485450.act ok_L485450_0 = true := by decide +kernel

end UaLaw.Refs.L485450
