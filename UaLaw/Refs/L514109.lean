import UaLaw.Acts.L514109
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про схвалення Указу Президента України "Про використання Збройних Сил України та інших військових формувань"". -/
namespace UaLaw.Refs.L514109
open UaLaw

/-- References from L514109 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 5, tgt := { art := ⟨85, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L514109
