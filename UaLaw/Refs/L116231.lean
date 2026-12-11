import UaLaw.Acts.L116231

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про контррозвідувальну діяльність". -/
namespace UaLaw.Refs.L116231
open UaLaw

/-- References from L116231 to L116231 that resolve (chunk 0). -/
def ok_L116231_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L116231_0_resolve : allResolve L116231.act ok_L116231_0 = true := by decide +kernel

end UaLaw.Refs.L116231
