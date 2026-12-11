import UaLaw.Acts.L23139
import UaLaw.Acts.L122592
import UaLaw.Acts.L23101

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державний кордон України". -/
namespace UaLaw.Refs.L23139
open UaLaw

/-- References from L23139 to L23139 that resolve (chunk 0). -/
def ok_L23139_0 : List Ref := [
  { src := ⟨23, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 1⟩, line := 5, tgt := { art := ⟨27, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 2⟩, line := 4, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 2⟩, line := 8, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨27, 2⟩, line := 8, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨27, 2⟩, line := 8, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } }
]

theorem ok_L23139_0_resolve : allResolve L23139.act ok_L23139_0 = true := by decide +kernel

/-- References from L23139 to L122592 that resolve (chunk 0). -/
def ok_L122592_0 : List Ref := [
  { src := ⟨27, 2⟩, line := 8, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨27, 2⟩, line := 8, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L122592_0_resolve : allResolve L122592.act ok_L122592_0 = true := by decide +kernel

/-- References from L23139 to L23101 that resolve (chunk 0). -/
def ok_L23101_0 : List Ref := [
  { src := ⟨27, 3⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L23101_0_resolve : allResolve L23101.act ok_L23101_0 = true := by decide +kernel

end UaLaw.Refs.L23139
