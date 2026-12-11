import UaLaw.Acts.L539518

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основні засади державної кліматичної політики". -/
namespace UaLaw.Refs.L539518
open UaLaw

/-- References from L539518 to L539518 that resolve (chunk 0). -/
def ok_L539518_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 54, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨5, 0⟩, line := 56, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨5, 0⟩, line := 59, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨5, 0⟩, line := 60, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 21, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨12, 0⟩, line := 14, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 10, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨29, 0⟩, line := 7, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L539518_0_resolve : allResolve L539518.act ok_L539518_0 = true := by decide +kernel

end UaLaw.Refs.L539518
