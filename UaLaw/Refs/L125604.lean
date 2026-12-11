import UaLaw.Acts.L125604

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про ратифікацію Європейської хартії регіональних або міноритарних мов". -/
namespace UaLaw.Refs.L125604
open UaLaw

/-- References from L125604 to L125604 that resolve (chunk 0). -/
def ok_L125604_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L125604_0_resolve : allResolve L125604.act ok_L125604_0 = true := by decide +kernel

end UaLaw.Refs.L125604
