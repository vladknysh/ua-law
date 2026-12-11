import UaLaw.Acts.L549042
import UaLaw.Acts.L23101
import UaLaw.Acts.L433082

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Національну установу розвитку". -/
namespace UaLaw.Refs.L549042
open UaLaw

/-- References from L549042 to L549042 that resolve (chunk 0). -/
def ok_L549042_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 11, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 11, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨2, 0⟩, line := 22, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 23, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 24, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 24, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 11, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 13, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 18, tgt := { art := ⟨10, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨10, 0⟩, line := 40, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 40, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨14, 0⟩, line := 18, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L549042_0_resolve : allResolve L549042.act ok_L549042_0 = true := by decide +kernel

/-- References from L549042 to L23101 that resolve (chunk 0). -/
def ok_L23101_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 15, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L23101_0_resolve : allResolve L23101.act ok_L23101_0 = true := by decide +kernel

/-- References from L549042 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 21, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 23, tgt := { art := ⟨51, 3⟩ } },
  { src := ⟨10, 0⟩, line := 26, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

end UaLaw.Refs.L549042
