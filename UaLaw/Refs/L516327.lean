import UaLaw.Acts.L516327
import UaLaw.Acts.L151999

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про вихід України з Угоди про Спільний аграрний ринок держав - учасниць Співдружності Незалежних Держав". -/
namespace UaLaw.Refs.L516327
open UaLaw

/-- References from L516327 to L151999 that resolve (chunk 0). -/
def ok_L151999_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 6, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L151999_0_resolve : allResolve L151999.act ok_L151999_0 = true := by decide +kernel

end UaLaw.Refs.L516327
