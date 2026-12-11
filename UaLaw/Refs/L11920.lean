import UaLaw.Acts.L11920

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про звернення громадян". -/
namespace UaLaw.Refs.L11920
open UaLaw

/-- References from L11920 to L11920 that resolve (chunk 0). -/
def ok_L11920_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨23, 1⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨19, 0⟩, line := 15, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L11920_0_resolve : allResolve L11920.act ok_L11920_0 = true := by decide +kernel

end UaLaw.Refs.L11920
