import UaLaw.Acts.L148394

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про третейські суди". -/
namespace UaLaw.Refs.L148394
open UaLaw

/-- References from L148394 to L148394 that resolve (chunk 0). -/
def ok_L148394_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨17, 0⟩, line := 9, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 9, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨21, 0⟩, line := 10, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨21, 0⟩, line := 10, tgt := { art := ⟨48, 0⟩ } },
  { src := ⟨21, 0⟩, line := 10, tgt := { art := ⟨49, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨25, 0⟩, line := 18, tgt := { art := ⟨25, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨27, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨28, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 6, tgt := { art := ⟨35, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨15, 0⟩ } }
]

theorem ok_L148394_0_resolve : allResolve L148394.act ok_L148394_0 = true := by decide +kernel

end UaLaw.Refs.L148394
