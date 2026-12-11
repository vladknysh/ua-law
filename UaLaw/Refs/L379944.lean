import UaLaw.Acts.L379944

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про передачу, примусове відчуження або вилучення майна в умовах правового режиму воєнного чи надзвичайного стану". -/
namespace UaLaw.Refs.L379944
open UaLaw

/-- References from L379944 to L379944 that resolve (chunk 0). -/
def ok_L379944_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 12, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨14, 1⟩, line := 14, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 14, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 1⟩, line := 16, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 16, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 1⟩, line := 25, tgt := { art := ⟨14, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨14, 1⟩, line := 35, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 35, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 1⟩, line := 35, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 1⟩, line := 59, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 67, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 71, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L379944_0_resolve : allResolve L379944.act ok_L379944_0 = true := by decide +kernel

end UaLaw.Refs.L379944
