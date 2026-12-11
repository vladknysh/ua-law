import UaLaw.Acts.L21148

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про колективні договори і угоди". -/
namespace UaLaw.Refs.L21148
open UaLaw

/-- References from L21148 to L21148 that resolve (chunk 0). -/
def ok_L21148_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L21148_0_resolve : allResolve L21148.act ok_L21148_0 = true := by decide +kernel

end UaLaw.Refs.L21148
