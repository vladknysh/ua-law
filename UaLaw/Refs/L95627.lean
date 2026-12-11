import UaLaw.Acts.L95627

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості державного регулювання діяльності суб'єктів господарювання, пов'язаної з виробництвом, експортом, імпортом дисків для лазерних систем зчитування". -/
namespace UaLaw.Refs.L95627
open UaLaw

/-- References from L95627 to L95627 that resolve (chunk 0). -/
def ok_L95627_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨9, 1⟩ } },
  { src := ⟨9, 1⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L95627_0_resolve : allResolve L95627.act ok_L95627_0 = true := by decide +kernel

/-- References from L95627 to L95627 that provably fail, each with its fault. -/
def broken_L95627 : List (Ref × Fault) := [
  ({ src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } }, .pointRepealed)
]

theorem broken_L95627_fail : allFail L95627.act broken_L95627 = true := by decide +kernel

end UaLaw.Refs.L95627
