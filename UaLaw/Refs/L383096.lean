import UaLaw.Acts.L383096

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про індустріальні парки". -/
namespace UaLaw.Refs.L383096
open UaLaw

/-- References from L383096 to L383096 that resolve (chunk 0). -/
def ok_L383096_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨16, 0⟩, line := 14, tgt := { art := ⟨14, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨16, 1⟩, line := 4, tgt := { art := ⟨37, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L383096_0_resolve : allResolve L383096.act ok_L383096_0 = true := by decide +kernel

end UaLaw.Refs.L383096
