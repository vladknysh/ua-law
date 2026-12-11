import UaLaw.Acts.L12874

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про залізничний транспорт". -/
namespace UaLaw.Refs.L12874
open UaLaw

/-- References from L12874 to L12874 that resolve (chunk 0). -/
def ok_L12874_0 : List Ref := [
  { src := ⟨22, 1⟩, line := 4, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨22, 1⟩, line := 6, tgt := { art := ⟨22, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 1⟩, line := 8, tgt := { art := ⟨22, 1⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L12874_0_resolve : allResolve L12874.act ok_L12874_0 = true := by decide +kernel

end UaLaw.Refs.L12874
