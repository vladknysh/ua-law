import UaLaw.Acts.L528909
import UaLaw.Acts.L151999

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про вихід з деяких міжнародних договорів, укладених у рамках Співдружності Незалежних Держав". -/
namespace UaLaw.Refs.L528909
open UaLaw

/-- References from L528909 to L151999 that resolve (chunk 0). -/
def ok_L151999_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 6, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L151999_0_resolve : allResolve L151999.act ok_L151999_0 = true := by decide +kernel

end UaLaw.Refs.L528909
