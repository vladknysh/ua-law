import UaLaw.Acts.L221115

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про комплексну реконструкцію кварталів (мікрорайонів) застарілого житлового фонду". -/
namespace UaLaw.Refs.L221115
open UaLaw

/-- References from L221115 to L221115 that resolve (chunk 0). -/
def ok_L221115_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨12, 0⟩, line := 18, tgt := { art := ⟨12, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨15, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩ } }
]

theorem ok_L221115_0_resolve : allResolve L221115.act ok_L221115_0 = true := by decide +kernel

end UaLaw.Refs.L221115
