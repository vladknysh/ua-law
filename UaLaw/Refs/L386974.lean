import UaLaw.Acts.L386974

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про аквакультуру". -/
namespace UaLaw.Refs.L386974
open UaLaw

/-- References from L386974 to L386974 that resolve (chunk 0). -/
def ok_L386974_0 : List Ref := [
  { src := ⟨14, 1⟩, line := 4, tgt := { art := ⟨14, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 1⟩, line := 11, tgt := { art := ⟨14, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 1⟩, line := 13, tgt := { art := ⟨14, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 1⟩, line := 15, tgt := { art := ⟨14, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 1⟩, line := 17, tgt := { art := ⟨14, 1⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L386974_0_resolve : allResolve L386974.act ok_L386974_0 = true := by decide +kernel

end UaLaw.Refs.L386974
