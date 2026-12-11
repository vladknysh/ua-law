import UaLaw.Acts.L183169
import UaLaw.Acts.L17656

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про порядок прийняття рішень про розміщення, проектування, будівництво ядерних установок і об'єктів, призначених для поводження з радіоактивними відходами, які мають загальнодержавне значення". -/
namespace UaLaw.Refs.L183169
open UaLaw

/-- References from L183169 to L17656 that resolve (chunk 0). -/
def ok_L17656_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨12, 1⟩ } }
]

theorem ok_L17656_0_resolve : allResolve L17656.act ok_L17656_0 = true := by decide +kernel

end UaLaw.Refs.L183169
