import UaLaw.Acts.L17656
import UaLaw.Acts.L345848

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про використання ядерної енергії та радіаційну безпеку". -/
namespace UaLaw.Refs.L17656
open UaLaw

/-- References from L17656 to L17656 that resolve (chunk 0). -/
def ok_L17656_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 22, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 30, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 34, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 36, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 38, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 40, tgt := { art := ⟨45, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨1, 0⟩, line := 51, tgt := { art := ⟨45, 0⟩ } },
  { src := ⟨1, 0⟩, line := 57, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 1⟩, line := 13, tgt := { art := ⟨12, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨31, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨32, 0⟩, line := 5, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨34, 1⟩, line := 17, tgt := { art := ⟨34, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨73, 0⟩, line := 7, tgt := { art := ⟨75, 0⟩ } },
  { src := ⟨76, 0⟩, line := 6, tgt := { art := ⟨76, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨76, 0⟩, line := 8, tgt := { art := ⟨76, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨76, 0⟩, line := 8, tgt := { art := ⟨76, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨76, 0⟩, line := 8, tgt := { art := ⟨76, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨76, 0⟩, line := 8, tgt := { art := ⟨76, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨77, 0⟩, line := 5, tgt := { art := ⟨75, 0⟩ } },
  { src := ⟨81, 0⟩, line := 27, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L17656_0_resolve : allResolve L17656.act ok_L17656_0 = true := by decide +kernel

/-- References from L17656 to L345848 that resolve (chunk 0). -/
def ok_L345848_0 : List Ref := [
  { src := ⟨40, 0⟩, line := 7, tgt := { art := ⟨31, 0⟩ } }
]

theorem ok_L345848_0_resolve : allResolve L345848.act ok_L345848_0 = true := by decide +kernel

end UaLaw.Refs.L17656
