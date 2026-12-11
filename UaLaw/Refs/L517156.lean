import UaLaw.Acts.L517156

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про управління відходами". -/
namespace UaLaw.Refs.L517156
open UaLaw

/-- References from L517156 to L517156 that resolve (chunk 0). -/
def ok_L517156_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 6, tgt := { art := ⟨30, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 23, tgt := { art := ⟨42, 0⟩ } },
  { src := ⟨42, 0⟩, line := 14, tgt := { art := ⟨42, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨42, 0⟩, line := 19, tgt := { art := ⟨42, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨43, 0⟩, line := 55, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨43, 0⟩, line := 56, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L517156_0_resolve : allResolve L517156.act ok_L517156_0 = true := by decide +kernel

end UaLaw.Refs.L517156
