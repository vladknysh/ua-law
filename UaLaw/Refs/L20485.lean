import UaLaw.Acts.L20485

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про племінну справу у тваринництві". -/
namespace UaLaw.Refs.L20485
open UaLaw

/-- References from L20485 to L20485 that resolve (chunk 0). -/
def ok_L20485_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L20485_0_resolve : allResolve L20485.act ok_L20485_0 = true := by decide +kernel

end UaLaw.Refs.L20485
