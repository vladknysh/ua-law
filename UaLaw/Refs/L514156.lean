import UaLaw.Acts.L514156
import UaLaw.Acts.L119954

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про захист інтересів суб'єктів подання звітності та інших документів у період дії воєнного стану або стану війни". -/
namespace UaLaw.Refs.L514156
open UaLaw

/-- References from L514156 to L119954 that resolve (chunk 0). -/
def ok_L119954_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 48, tgt := { art := ⟨22, 0⟩ } }
]

theorem ok_L119954_0_resolve : allResolve L119954.act ok_L119954_0 = true := by decide +kernel

end UaLaw.Refs.L514156
