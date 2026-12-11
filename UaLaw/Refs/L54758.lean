import UaLaw.Acts.L54758

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про психіатричну допомогу". -/
namespace UaLaw.Refs.L54758
open UaLaw

/-- References from L54758 to L54758 that resolve (chunk 0). -/
def ok_L54758_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 13, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 7, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 12, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨12, 0⟩, line := 12, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨12, 0⟩, line := 12, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨16, 0⟩, line := 6, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L54758_0_resolve : allResolve L54758.act ok_L54758_0 = true := by decide +kernel

end UaLaw.Refs.L54758
