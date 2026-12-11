import UaLaw.Acts.L539238
import UaLaw.Acts.L19114

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про інформаційно-комунікаційну систему "Державний аграрний реєстр"". -/
namespace UaLaw.Refs.L539238
open UaLaw

/-- References from L539238 to L19114 that resolve (chunk 0). -/
def ok_L19114_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L19114_0_resolve : allResolve L19114.act ok_L19114_0 = true := by decide +kernel

end UaLaw.Refs.L539238
