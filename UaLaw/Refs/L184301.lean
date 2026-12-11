import UaLaw.Acts.L184301

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про заходи щодо попередження та зменшення вживання тютюнових виробів і їх шкідливого впливу на здоров'я населення". -/
namespace UaLaw.Refs.L184301
open UaLaw

/-- References from L184301 to L184301 that resolve (chunk 0). -/
def ok_L184301_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 4⟩, line := 5, tgt := { art := ⟨12, 4⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 4⟩, line := 13, tgt := { art := ⟨12, 4⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 4⟩, line := 15, tgt := { art := ⟨12, 4⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 4⟩, line := 15, tgt := { art := ⟨12, 4⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 4⟩, line := 15, tgt := { art := ⟨12, 4⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 4⟩, line := 15, tgt := { art := ⟨12, 4⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 25, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨11, 1⟩ } },
  { src := ⟨20, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L184301_0_resolve : allResolve L184301.act ok_L184301_0 = true := by decide +kernel

end UaLaw.Refs.L184301
