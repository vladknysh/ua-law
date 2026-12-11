import UaLaw.Acts.L71946

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Всеукраїнський перепис населення". -/
namespace UaLaw.Refs.L71946
open UaLaw

/-- References from L71946 to L71946 that resolve (chunk 0). -/
def ok_L71946_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L71946_0_resolve : allResolve L71946.act ok_L71946_0 = true := by decide +kernel

end UaLaw.Refs.L71946
