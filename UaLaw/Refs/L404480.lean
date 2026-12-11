import UaLaw.Acts.L404480
import UaLaw.Acts.L517156

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про оброблення транспортних засобів, знятих з обліку". -/
namespace UaLaw.Refs.L404480
open UaLaw

/-- References from L404480 to L517156 that resolve (chunk 0). -/
def ok_L517156_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 26, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L517156_0_resolve : allResolve L517156.act ok_L517156_0 = true := by decide +kernel

/-- References from L404480 to L404480 that resolve (chunk 0). -/
def ok_L404480_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨6, 0⟩, line := 21, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 24, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 24, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 24, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 24, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 29, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 29, tgt := { art := ⟨6, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨6, 0⟩, line := 33, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 34, tgt := { art := ⟨6, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨7, 0⟩, line := 21, tgt := { art := ⟨7, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨9, 0⟩ } }
]

theorem ok_L404480_0_resolve : allResolve L404480.act ok_L404480_0 = true := by decide +kernel

end UaLaw.Refs.L404480
