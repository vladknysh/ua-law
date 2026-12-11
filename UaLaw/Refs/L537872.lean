import UaLaw.Acts.L537872

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про ратифікацію Римського статуту Міжнародного кримінального суду та поправок до нього". -/
namespace UaLaw.Refs.L537872
open UaLaw

/-- References from L537872 to L537872 that resolve (chunk 0). -/
def ok_L537872_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L537872_0_resolve : allResolve L537872.act ok_L537872_0 = true := by decide +kernel

end UaLaw.Refs.L537872
