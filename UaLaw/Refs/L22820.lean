import UaLaw.Acts.L22820

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Службу безпеки України". -/
namespace UaLaw.Refs.L22820
open UaLaw

/-- References from L22820 to L22820 that resolve (chunk 0). -/
def ok_L22820_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨19, 2⟩, line := 5, tgt := { art := ⟨19, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 8, tgt := { art := ⟨25, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 8, tgt := { art := ⟨25, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨28, 0⟩, line := 8, tgt := { art := ⟨25, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨28, 0⟩, line := 8, tgt := { art := ⟨25, 0⟩, point := some ⟨7, 0⟩ } }
]

theorem ok_L22820_0_resolve : allResolve L22820.act ok_L22820_0 = true := by decide +kernel

end UaLaw.Refs.L22820
