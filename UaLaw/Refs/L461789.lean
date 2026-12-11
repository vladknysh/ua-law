import UaLaw.Acts.L461789

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про реструктуризацію заборгованості державного підприємства "Антонов"". -/
namespace UaLaw.Refs.L461789
open UaLaw

/-- References from L461789 to L461789 that resolve (chunk 0). -/
def ok_L461789_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L461789_0_resolve : allResolve L461789.act ok_L461789_0 = true := by decide +kernel

end UaLaw.Refs.L461789
