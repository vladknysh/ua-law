import UaLaw.Acts.L66023

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про зону надзвичайної екологічної ситуації". -/
namespace UaLaw.Refs.L66023
open UaLaw

/-- References from L66023 to L66023 that resolve (chunk 0). -/
def ok_L66023_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L66023_0_resolve : allResolve L66023.act ok_L66023_0 = true := by decide +kernel

end UaLaw.Refs.L66023
