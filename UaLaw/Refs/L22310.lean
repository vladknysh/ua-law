import UaLaw.Acts.L22310

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про заставу". -/
namespace UaLaw.Refs.L22310
open UaLaw

/-- References from L22310 to L22310 that resolve (chunk 0). -/
def ok_L22310_0 : List Ref := [
  { src := ⟨18, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨45, 0⟩, line := 6, tgt := { art := ⟨46, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨51, 0⟩, line := 4, tgt := { art := ⟨50, 0⟩ } },
  { src := ⟨51, 0⟩, line := 6, tgt := { art := ⟨50, 0⟩ } },
  { src := ⟨55, 1⟩, line := 5, tgt := { art := ⟨55, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨56, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L22310_0_resolve : allResolve L22310.act ok_L22310_0 = true := by decide +kernel

end UaLaw.Refs.L22310
