import UaLaw.Acts.L520793

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про поштовий зв'язок". -/
namespace UaLaw.Refs.L520793
open UaLaw

/-- References from L520793 to L520793 that resolve (chunk 0). -/
def ok_L520793_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 5, tgt := { art := ⟨14, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨30, 0⟩, line := 8, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 9, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 10, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 11, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L520793_0_resolve : allResolve L520793.act ok_L520793_0 = true := by decide +kernel

end UaLaw.Refs.L520793
