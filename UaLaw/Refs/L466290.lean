import UaLaw.Acts.L466290

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Український культурний фонд". -/
namespace UaLaw.Refs.L466290
open UaLaw

/-- References from L466290 to L466290 that resolve (chunk 0). -/
def ok_L466290_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 17, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 42, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 44, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 17, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L466290_0_resolve : allResolve L466290.act ok_L466290_0 = true := by decide +kernel

end UaLaw.Refs.L466290
