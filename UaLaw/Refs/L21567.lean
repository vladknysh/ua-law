import UaLaw.Acts.L21567

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 1993 рік". -/
namespace UaLaw.Refs.L21567
open UaLaw

/-- References from L21567 to L21567 that resolve (chunk 0). -/
def ok_L21567_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L21567_0_resolve : allResolve L21567.act ok_L21567_0 = true := by decide +kernel

end UaLaw.Refs.L21567
