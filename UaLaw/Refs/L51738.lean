import UaLaw.Acts.L51738

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про альтернативні види палива". -/
namespace UaLaw.Refs.L51738
open UaLaw

/-- References from L51738 to L51738 that resolve (chunk 0). -/
def ok_L51738_0 : List Ref := [
  { src := ⟨7, 1⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 1⟩, line := 14, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 1⟩, line := 14, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 3⟩, line := 3, tgt := { art := ⟨8, 1⟩ } },
  { src := ⟨8, 3⟩, line := 3, tgt := { art := ⟨8, 2⟩ } },
  { src := ⟨13, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 14, tgt := { art := ⟨7, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 16, tgt := { art := ⟨7, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 9, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 11, tgt := { art := ⟨7, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨7, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 15, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 15, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 21, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 23, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 25, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 25, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 26, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 26, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 28, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 28, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L51738_0_resolve : allResolve L51738.act ok_L51738_0 = true := by decide +kernel

end UaLaw.Refs.L51738
