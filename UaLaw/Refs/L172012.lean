import UaLaw.Acts.L172012
import UaLaw.Acts.L510729

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про комбіноване виробництво теплової та електричної енергії (когенерацію) та використання скидного енергопотенціалу". -/
namespace UaLaw.Refs.L172012
open UaLaw

/-- References from L172012 to L510729 that resolve (chunk 0). -/
def ok_L510729_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L510729_0_resolve : allResolve L510729.act ok_L510729_0 = true := by decide +kernel

end UaLaw.Refs.L172012
