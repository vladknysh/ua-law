import UaLaw.Acts.L23314

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основи соціальної захищеності осіб з інвалідністю в Україні". -/
namespace UaLaw.Refs.L23314
open UaLaw

/-- References from L23314 to L23314 that resolve (chunk 0). -/
def ok_L23314_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 2⟩, line := 11, tgt := { art := ⟨14, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 1⟩, line := 12, tgt := { art := ⟨18, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨18, 2⟩, line := 68, tgt := { art := ⟨18, 2⟩, part := ⟨28, 0⟩ } },
  { src := ⟨18, 2⟩, line := 80, tgt := { art := ⟨18, 2⟩, part := ⟨29, 0⟩ } },
  { src := ⟨19, 1⟩, line := 9, tgt := { art := ⟨19, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨18, 2⟩ } },
  { src := ⟨20, 2⟩, line := 2, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 2⟩, line := 2, tgt := { art := ⟨18, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨20, 2⟩, line := 2, tgt := { art := ⟨18, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨24, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 14, tgt := { art := ⟨30, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨30, 0⟩, line := 16, tgt := { art := ⟨30, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨30, 0⟩, line := 16, tgt := { art := ⟨30, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨30, 0⟩, line := 18, tgt := { art := ⟨30, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨30, 0⟩, line := 20, tgt := { art := ⟨30, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L23314_0_resolve : allResolve L23314.act ok_L23314_0 = true := by decide +kernel

end UaLaw.Refs.L23314
