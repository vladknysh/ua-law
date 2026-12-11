import UaLaw.Acts.L507729

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основи національного спротиву". -/
namespace UaLaw.Refs.L507729
open UaLaw

/-- References from L507729 to L507729 that resolve (chunk 0). -/
def ok_L507729_0 : List Ref := [
  { src := ⟨6, 2⟩, line := 25, tgt := { art := ⟨6, 2⟩, part := ⟨8, 0⟩ } },
  { src := ⟨17, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨21, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨25, 0⟩, line := 8, tgt := { art := ⟨25, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨25, 0⟩, line := 8, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 8, tgt := { art := ⟨25, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L507729_0_resolve : allResolve L507729.act ok_L507729_0 = true := by decide +kernel

end UaLaw.Refs.L507729
