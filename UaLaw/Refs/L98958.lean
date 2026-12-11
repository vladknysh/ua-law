import UaLaw.Acts.L98958

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Військову службу правопорядку у Збройних Силах України". -/
namespace UaLaw.Refs.L98958
open UaLaw

/-- References from L98958 to L98958 that resolve (chunk 0). -/
def ok_L98958_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨7, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 15, tgt := { art := ⟨7, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L98958_0_resolve : allResolve L98958.act ok_L98958_0 = true := by decide +kernel

end UaLaw.Refs.L98958
