import UaLaw.Acts.L530038

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про порядок вирішення окремих питань адміністративно-територіального устрою України". -/
namespace UaLaw.Refs.L530038
open UaLaw

/-- References from L530038 to L530038 that resolve (chunk 0). -/
def ok_L530038_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 18, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 14, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 15, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L530038_0_resolve : allResolve L530038.act ok_L530038_0 = true := by decide +kernel

end UaLaw.Refs.L530038
