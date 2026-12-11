import UaLaw.Acts.L163362

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про сертифіковані товарні склади та прості і подвійні складські свідоцтва". -/
namespace UaLaw.Refs.L163362
open UaLaw

/-- References from L163362 to L163362 that resolve (chunk 0). -/
def ok_L163362_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨21, 0⟩, line := 3, tgt := { art := ⟨25, 0⟩ } }
]

theorem ok_L163362_0_resolve : allResolve L163362.act ok_L163362_0 = true := by decide +kernel

end UaLaw.Refs.L163362
