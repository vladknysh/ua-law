import UaLaw.Acts.L440157
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про чисельність Збройних Сил України". -/
namespace UaLaw.Refs.L440157
open UaLaw

/-- References from L440157 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 7, tgt := { art := ⟨85, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L440157
