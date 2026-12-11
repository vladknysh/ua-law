import UaLaw.Acts.L558116

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про базову соціальну допомогу". -/
namespace UaLaw.Refs.L558116
open UaLaw

/-- References from L558116 to L558116 that resolve (chunk 0). -/
def ok_L558116_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L558116_0_resolve : allResolve L558116.act ok_L558116_0 = true := by decide +kernel

end UaLaw.Refs.L558116
