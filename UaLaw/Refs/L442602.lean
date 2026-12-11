import UaLaw.Acts.L442602

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про доступ до архівів репресивних органів комуністичного тоталітарного режиму 1917-1991 років". -/
namespace UaLaw.Refs.L442602
open UaLaw

/-- References from L442602 to L442602 that resolve (chunk 0). -/
def ok_L442602_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 15, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L442602_0_resolve : allResolve L442602.act ok_L442602_0 = true := by decide +kernel

end UaLaw.Refs.L442602
