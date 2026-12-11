import UaLaw.Acts.L340840

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про загальну безпечність нехарчової продукції". -/
namespace UaLaw.Refs.L340840
open UaLaw

/-- References from L340840 to L340840 that resolve (chunk 0). -/
def ok_L340840_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 26, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 14, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 14, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 14, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨16, 0⟩, line := 8, tgt := { art := ⟨15, 0⟩ } }
]

theorem ok_L340840_0_resolve : allResolve L340840.act ok_L340840_0 = true := by decide +kernel

end UaLaw.Refs.L340840
