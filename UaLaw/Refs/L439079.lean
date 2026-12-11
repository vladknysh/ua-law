import UaLaw.Acts.L439079

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про військово-цивільні адміністрації". -/
namespace UaLaw.Refs.L439079
open UaLaw

/-- References from L439079 to L439079 that resolve (chunk 0). -/
def ok_L439079_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 27, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L439079_0_resolve : allResolve L439079.act ok_L439079_0 = true := by decide +kernel

end UaLaw.Refs.L439079
