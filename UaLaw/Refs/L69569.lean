import UaLaw.Acts.L69569
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про підтримку олімпійського, паралімпійського руху та спорту вищих досягнень в Україні". -/
namespace UaLaw.Refs.L69569
open UaLaw

/-- References from L69569 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

end UaLaw.Refs.L69569
