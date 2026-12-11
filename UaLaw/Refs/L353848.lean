import UaLaw.Acts.L353848

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про відповідальність за шкоду, завдану внаслідок дефекту в продукції". -/
namespace UaLaw.Refs.L353848
open UaLaw

/-- References from L353848 to L353848 that resolve (chunk 0). -/
def ok_L353848_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L353848_0_resolve : allResolve L353848.act ok_L353848_0 = true := by decide +kernel

end UaLaw.Refs.L353848
