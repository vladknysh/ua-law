import UaLaw.Acts.L23099

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Збройні Сили України". -/
namespace UaLaw.Refs.L23099
open UaLaw

/-- References from L23099 to L23099 that resolve (chunk 0). -/
def ok_L23099_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 18, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨1, 1⟩ } }
]

theorem ok_L23099_0_resolve : allResolve L23099.act ok_L23099_0 = true := by decide +kernel

/-- References from L23099 to L23099 that provably fail, each with its fault. -/
def broken_L23099 : List (Ref × Fault) := [
  ({ src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } }, .partRepealed)
]

theorem broken_L23099_fail : allFail L23099.act broken_L23099 = true := by decide +kernel

end UaLaw.Refs.L23099
