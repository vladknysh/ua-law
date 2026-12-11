import UaLaw.Acts.L475366

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Вищий антикорупційний суд". -/
namespace UaLaw.Refs.L475366
open UaLaw

/-- References from L475366 to L475366 that resolve (chunk 0). -/
def ok_L475366_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L475366_0_resolve : allResolve L475366.act ok_L475366_0 = true := by decide +kernel

end UaLaw.Refs.L475366
