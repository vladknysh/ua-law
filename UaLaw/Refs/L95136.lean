import UaLaw.Acts.L95136

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про відповідальність перевізників під час здійснення міжнародних пасажирських перевезень". -/
namespace UaLaw.Refs.L95136
open UaLaw

/-- References from L95136 to L95136 that resolve (chunk 0). -/
def ok_L95136_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L95136_0_resolve : allResolve L95136.act ok_L95136_0 = true := by decide +kernel

end UaLaw.Refs.L95136
