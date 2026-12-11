import UaLaw.Acts.L9252
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про видавничу справу". -/
namespace UaLaw.Refs.L9252
open UaLaw

/-- References from L9252 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L9252 to L9252 that resolve (chunk 0). -/
def ok_L9252_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 5, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨28, 1⟩, line := 4, tgt := { art := ⟨28, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨28, 1⟩, line := 5, tgt := { art := ⟨28, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨28, 1⟩, line := 5, tgt := { art := ⟨28, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨28, 1⟩, line := 61, tgt := { art := ⟨28, 1⟩, part := ⟨23, 0⟩ } }
]

theorem ok_L9252_0_resolve : allResolve L9252.act ok_L9252_0 = true := by decide +kernel

end UaLaw.Refs.L9252
