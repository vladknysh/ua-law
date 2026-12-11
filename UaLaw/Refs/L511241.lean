import UaLaw.Acts.L511241

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про надання публічних (електронних публічних) послуг щодо декларування та реєстрації місця проживання в Україні". -/
namespace UaLaw.Refs.L511241
open UaLaw

/-- References from L511241 to L511241 that resolve (chunk 0). -/
def ok_L511241_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨8, 0⟩, line := 21, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 28, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 30, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 17, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨17, 0⟩, line := 9, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 13, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨18, 0⟩, line := 14, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨24, 0⟩, line := 15, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨27, 0⟩, line := 10, tgt := { art := ⟨27, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨27, 0⟩, line := 10, tgt := { art := ⟨27, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨27, 0⟩, line := 10, tgt := { art := ⟨27, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L511241_0_resolve : allResolve L511241.act ok_L511241_0 = true := by decide +kernel

end UaLaw.Refs.L511241
