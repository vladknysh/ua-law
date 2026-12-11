import UaLaw.Acts.L386317
import UaLaw.Acts.L23101
import UaLaw.Acts.L198377

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про депозитарну систему України". -/
namespace UaLaw.Refs.L386317
open UaLaw

/-- References from L386317 to L386317 that resolve (chunk 0). -/
def ok_L386317_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 59, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 59, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨7, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 20, tgt := { art := ⟨7, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 11, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 11, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 13, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 10, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 9, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨17, 0⟩, line := 10, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 13, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 13, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨21, 0⟩, line := 3, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 6, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 3, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨25, 0⟩, line := 7, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 9, tgt := { art := ⟨25, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨25, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L386317_0_resolve : allResolve L386317.act ok_L386317_0 = true := by decide +kernel

/-- References from L386317 to L23101 that resolve (chunk 0). -/
def ok_L23101_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 30, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 42, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 62, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L23101_0_resolve : allResolve L23101.act ok_L23101_0 = true := by decide +kernel

/-- References from L386317 to L198377 that resolve (chunk 0). -/
def ok_L198377_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 75, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨136, 0⟩ } },
  { src := ⟨25, 0⟩, line := 9, tgt := { art := ⟨136, 0⟩ } },
  { src := ⟨25, 0⟩, line := 12, tgt := { art := ⟨136, 0⟩ } },
  { src := ⟨25, 0⟩, line := 19, tgt := { art := ⟨136, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L198377_0_resolve : allResolve L198377.act ok_L198377_0 = true := by decide +kernel

end UaLaw.Refs.L386317
