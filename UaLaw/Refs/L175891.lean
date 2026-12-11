import UaLaw.Acts.L175891

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про географічні назви". -/
namespace UaLaw.Refs.L175891
open UaLaw

/-- References from L175891 to L175891 that resolve (chunk 0). -/
def ok_L175891_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 33, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L175891_0_resolve : allResolve L175891.act ok_L175891_0 = true := by decide +kernel

end UaLaw.Refs.L175891
