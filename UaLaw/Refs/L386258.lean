import UaLaw.Acts.L386258

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державні лотереї в Україні". -/
namespace UaLaw.Refs.L386258
open UaLaw

/-- References from L386258 to L386258 that resolve (chunk 0). -/
def ok_L386258_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨9, 1⟩ } },
  { src := ⟨8, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L386258_0_resolve : allResolve L386258.act ok_L386258_0 = true := by decide +kernel

end UaLaw.Refs.L386258
