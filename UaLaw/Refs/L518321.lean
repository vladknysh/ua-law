import UaLaw.Acts.L518321

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості регулювання відносин на ринку природного газу та у сфері теплопостачання під час дії воєнного стану та подальшого відновлення їх функціонування". -/
namespace UaLaw.Refs.L518321
open UaLaw

/-- References from L518321 to L518321 that resolve (chunk 0). -/
def ok_L518321_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 12, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 17, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 17, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 17, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 134, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 197, tgt := { art := ⟨3, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_L518321_0_resolve : allResolve L518321.act ok_L518321_0 = true := by decide +kernel

end UaLaw.Refs.L518321
