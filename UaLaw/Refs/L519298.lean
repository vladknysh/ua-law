import UaLaw.Acts.L519298

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про систему громадського здоров'я". -/
namespace UaLaw.Refs.L519298
open UaLaw

/-- References from L519298 to L519298 that resolve (chunk 0). -/
def ok_L519298_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨32, 0⟩, line := 17, tgt := { art := ⟨32, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 17, tgt := { art := ⟨32, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨32, 0⟩, line := 17, tgt := { art := ⟨32, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨45, 0⟩, line := 5, tgt := { art := ⟨45, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨47, 0⟩, line := 67, tgt := { art := ⟨47, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨48, 0⟩, line := 27, tgt := { art := ⟨48, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨53, 0⟩, line := 5, tgt := { art := ⟨53, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨53, 0⟩, line := 7, tgt := { art := ⟨53, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L519298_0_resolve : allResolve L519298.act ok_L519298_0 = true := by decide +kernel

end UaLaw.Refs.L519298
