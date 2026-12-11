import UaLaw.Acts.L213615
import UaLaw.Acts.L361418

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державне регулювання діяльності у сфері трансферу технологій". -/
namespace UaLaw.Refs.L213615
open UaLaw

/-- References from L213615 to L213615 that resolve (chunk 0). -/
def ok_L213615_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 17, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 18, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 18, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 18, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩ } }
]

theorem ok_L213615_0_resolve : allResolve L213615.act ok_L213615_0 = true := by decide +kernel

/-- References from L213615 to L361418 that resolve (chunk 0). -/
def ok_L361418_0 : List Ref := [
  { src := ⟨24, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L361418_0_resolve : allResolve L361418.act ok_L361418_0 = true := by decide +kernel

end UaLaw.Refs.L213615
