import UaLaw.Acts.L17464
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про пестициди і агрохімікати". -/
namespace UaLaw.Refs.L17464
open UaLaw

/-- References from L17464 to L17464 that resolve (chunk 0). -/
def ok_L17464_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L17464_0_resolve : allResolve L17464.act ok_L17464_0 = true := by decide +kernel

/-- References from L17464 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

end UaLaw.Refs.L17464
