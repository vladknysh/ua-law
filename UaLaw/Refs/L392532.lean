import UaLaw.Acts.L392532

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про аграрні розписки". -/
namespace UaLaw.Refs.L392532
open UaLaw

/-- References from L392532 to L392532 that resolve (chunk 0). -/
def ok_L392532_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨13, 0⟩, line := 11, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨13, 0⟩, line := 13, tgt := { art := ⟨12, 0⟩ } }
]

theorem ok_L392532_0_resolve : allResolve L392532.act ok_L392532_0 = true := by decide +kernel

end UaLaw.Refs.L392532
