import UaLaw.Acts.L220393

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про ставки вивізного (експортного) мита на брухт легованих чорних металів, брухт кольорових металів, напівфабрикатів з їх використанням і деякі види каменю". -/
namespace UaLaw.Refs.L220393
open UaLaw

/-- References from L220393 to L220393 that resolve (chunk 0). -/
def ok_L220393_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 2, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L220393_0_resolve : allResolve L220393.act ok_L220393_0 = true := by decide +kernel

end UaLaw.Refs.L220393
