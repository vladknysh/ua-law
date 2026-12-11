import UaLaw.Acts.L355784
import UaLaw.Acts.L86267

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості управління об'єктами державної власності в оборонно-промисловому комплексі". -/
namespace UaLaw.Refs.L355784
open UaLaw

/-- References from L355784 to L86267 that resolve (chunk 0). -/
def ok_L86267_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 38, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L86267_0_resolve : allResolve L86267.act ok_L86267_0 = true := by decide +kernel

end UaLaw.Refs.L355784
