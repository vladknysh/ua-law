import UaLaw.Acts.L7722
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну підтримку медіа, гарантії професійної діяльності та соціальний захист журналіста". -/
namespace UaLaw.Refs.L7722
open UaLaw

/-- References from L7722 to L7722 that resolve (chunk 0). -/
def ok_L7722_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 13, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 15, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L7722_0_resolve : allResolve L7722.act ok_L7722_0 = true := by decide +kernel

/-- References from L7722 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 16, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

end UaLaw.Refs.L7722
