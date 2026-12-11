import UaLaw.Acts.L273218
import UaLaw.Acts.L17656

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Загальнодержавну цільову екологічну програму поводження з радіоактивними відходами". -/
namespace UaLaw.Refs.L273218
open UaLaw

/-- References from L273218 to L17656 that resolve (chunk 0). -/
def ok_L17656_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨21, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L17656_0_resolve : allResolve L17656.act ok_L17656_0 = true := by decide +kernel

end UaLaw.Refs.L273218
