import UaLaw.Acts.L132587

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про засади державної регуляторної політики у сфері господарської діяльності". -/
namespace UaLaw.Refs.L132587
open UaLaw

/-- References from L132587 to L132587 that resolve (chunk 0). -/
def ok_L132587_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 12, tgt := { art := ⟨10, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 8, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 8, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨25, 0⟩, line := 14, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 7, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨33, 0⟩, line := 4, tgt := { art := ⟨34, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨33, 0⟩, line := 4, tgt := { art := ⟨34, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨34, 0⟩, line := 7, tgt := { art := ⟨33, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 9, tgt := { art := ⟨33, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨38, 0⟩, line := 5, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 5, tgt := { art := ⟨38, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨38, 0⟩, line := 6, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 6, tgt := { art := ⟨38, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨39, 0⟩, line := 4, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L132587_0_resolve : allResolve L132587.act ok_L132587_0 = true := by decide +kernel

end UaLaw.Refs.L132587
