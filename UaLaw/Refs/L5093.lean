import UaLaw.Acts.L5093
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Верховну Раду Автономної Республіки Крим". -/
namespace UaLaw.Refs.L5093
open UaLaw

/-- References from L5093 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 10, tgt := { art := ⟨132, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L5093 to L5093 that resolve (chunk 0). -/
def ok_L5093_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L5093_0_resolve : allResolve L5093.act ok_L5093_0 = true := by decide +kernel

end UaLaw.Refs.L5093
