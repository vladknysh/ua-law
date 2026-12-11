import UaLaw.Acts.L479219
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про затвердження Указу Президента України "Про введення воєнного стану в Україні"". -/
namespace UaLaw.Refs.L479219
open UaLaw

/-- References from L479219 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 6, tgt := { art := ⟨85, 0⟩, part := ⟨1, 0⟩, point := some ⟨31, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L479219
