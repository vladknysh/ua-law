import UaLaw.Acts.L507914
import UaLaw.Acts.L386260

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості надання публічних (електронних публічних) послуг". -/
namespace UaLaw.Refs.L507914
open UaLaw

/-- References from L507914 to L386260 that resolve (chunk 0). -/
def ok_L386260_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L386260_0_resolve : allResolve L386260.act ok_L386260_0 = true := by decide +kernel

end UaLaw.Refs.L507914
