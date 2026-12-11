import UaLaw.Acts.L510587

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про запобігання загрозам національній безпеці, пов'язаним із надмірним впливом осіб, які мають значну економічну та політичну вагу в суспільному житті (олігархів)". -/
namespace UaLaw.Refs.L510587
open UaLaw

/-- References from L510587 to L510587 that resolve (chunk 0). -/
def ok_L510587_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 10, tgt := { art := ⟨8, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 14, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L510587_0_resolve : allResolve L510587.act ok_L510587_0 = true := by decide +kernel

end UaLaw.Refs.L510587
