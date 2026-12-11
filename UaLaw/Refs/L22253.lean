import UaLaw.Acts.L22253

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про охорону праці". -/
namespace UaLaw.Refs.L22253
open UaLaw

/-- References from L22253 to L22253 that resolve (chunk 0). -/
def ok_L22253_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 43, tgt := { art := ⟨21, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨35, 0⟩, line := 7, tgt := { art := ⟨35, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨43, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨43, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L22253_0_resolve : allResolve L22253.act ok_L22253_0 = true := by decide +kernel

end UaLaw.Refs.L22253
