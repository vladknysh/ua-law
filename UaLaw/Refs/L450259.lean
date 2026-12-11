import UaLaw.Acts.L450259

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про запобігання впливу корупційних правопорушень на результати офіційних спортивних змагань". -/
namespace UaLaw.Refs.L450259
open UaLaw

/-- References from L450259 to L450259 that resolve (chunk 0). -/
def ok_L450259_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 12, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 16, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 19, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨18, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L450259_0_resolve : allResolve L450259.act ok_L450259_0 = true := by decide +kernel

end UaLaw.Refs.L450259
