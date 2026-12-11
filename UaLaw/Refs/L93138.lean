import UaLaw.Acts.L93138

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про об'єднання співвласників багатоквартирного будинку". -/
namespace UaLaw.Refs.L93138
open UaLaw

/-- References from L93138 to L93138 that resolve (chunk 0). -/
def ok_L93138_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨6, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨15, 0⟩ } },
  { src := ⟨6, 0⟩, line := 22, tgt := { art := ⟨6, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨6, 0⟩, line := 48, tgt := { art := ⟨6, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨6, 0⟩, line := 52, tgt := { art := ⟨6, 0⟩, part := ⟨31, 0⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, part := ⟨26, 0⟩ } },
  { src := ⟨10, 0⟩, line := 40, tgt := { art := ⟨6, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨10, 0⟩, line := 40, tgt := { art := ⟨6, 0⟩, part := ⟨15, 0⟩ } },
  { src := ⟨10, 0⟩, line := 46, tgt := { art := ⟨10, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨10, 0⟩, line := 46, tgt := { art := ⟨10, 0⟩, part := ⟨15, 0⟩ } }
]

theorem ok_L93138_0_resolve : allResolve L93138.act ok_L93138_0 = true := by decide +kernel

end UaLaw.Refs.L93138
