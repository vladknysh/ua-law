import UaLaw.Acts.L86299

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про органи самоорганізації населення". -/
namespace UaLaw.Refs.L86299
open UaLaw

/-- References from L86299 to L86299 that resolve (chunk 0). -/
def ok_L86299_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨14, 0⟩, line := 20, tgt := { art := ⟨26, 0⟩ } }
]

theorem ok_L86299_0_resolve : allResolve L86299.act ok_L86299_0 = true := by decide +kernel

end UaLaw.Refs.L86299
