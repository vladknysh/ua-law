import UaLaw.Acts.L95425

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про питну воду та питне водопостачання". -/
namespace UaLaw.Refs.L95425
open UaLaw

/-- References from L95425 to L95425 that resolve (chunk 0). -/
def ok_L95425_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 15, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L95425_0_resolve : allResolve L95425.act ok_L95425_0 = true := by decide +kernel

end UaLaw.Refs.L95425
