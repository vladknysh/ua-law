import UaLaw.Acts.L177283
import UaLaw.Acts.TsPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державну кримінально-виконавчу службу України". -/
namespace UaLaw.Refs.L177283
open UaLaw

/-- References from L177283 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 45, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

/-- References from L177283 to L177283 that resolve (chunk 0). -/
def ok_L177283_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 5, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L177283_0_resolve : allResolve L177283.act ok_L177283_0 = true := by decide +kernel

end UaLaw.Refs.L177283
