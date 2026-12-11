import UaLaw.Acts.L57668

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про природні монополії". -/
namespace UaLaw.Refs.L57668
open UaLaw

/-- References from L57668 to L57668 that resolve (chunk 0). -/
def ok_L57668_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 14, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 23, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 19, tgt := { art := ⟨17, 0⟩ } }
]

theorem ok_L57668_0_resolve : allResolve L57668.act ok_L57668_0 = true := by decide +kernel

end UaLaw.Refs.L57668
