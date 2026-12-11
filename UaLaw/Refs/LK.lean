import UaLaw.Acts.LK

set_option maxRecDepth 100000

/-! Cross-references found in Лісовий кодекс України. -/
namespace UaLaw.Refs.LK
open UaLaw

/-- References from LK to LK that resolve (chunk 0). -/
def ok_LK_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 7, tgt := { art := ⟨78, 0⟩, part := 0 } },
  { src := ⟨43, 0⟩, line := 4, tgt := { art := ⟨43, 0⟩, part := 1 } },
  { src := ⟨44, 0⟩, line := 3, tgt := { art := ⟨43, 0⟩, part := 0 } },
  { src := ⟨66, 0⟩, line := 6, tgt := { art := ⟨66, 0⟩, part := 1 } },
  { src := ⟨69, 0⟩, line := 24, tgt := { art := ⟨22, 0⟩, part := 0 } },
  { src := ⟨69, 0⟩, line := 25, tgt := { art := ⟨78, 0⟩, part := 0 } },
  { src := ⟨78, 0⟩, line := 14, tgt := { art := ⟨78, 0⟩, part := 1, point := some ⟨4, 0⟩ } },
  { src := ⟨78, 0⟩, line := 14, tgt := { art := ⟨78, 0⟩, part := 1, point := some ⟨5, 0⟩ } },
  { src := ⟨78, 0⟩, line := 14, tgt := { art := ⟨78, 0⟩, part := 1, point := some ⟨6, 0⟩ } },
  { src := ⟨78, 0⟩, line := 14, tgt := { art := ⟨78, 0⟩, part := 1, point := some ⟨7, 0⟩ } },
  { src := ⟨78, 0⟩, line := 14, tgt := { art := ⟨78, 0⟩, part := 1, point := some ⟨8, 0⟩ } }
]

theorem ok_LK_0_resolve : allResolve LK.act ok_LK_0 = true := by decide +kernel

end UaLaw.Refs.LK
