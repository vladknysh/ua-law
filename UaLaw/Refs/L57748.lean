import UaLaw.Acts.L57748

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про проведення експерименту в житловому будівництві на базі холдингової компанії "Київміськбуд"". -/
namespace UaLaw.Refs.L57748
open UaLaw

/-- References from L57748 to L57748 that resolve (chunk 0). -/
def ok_L57748_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩ } }
]

theorem ok_L57748_0_resolve : allResolve L57748.act ok_L57748_0 = true := by decide +kernel

end UaLaw.Refs.L57748
