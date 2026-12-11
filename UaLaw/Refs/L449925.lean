import UaLaw.Acts.L449925

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про зовнішню трудову міграцію". -/
namespace UaLaw.Refs.L449925
open UaLaw

/-- References from L449925 to L449925 that resolve (chunk 0). -/
def ok_L449925_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 8, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_L449925_0_resolve : allResolve L449925.act ok_L449925_0 = true := by decide +kernel

end UaLaw.Refs.L449925
