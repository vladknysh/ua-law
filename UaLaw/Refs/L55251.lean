import UaLaw.Acts.L55251
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про чисельність Державної кримінально-виконавчої служби України". -/
namespace UaLaw.Refs.L55251
open UaLaw

/-- References from L55251 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 13, tgt := { art := ⟨85, 0⟩, point := some ⟨22, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L55251
