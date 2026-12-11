import UaLaw.Acts.L16848
import UaLaw.Acts.L122592

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про виключну (морську) економічну зону України". -/
namespace UaLaw.Refs.L16848
open UaLaw

/-- References from L16848 to L16848 that resolve (chunk 0). -/
def ok_L16848_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨27, 0⟩, line := 10, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 12, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨27, 0⟩, line := 12, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨27, 0⟩, line := 12, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨28, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨30, 0⟩, line := 6, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨31, 1⟩, line := 6, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨31, 1⟩, line := 6, tgt := { art := ⟨20, 0⟩ } }
]

theorem ok_L16848_0_resolve : allResolve L16848.act ok_L16848_0 = true := by decide +kernel

/-- References from L16848 to L122592 that resolve (chunk 0). -/
def ok_L122592_0 : List Ref := [
  { src := ⟨31, 1⟩, line := 6, tgt := { art := ⟨19, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨31, 1⟩, line := 6, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L122592_0_resolve : allResolve L122592.act ok_L122592_0 = true := by decide +kernel

end UaLaw.Refs.L16848
