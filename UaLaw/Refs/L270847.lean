import UaLaw.Acts.L270847
import UaLaw.Acts.L129651

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про підвищення престижності шахтарської праці". -/
namespace UaLaw.Refs.L270847
open UaLaw

/-- References from L270847 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

end UaLaw.Refs.L270847
