import UaLaw.Acts.L191888

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про іпотечні облігації". -/
namespace UaLaw.Refs.L191888
open UaLaw

/-- References from L191888 to L191888 that resolve (chunk 0). -/
def ok_L191888_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 14, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 13, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨14, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨14, 0⟩, line := 12, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨17, 1⟩ } },
  { src := ⟨17, 1⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 12, tgt := { art := ⟨19, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨19, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨20, 0⟩, line := 10, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨20, 0⟩, line := 11, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 10, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨22, 0⟩, line := 13, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 13, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨22, 0⟩, line := 13, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨22, 0⟩, line := 18, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 20, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨24, 0⟩, line := 9, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 9, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 9, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨27, 0⟩, line := 5, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L191888_0_resolve : allResolve L191888.act ok_L191888_0 = true := by decide +kernel

end UaLaw.Refs.L191888
