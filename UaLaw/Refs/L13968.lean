import UaLaw.Acts.L13968

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 1996 рік". -/
namespace UaLaw.Refs.L13968
open UaLaw

/-- References from L13968 to L13968 that resolve (chunk 0). -/
def ok_L13968_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L13968_0_resolve : allResolve L13968.act ok_L13968_0 = true := by decide +kernel

end UaLaw.Refs.L13968
