import UaLaw.Acts.L193553

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про житловий фонд соціального призначення". -/
namespace UaLaw.Refs.L193553
open UaLaw

/-- References from L193553 to L193553 that resolve (chunk 0). -/
def ok_L193553_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨11, 0⟩, line := 18, tgt := { art := ⟨20, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 31, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 7, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨16, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 10, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 12, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 10, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 10, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 10, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨20, 0⟩, line := 10, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 12, tgt := { art := ⟨20, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨27, 0⟩, line := 9, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 9, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_L193553_0_resolve : allResolve L193553.act ok_L193553_0 = true := by decide +kernel

end UaLaw.Refs.L193553
