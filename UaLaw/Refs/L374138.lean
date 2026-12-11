import UaLaw.Acts.L374138
import UaLaw.Acts.L503502
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості страхування сільськогосподарської продукції з державною підтримкою". -/
namespace UaLaw.Refs.L374138
open UaLaw

/-- References from L374138 to L503502 that resolve (chunk 0). -/
def ok_L503502_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 16, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨18, 0⟩ } }
]

theorem ok_L503502_0_resolve : allResolve L503502.act ok_L503502_0 = true := by decide +kernel

/-- References from L374138 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

/-- References from L374138 to L374138 that resolve (chunk 0). -/
def ok_L374138_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L374138_0_resolve : allResolve L374138.act ok_L374138_0 = true := by decide +kernel

end UaLaw.Refs.L374138
