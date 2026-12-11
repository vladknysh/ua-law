import UaLaw.Acts.L480785
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про протимінну діяльність в Україні". -/
namespace UaLaw.Refs.L480785
open UaLaw

/-- References from L480785 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨31, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

end UaLaw.Refs.L480785
