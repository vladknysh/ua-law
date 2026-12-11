import UaLaw.Acts.L11366

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про відповідальність за несвоєчасне виконання грошових зобов'язань". -/
namespace UaLaw.Refs.L11366
open UaLaw

/-- References from L11366 to L11366 that resolve (chunk 0). -/
def ok_L11366_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 2, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L11366_0_resolve : allResolve L11366.act ok_L11366_0 = true := by decide +kernel

end UaLaw.Refs.L11366
