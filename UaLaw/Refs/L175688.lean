import UaLaw.Acts.L175688

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про театри і театральну справу". -/
namespace UaLaw.Refs.L175688
open UaLaw

/-- References from L175688 to L175688 that resolve (chunk 0). -/
def ok_L175688_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 13, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L175688_0_resolve : allResolve L175688.act ok_L175688_0 = true := by decide +kernel

end UaLaw.Refs.L175688
