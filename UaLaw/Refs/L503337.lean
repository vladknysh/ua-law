import UaLaw.Acts.L503337
import UaLaw.Acts.L491157
import UaLaw.Acts.L513542
import UaLaw.Acts.L23292

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про фінансовий лізинг". -/
namespace UaLaw.Refs.L503337
open UaLaw

/-- References from L503337 to L503337 that resolve (chunk 0). -/
def ok_L503337_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 11, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨8, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 11, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 11, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L503337_0_resolve : allResolve L503337.act ok_L503337_0 = true := by decide +kernel

/-- References from L503337 to L491157 that resolve (chunk 0). -/
def ok_L491157_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L491157_0_resolve : allResolve L491157.act ok_L491157_0 = true := by decide +kernel

/-- References from L503337 to L513542 that resolve (chunk 0). -/
def ok_L513542_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L513542_0_resolve : allResolve L513542.act ok_L513542_0 = true := by decide +kernel

/-- References from L503337 to L23292 that resolve (chunk 0). -/
def ok_L23292_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩ } }
]

theorem ok_L23292_0_resolve : allResolve L23292.act ok_L23292_0 = true := by decide +kernel

end UaLaw.Refs.L503337
