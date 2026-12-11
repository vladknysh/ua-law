import UaLaw.Acts.L24059

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про захист рослин". -/
namespace UaLaw.Refs.L24059
open UaLaw

/-- References from L24059 to L24059 that resolve (chunk 0). -/
def ok_L24059_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 8, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L24059_0_resolve : allResolve L24059.act ok_L24059_0 = true := by decide +kernel

end UaLaw.Refs.L24059
