import UaLaw.Acts.L34451

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про архітектурну діяльність". -/
namespace UaLaw.Refs.L34451
open UaLaw

/-- References from L34451 to L34451 that resolve (chunk 0). -/
def ok_L34451_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨27, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨27, 0⟩, line := 16, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L34451_0_resolve : allResolve L34451.act ok_L34451_0 = true := by decide +kernel

end UaLaw.Refs.L34451
