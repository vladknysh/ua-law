import UaLaw.Acts.L151979

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про міський електричний транспорт". -/
namespace UaLaw.Refs.L151979
open UaLaw

/-- References from L151979 to L151979 that resolve (chunk 0). -/
def ok_L151979_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 19, tgt := { art := ⟨19, 0⟩ } }
]

theorem ok_L151979_0_resolve : allResolve L151979.act ok_L151979_0 = true := by decide +kernel

end UaLaw.Refs.L151979
