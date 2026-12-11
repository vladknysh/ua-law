import UaLaw.Acts.L546494
import UaLaw.Acts.L151999

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про зупинення для України дії Конвенції про заборону застосування, накопичення запасів, виробництва і передачі протипіхотних мін та про їхнє знищення". -/
namespace UaLaw.Refs.L546494
open UaLaw

/-- References from L546494 to L151999 that resolve (chunk 0). -/
def ok_L151999_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L151999_0_resolve : allResolve L151999.act ok_L151999_0 = true := by decide +kernel

end UaLaw.Refs.L546494
