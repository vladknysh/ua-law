import UaLaw.Acts.L528108

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про подолання туберкульозу в Україні". -/
namespace UaLaw.Refs.L528108
open UaLaw

/-- References from L528108 to L528108 that resolve (chunk 0). -/
def ok_L528108_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L528108_0_resolve : allResolve L528108.act ok_L528108_0 = true := by decide +kernel

end UaLaw.Refs.L528108
