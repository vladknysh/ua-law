import UaLaw.Acts.L424668

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про суспільні медіа України". -/
namespace UaLaw.Refs.L424668
open UaLaw

/-- References from L424668 to L424668 that resolve (chunk 0). -/
def ok_L424668_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 30, tgt := { art := ⟨8, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 34, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 20, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L424668_0_resolve : allResolve L424668.act ok_L424668_0 = true := by decide +kernel

end UaLaw.Refs.L424668
