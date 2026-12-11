import UaLaw.Acts.L511752

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про критичну інфраструктуру". -/
namespace UaLaw.Refs.L511752
open UaLaw

/-- References from L511752 to L511752 that resolve (chunk 0). -/
def ok_L511752_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩ } }
]

theorem ok_L511752_0_resolve : allResolve L511752.act ok_L511752_0 = true := by decide +kernel

end UaLaw.Refs.L511752
