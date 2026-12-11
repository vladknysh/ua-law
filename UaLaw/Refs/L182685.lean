import UaLaw.Acts.L182685
import UaLaw.Acts.KUpAP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про дозвільну систему у сфері господарської діяльності". -/
namespace UaLaw.Refs.L182685
open UaLaw

/-- References from L182685 to KUpAP that resolve (chunk 0). -/
def ok_KUpAP_0 : List Ref := [
  { src := ⟨9, 1⟩, line := 31, tgt := { art := ⟨166, 10⟩ } }
]

theorem ok_KUpAP_0_resolve : allResolve KUpAP.act ok_KUpAP_0 = true := by decide +kernel

end UaLaw.Refs.L182685
