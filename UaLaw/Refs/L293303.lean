import UaLaw.Acts.L293303
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про газ (метан) вугільних родовищ". -/
namespace UaLaw.Refs.L293303
open UaLaw

/-- References from L293303 to L293303 that resolve (chunk 0). -/
def ok_L293303_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 11, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L293303_0_resolve : allResolve L293303.act ok_L293303_0 = true := by decide +kernel

/-- References from L293303 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

end UaLaw.Refs.L293303
