import UaLaw.Acts.L46407
import UaLaw.Acts.MK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про єдиний збір, який справляється у пунктах пропуску (пунктах контролю) через державний кордон України". -/
namespace UaLaw.Refs.L46407
open UaLaw

/-- References from L46407 to L46407 that resolve (chunk 0). -/
def ok_L46407_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L46407_0_resolve : allResolve L46407.act ok_L46407_0 = true := by decide +kernel

/-- References from L46407 to MK that resolve (chunk 0). -/
def ok_MK_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 10, tgt := { art := ⟨319, 0⟩ } }
]

theorem ok_MK_0_resolve : allResolve MK.act ok_MK_0 = true := by decide +kernel

end UaLaw.Refs.L46407
