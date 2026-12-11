import UaLaw.Acts.L513961
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.L443589

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про затвердження Указу Президента України "Про введення воєнного стану в Україні"". -/
namespace UaLaw.Refs.L513961
open UaLaw

/-- References from L513961 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 5, tgt := { art := ⟨85, 0⟩, part := ⟨1, 0⟩, point := some ⟨31, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L513961 to L443589 that resolve (chunk 0). -/
def ok_L443589_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L443589_0_resolve : allResolve L443589.act ok_L443589_0 = true := by decide +kernel

end UaLaw.Refs.L513961
