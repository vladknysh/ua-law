import UaLaw.Acts.L55057
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про порядок направлення підрозділів Збройних Сил України до інших держав". -/
namespace UaLaw.Refs.L55057
open UaLaw

/-- References from L55057 to L55057 that resolve (chunk 0). -/
def ok_L55057_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L55057_0_resolve : allResolve L55057.act ok_L55057_0 = true := by decide +kernel

/-- References from L55057 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 6, tgt := { art := ⟨85, 0⟩, point := some ⟨23, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L55057
