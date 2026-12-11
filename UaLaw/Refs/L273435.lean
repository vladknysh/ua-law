import UaLaw.Acts.L273435

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про сільськогосподарський перепис". -/
namespace UaLaw.Refs.L273435
open UaLaw

/-- References from L273435 to L273435 that resolve (chunk 0). -/
def ok_L273435_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L273435_0_resolve : allResolve L273435.act ok_L273435_0 = true := by decide +kernel

end UaLaw.Refs.L273435
