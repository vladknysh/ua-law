import UaLaw.Acts.L479614
import UaLaw.Acts.L151999

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про припинення дії Договору про дружбу, співробітництво і партнерство між Україною і Російською Федерацією". -/
namespace UaLaw.Refs.L479614
open UaLaw

/-- References from L479614 to L151999 that resolve (chunk 0). -/
def ok_L151999_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 7, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L151999_0_resolve : allResolve L151999.act ok_L151999_0 = true := by decide +kernel

end UaLaw.Refs.L479614
