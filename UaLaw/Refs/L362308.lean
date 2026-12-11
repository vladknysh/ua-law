import UaLaw.Acts.L362308
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про чисельність Збройних Сил України на 2012 рік". -/
namespace UaLaw.Refs.L362308
open UaLaw

/-- References from L362308 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 8, tgt := { art := ⟨85, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L362308
