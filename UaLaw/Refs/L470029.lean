import UaLaw.Acts.L470029
import UaLaw.Acts.L432528

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про створення необхідних умов для мирного врегулювання ситуації в окремих районах Донецької та Луганської областей". -/
namespace UaLaw.Refs.L470029
open UaLaw

/-- References from L470029 to L432528 that resolve (chunk 0). -/
def ok_L432528_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩ } }
]

theorem ok_L432528_0_resolve : allResolve L432528.act ok_L432528_0 = true := by decide +kernel

end UaLaw.Refs.L470029
