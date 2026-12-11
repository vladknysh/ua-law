import UaLaw.Acts.L524400
import UaLaw.Acts.L151999

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про припинення дії Договору між Україною та Російською Федерацією про співробітництво у використанні Азовського моря і Керченської протоки". -/
namespace UaLaw.Refs.L524400
open UaLaw

/-- References from L524400 to L151999 that resolve (chunk 0). -/
def ok_L151999_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 6, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L151999_0_resolve : allResolve L151999.act ok_L151999_0 = true := by decide +kernel

end UaLaw.Refs.L524400
