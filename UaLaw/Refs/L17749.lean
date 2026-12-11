import UaLaw.Acts.L17749

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про бібліотеки і бібліотечну справу". -/
namespace UaLaw.Refs.L17749
open UaLaw

/-- References from L17749 to L17749 that resolve (chunk 0). -/
def ok_L17749_0 : List Ref := [
  { src := ⟨30, 0⟩, line := 6, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L17749_0_resolve : allResolve L17749.act ok_L17749_0 = true := by decide +kernel

end UaLaw.Refs.L17749
