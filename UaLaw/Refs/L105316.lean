import UaLaw.Acts.L105316

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про зерно та ринок зерна в Україні". -/
namespace UaLaw.Refs.L105316
open UaLaw

/-- References from L105316 to L105316 that resolve (chunk 0). -/
def ok_L105316_0 : List Ref := [
  { src := ⟨41, 0⟩, line := 4, tgt := { art := ⟨38, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 4, tgt := { art := ⟨38, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 4, tgt := { art := ⟨38, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨41, 0⟩, line := 4, tgt := { art := ⟨38, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 4, tgt := { art := ⟨38, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨41, 0⟩, line := 4, tgt := { art := ⟨38, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨41, 0⟩, line := 4, tgt := { art := ⟨38, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨42, 0⟩, line := 4, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨49, 0⟩, line := 4, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨49, 0⟩, line := 11, tgt := { art := ⟨49, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨49, 0⟩, line := 12, tgt := { art := ⟨49, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨49, 0⟩, line := 12, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨49, 0⟩, line := 13, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨49, 0⟩, line := 13, tgt := { art := ⟨49, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨51, 0⟩, line := 10, tgt := { art := ⟨51, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨52, 0⟩, line := 10, tgt := { art := ⟨49, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨52, 0⟩, line := 13, tgt := { art := ⟨52, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨52, 0⟩, line := 18, tgt := { art := ⟨52, 0⟩, part := ⟨8, 0⟩ } }
]

theorem ok_L105316_0_resolve : allResolve L105316.act ok_L105316_0 = true := by decide +kernel

end UaLaw.Refs.L105316
