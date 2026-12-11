import UaLaw.Acts.L21169
import UaLaw.Acts.L433079

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про організаційно-правові основи боротьби з організованою злочинністю". -/
namespace UaLaw.Refs.L21169
open UaLaw

/-- References from L21169 to L21169 that resolve (chunk 0). -/
def ok_L21169_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L21169_0_resolve : allResolve L21169.act ok_L21169_0 = true := by decide +kernel

/-- References from L21169 to L433079 that resolve (chunk 0). -/
def ok_L433079_0 : List Ref := [
  { src := ⟨26, 0⟩, line := 8, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L433079_0_resolve : allResolve L433079.act ok_L433079_0 = true := by decide +kernel

end UaLaw.Refs.L21169
