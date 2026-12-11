import UaLaw.Acts.L163227
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про поводження з вибуховими матеріалами промислового призначення". -/
namespace UaLaw.Refs.L163227
open UaLaw

/-- References from L163227 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

end UaLaw.Refs.L163227
