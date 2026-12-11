import UaLaw.Acts.L23344

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про підприємництво". -/
namespace UaLaw.Refs.L23344
open UaLaw

/-- References from L23344 to L23344 that resolve (chunk 0). -/
def ok_L23344_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩ } }
]

theorem ok_L23344_0_resolve : allResolve L23344.act ok_L23344_0 = true := by decide +kernel

end UaLaw.Refs.L23344
