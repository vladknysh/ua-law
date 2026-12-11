import UaLaw.Acts.L515607
import UaLaw.Acts.L23185

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про дерадянізацію законодавства України". -/
namespace UaLaw.Refs.L515607
open UaLaw

/-- References from L515607 to L23185 that resolve (chunk 0). -/
def ok_L23185_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L23185_0_resolve : allResolve L23185.act ok_L23185_0 = true := by decide +kernel

end UaLaw.Refs.L515607
