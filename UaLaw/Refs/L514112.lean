import UaLaw.Acts.L514112

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основні засади примусового вилучення в Україні об'єктів права власності Російської Федерації та її резидентів". -/
namespace UaLaw.Refs.L514112
open UaLaw

/-- References from L514112 to L514112 that resolve (chunk 0). -/
def ok_L514112_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 13, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L514112_0_resolve : allResolve L514112.act ok_L514112_0 = true := by decide +kernel

end UaLaw.Refs.L514112
