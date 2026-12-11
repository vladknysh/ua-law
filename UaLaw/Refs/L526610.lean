import UaLaw.Acts.L526610
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про День пам'яті та перемоги над нацизмом у Другій світовій війні 1939-1945 років". -/
namespace UaLaw.Refs.L526610
open UaLaw

/-- References from L526610 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨73, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

end UaLaw.Refs.L526610
