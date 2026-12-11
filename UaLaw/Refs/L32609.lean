import UaLaw.Acts.L32609
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про участь України в міжнародних операціях з підтримання миру і безпеки". -/
namespace UaLaw.Refs.L32609
open UaLaw

/-- References from L32609 to L32609 that resolve (chunk 0). -/
def ok_L32609_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L32609_0_resolve : allResolve L32609.act ok_L32609_0 = true := by decide +kernel

/-- References from L32609 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨85, 0⟩, point := some ⟨23, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L32609
