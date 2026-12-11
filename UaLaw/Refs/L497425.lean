import UaLaw.Acts.L497425

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про сільськогосподарську кооперацію". -/
namespace UaLaw.Refs.L497425
open UaLaw

/-- References from L497425 to L497425 that resolve (chunk 0). -/
def ok_L497425_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 14, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 14, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 30, tgt := { art := ⟨16, 0⟩, part := ⟨15, 0⟩ } },
  { src := ⟨16, 0⟩, line := 32, tgt := { art := ⟨16, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨16, 0⟩, line := 34, tgt := { art := ⟨16, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 9, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 9, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 9, tgt := { art := ⟨22, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨23, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩ } }
]

theorem ok_L497425_0_resolve : allResolve L497425.act ok_L497425_0 = true := by decide +kernel

end UaLaw.Refs.L497425
