import UaLaw.Acts.L150750

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державні гарантії соціального захисту військовослужбовців, які звільняються із служби у зв'язку з реформуванням Збройних Сил України, та членів їхніх сімей". -/
namespace UaLaw.Refs.L150750
open UaLaw

/-- References from L150750 to L150750 that resolve (chunk 0). -/
def ok_L150750_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 24, tgt := { art := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 24, tgt := { art := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 24, tgt := { art := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨1, 0⟩, line := 24, tgt := { art := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨1, 0⟩, line := 24, tgt := { art := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨1, 0⟩, line := 24, tgt := { art := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨1, 0⟩, line := 24, tgt := { art := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨1, 0⟩, line := 24, tgt := { art := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L150750_0_resolve : allResolve L150750.act ok_L150750_0 = true := by decide +kernel

end UaLaw.Refs.L150750
