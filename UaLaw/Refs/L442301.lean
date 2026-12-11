import UaLaw.Acts.L442301

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про побічні продукти тваринного походження, не призначені для споживання людиною". -/
namespace UaLaw.Refs.L442301
open UaLaw

/-- References from L442301 to L442301 that resolve (chunk 0). -/
def ok_L442301_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨13, 0⟩, line := 22, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨16, 0⟩, line := 12, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨16, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨16, 0⟩, line := 20, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨20, 1⟩, line := 19, tgt := { art := ⟨20, 1⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨20, 1⟩, line := 20, tgt := { art := ⟨20, 1⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨20, 1⟩, line := 21, tgt := { art := ⟨20, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 1⟩, line := 39, tgt := { art := ⟨20, 1⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L442301_0_resolve : allResolve L442301.act ok_L442301_0 = true := by decide +kernel

end UaLaw.Refs.L442301
