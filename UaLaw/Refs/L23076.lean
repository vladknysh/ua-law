import UaLaw.Acts.L23076

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про альтернативну (невійськову) службу". -/
namespace UaLaw.Refs.L23076
open UaLaw

/-- References from L23076 to L23076 that resolve (chunk 0). -/
def ok_L23076_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 15, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 13, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L23076_0_resolve : allResolve L23076.act ok_L23076_0 = true := by decide +kernel

end UaLaw.Refs.L23076
