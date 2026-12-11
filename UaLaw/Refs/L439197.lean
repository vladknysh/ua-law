import UaLaw.Acts.L439197

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про добровільне об'єднання територіальних громад". -/
namespace UaLaw.Refs.L439197
open UaLaw

/-- References from L439197 to L439197 that resolve (chunk 0). -/
def ok_L439197_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨8, 1⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨8, 1⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 2⟩, line := 14, tgt := { art := ⟨8, 2⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L439197_0_resolve : allResolve L439197.act ok_L439197_0 = true := by decide +kernel

end UaLaw.Refs.L439197
