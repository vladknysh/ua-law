import UaLaw.Acts.L28949

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про тимчасову заборону стягнення з громадян України пені за несвоєчасне внесення плати за послуги зв'язку". -/
namespace UaLaw.Refs.L28949
open UaLaw

/-- References from L28949 to L28949 that resolve (chunk 0). -/
def ok_L28949_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L28949_0_resolve : allResolve L28949.act ok_L28949_0 = true := by decide +kernel

end UaLaw.Refs.L28949
