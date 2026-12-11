import UaLaw.Acts.L39062

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про бухгалтерський облік та фінансову звітність в Україні". -/
namespace UaLaw.Refs.L39062
open UaLaw

/-- References from L39062 to L39062 that resolve (chunk 0). -/
def ok_L39062_0 : List Ref := [
  { src := ⟨12, 1⟩, line := 7, tgt := { art := ⟨12, 1⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L39062_0_resolve : allResolve L39062.act ok_L39062_0 = true := by decide +kernel

end UaLaw.Refs.L39062
