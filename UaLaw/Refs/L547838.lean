import UaLaw.Acts.L547838

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про професійну освіту". -/
namespace UaLaw.Refs.L547838
open UaLaw

/-- References from L547838 to L547838 that resolve (chunk 0). -/
def ok_L547838_0 : List Ref := [
  { src := ⟨30, 0⟩, line := 23, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨34, 0⟩, line := 26, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 13, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 13, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 13, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨71, 0⟩, line := 3, tgt := { art := ⟨70, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L547838_0_resolve : allResolve L547838.act ok_L547838_0 = true := by decide +kernel

end UaLaw.Refs.L547838
