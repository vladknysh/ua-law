import UaLaw.Acts.L8311
import UaLaw.Acts.L8983

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про введення в дію Закону України "Про Державний бюджет України на 1997 рік"". -/
namespace UaLaw.Refs.L8311
open UaLaw

/-- References from L8311 to L8983 that resolve (chunk 0). -/
def ok_L8983_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L8983_0_resolve : allResolve L8983.act ok_L8983_0 = true := by decide +kernel

end UaLaw.Refs.L8311
