import UaLaw.Acts.L140789

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про віднесення деяких населених пунктів Волинської та Рівненської областей до зони гарантованого добровільного відселення". -/
namespace UaLaw.Refs.L140789
open UaLaw

/-- References from L140789 to L140789 that resolve (chunk 0). -/
def ok_L140789_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L140789_0_resolve : allResolve L140789.act ok_L140789_0 = true := by decide +kernel

end UaLaw.Refs.L140789
