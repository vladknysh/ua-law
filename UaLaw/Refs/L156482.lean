import UaLaw.Acts.L156482
import UaLaw.Acts.L129651

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про реструктуризацію заборгованості з виплат, передбачених статтею 57 Закону України "Про освіту" педагогічним, науково-педагогічним та іншим категоріям працівників навчальних закладів". -/
namespace UaLaw.Refs.L156482
open UaLaw

/-- References from L156482 to L156482 that resolve (chunk 0). -/
def ok_L156482_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 2, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L156482_0_resolve : allResolve L156482.act ok_L156482_0 = true := by decide +kernel

/-- References from L156482 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨5, 1⟩, line := 2, tgt := { art := ⟨20, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

end UaLaw.Refs.L156482
