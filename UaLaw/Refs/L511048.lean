import UaLaw.Acts.L511048

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Фонд часткового гарантування кредитів у сільському господарстві". -/
namespace UaLaw.Refs.L511048
open UaLaw

/-- References from L511048 to L511048 that resolve (chunk 0). -/
def ok_L511048_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 7, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨14, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨14, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨14, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨14, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨14, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨14, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨14, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨14, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨14, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨14, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨14, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨8, 0⟩, line := 63, tgt := { art := ⟨8, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L511048_0_resolve : allResolve L511048.act ok_L511048_0 = true := by decide +kernel

end UaLaw.Refs.L511048
