import UaLaw.Acts.L451291

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про реформування державних і комунальних друкованих медіа". -/
namespace UaLaw.Refs.L451291
open UaLaw

/-- References from L451291 to L451291 that resolve (chunk 0). -/
def ok_L451291_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L451291_0_resolve : allResolve L451291.act ok_L451291_0 = true := by decide +kernel

end UaLaw.Refs.L451291
