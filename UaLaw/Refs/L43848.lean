import UaLaw.Acts.L43848

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про вивезення, ввезення та повернення культурних цінностей". -/
namespace UaLaw.Refs.L43848
open UaLaw

/-- References from L43848 to L43848 that resolve (chunk 0). -/
def ok_L43848_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L43848_0_resolve : allResolve L43848.act ok_L43848_0 = true := by decide +kernel

end UaLaw.Refs.L43848
