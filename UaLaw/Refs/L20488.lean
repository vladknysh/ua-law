import UaLaw.Acts.L20488
import UaLaw.Acts.L22817

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про охорону прав на промислові зразки". -/
namespace UaLaw.Refs.L20488
open UaLaw

/-- References from L20488 to L20488 that resolve (chunk 0). -/
def ok_L20488_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 15, tgt := { art := ⟨24, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 16, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨8, 1⟩, line := 12, tgt := { art := ⟨8, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 10, tgt := { art := ⟨14, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 29, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨5, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 31, tgt := { art := ⟨5, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 33, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 38, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 39, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 41, tgt := { art := ⟨11, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨14, 0⟩, line := 42, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 44, tgt := { art := ⟨14, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 45, tgt := { art := ⟨11, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 45, tgt := { art := ⟨15, 1⟩ } },
  { src := ⟨14, 0⟩, line := 49, tgt := { art := ⟨5, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 49, tgt := { art := ⟨5, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 34, tgt := { art := ⟨20, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L20488_0_resolve : allResolve L20488.act ok_L20488_0 = true := by decide +kernel

/-- References from L20488 to L22817 that resolve (chunk 0). -/
def ok_L22817_0 : List Ref := [
  { src := ⟨8, 1⟩, line := 3, tgt := { art := ⟨43, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 1⟩, line := 8, tgt := { art := ⟨43, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 1⟩, line := 9, tgt := { art := ⟨43, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 1⟩, line := 10, tgt := { art := ⟨43, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 1⟩, line := 12, tgt := { art := ⟨43, 2⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L22817_0_resolve : allResolve L22817.act ok_L22817_0 = true := by decide +kernel

end UaLaw.Refs.L20488
