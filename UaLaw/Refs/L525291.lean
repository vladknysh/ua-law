import UaLaw.Acts.L525291

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про засудження та заборону пропаганди російської імперської політики в Україні і деколонізацію топонімії". -/
namespace UaLaw.Refs.L525291
open UaLaw

/-- References from L525291 to L525291 that resolve (chunk 0). -/
def ok_L525291_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 15, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 28, tgt := { art := ⟨5, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 28, tgt := { art := ⟨5, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L525291_0_resolve : allResolve L525291.act ok_L525291_0 = true := by decide +kernel

end UaLaw.Refs.L525291
