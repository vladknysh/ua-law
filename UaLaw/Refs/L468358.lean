import UaLaw.Acts.L468358

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Фонд енергоефективності". -/
namespace UaLaw.Refs.L468358
open UaLaw

/-- References from L468358 to L468358 that resolve (chunk 0). -/
def ok_L468358_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 10, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L468358_0_resolve : allResolve L468358.act ok_L468358_0 = true := by decide +kernel

end UaLaw.Refs.L468358
