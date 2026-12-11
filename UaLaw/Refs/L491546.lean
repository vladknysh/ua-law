import UaLaw.Acts.L491546

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про тимчасові слідчі комісії і тимчасові спеціальні комісії Верховної Ради України". -/
namespace UaLaw.Refs.L491546
open UaLaw

/-- References from L491546 to L491546 that resolve (chunk 0). -/
def ok_L491546_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 31, tgt := { art := ⟨4, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 16, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨12, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 8, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 7, tgt := { art := ⟨3, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_L491546_0_resolve : allResolve L491546.act ok_L491546_0 = true := by decide +kernel

end UaLaw.Refs.L491546
