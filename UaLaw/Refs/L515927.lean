import UaLaw.Acts.L515927

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про соціальний і правовий захист осіб, стосовно яких встановлено факт позбавлення особистої свободи внаслідок збройної агресії проти України, та членів їхніх сімей". -/
namespace UaLaw.Refs.L515927
open UaLaw

/-- References from L515927 to L515927 that resolve (chunk 0). -/
def ok_L515927_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 25, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 16, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 22, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 27, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 39, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 39, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 39, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 39, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 39, tgt := { art := ⟨4, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 47, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_L515927_0_resolve : allResolve L515927.act ok_L515927_0 = true := by decide +kernel

end UaLaw.Refs.L515927
