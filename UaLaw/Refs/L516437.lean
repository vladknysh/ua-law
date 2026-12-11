import UaLaw.Acts.L516437
import UaLaw.Acts.L151999

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про вихід з Угоди про співпрацю держав - учасниць Співдружності Незалежних Держав в боротьбі незаконною міграцією". -/
namespace UaLaw.Refs.L516437
open UaLaw

/-- References from L516437 to L151999 that resolve (chunk 0). -/
def ok_L151999_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 5, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L151999_0_resolve : allResolve L151999.act ok_L151999_0 = true := by decide +kernel

end UaLaw.Refs.L516437
