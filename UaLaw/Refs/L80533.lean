import UaLaw.Acts.L80533

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про страховий фонд документації України". -/
namespace UaLaw.Refs.L80533
open UaLaw

/-- References from L80533 to L80533 that resolve (chunk 0). -/
def ok_L80533_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } }
]

theorem ok_L80533_0_resolve : allResolve L80533.act ok_L80533_0 = true := by decide +kernel

end UaLaw.Refs.L80533
