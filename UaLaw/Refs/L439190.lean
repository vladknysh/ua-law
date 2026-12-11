import UaLaw.Acts.L439190

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про відкритість використання публічних коштів". -/
namespace UaLaw.Refs.L439190
open UaLaw

/-- References from L439190 to L439190 that resolve (chunk 0). -/
def ok_L439190_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L439190_0_resolve : allResolve L439190.act ok_L439190_0 = true := by decide +kernel

end UaLaw.Refs.L439190
