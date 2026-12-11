import UaLaw.Acts.L11928

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про застосування амністії в Україні". -/
namespace UaLaw.Refs.L11928
open UaLaw

/-- References from L11928 to L11928 that resolve (chunk 0). -/
def ok_L11928_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L11928_0_resolve : allResolve L11928.act ok_L11928_0 = true := by decide +kernel

end UaLaw.Refs.L11928
