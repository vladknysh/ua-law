import UaLaw.Acts.L475858
import UaLaw.Acts.L491299
import UaLaw.Acts.L34449

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про валюту і валютні операції". -/
namespace UaLaw.Refs.L475858
open UaLaw

/-- References from L475858 to L475858 that resolve (chunk 0). -/
def ok_L475858_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 27, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨1, 0⟩, line := 28, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨1, 0⟩, line := 34, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 27, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 27, tgt := { art := ⟨11, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 13, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 14, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 23, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 21, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } }
]

theorem ok_L475858_0_resolve : allResolve L475858.act ok_L475858_0 = true := by decide +kernel

/-- References from L475858 to L491299 that resolve (chunk 0). -/
def ok_L491299_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 21, tgt := { art := ⟨20, 0⟩ } }
]

theorem ok_L491299_0_resolve : allResolve L491299.act ok_L491299_0 = true := by decide +kernel

/-- References from L475858 to L34449 that resolve (chunk 0). -/
def ok_L34449_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨7, 1⟩ } }
]

theorem ok_L34449_0_resolve : allResolve L34449.act ok_L34449_0 = true := by decide +kernel

end UaLaw.Refs.L475858
