import UaLaw.Acts.L129129
import UaLaw.Acts.L341257

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про гастрольні заходи в Україні". -/
namespace UaLaw.Refs.L129129
open UaLaw

/-- References from L129129 to L341257 that resolve (chunk 0). -/
def ok_L341257_0 : List Ref := [
  { src := ⟨3, 1⟩, line := 3, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L341257_0_resolve : allResolve L341257.act ok_L341257_0 = true := by decide +kernel

end UaLaw.Refs.L129129
