import UaLaw.Acts.L23099
import UaLaw.Acts.L122592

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

/-- References from L23099 to L122592 that resolve (chunk 0). -/
def ok_L122592_0 : List Ref := [
  { src := ⟨1, 1⟩, line := 26, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨1, 1⟩, line := 26, tgt := { art := ⟨21, 1⟩ } },
  { src := ⟨1, 1⟩, line := 26, tgt := { art := ⟨21, 2⟩ } },
  { src := ⟨1, 1⟩, line := 26, tgt := { art := ⟨21, 3⟩ } },
  { src := ⟨1, 1⟩, line := 26, tgt := { art := ⟨21, 4⟩ } },
  { src := ⟨1, 1⟩, line := 26, tgt := { art := ⟨21, 5⟩ } }
]

theorem ok_L122592_0_resolve : allResolve L122592.act ok_L122592_0 = true := by decide +kernel

end UaLaw.Refs.L23099
