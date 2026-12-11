import UaLaw.Acts.L128149
import UaLaw.Acts.SK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про фермерське господарство". -/
namespace UaLaw.Refs.L128149
open UaLaw

/-- References from L128149 to SK that resolve (chunk 0). -/
def ok_SK_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨1, 0⟩, line := 11, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_SK_0_resolve : allResolve SK.act ok_SK_0 = true := by decide +kernel

/-- References from L128149 to L128149 that resolve (chunk 0). -/
def ok_L128149_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 11, tgt := { art := ⟨8, 1⟩ } },
  { src := ⟨1, 0⟩, line := 13, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨36, 0⟩, line := 11, tgt := { art := ⟨34, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L128149_0_resolve : allResolve L128149.act ok_L128149_0 = true := by decide +kernel

end UaLaw.Refs.L128149
