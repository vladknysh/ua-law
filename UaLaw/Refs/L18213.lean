import UaLaw.Acts.L18213

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про порядок відшкодування шкоди, завданої громадянинові незаконними діями органів, що здійснюють оперативно-розшукову діяльність, органів досудового розслідування, прокуратури і суду". -/
namespace UaLaw.Refs.L18213
open UaLaw

/-- References from L18213 to L18213 that resolve (chunk 0). -/
def ok_L18213_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨3, 0⟩, line := 2, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 2, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 2, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L18213_0_resolve : allResolve L18213.act ok_L18213_0 = true := by decide +kernel

end UaLaw.Refs.L18213
