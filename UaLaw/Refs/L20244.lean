import UaLaw.Acts.L20244
import UaLaw.Acts.L343023
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну таємницю". -/
namespace UaLaw.Refs.L20244
open UaLaw

/-- References from L20244 to L20244 that resolve (chunk 0). -/
def ok_L20244_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨15, 0⟩, line := 11, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨24, 0⟩, line := 9, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨26, 0⟩, line := 8, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 9, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨26, 0⟩, line := 12, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨27, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨27, 0⟩, line := 10, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 10, tgt := { art := ⟨25, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨28, 0⟩, line := 8, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨34, 0⟩, line := 5, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L20244_0_resolve : allResolve L20244.act ok_L20244_0 = true := by decide +kernel

/-- References from L20244 to L343023 that resolve (chunk 0). -/
def ok_L343023_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 60, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L343023_0_resolve : allResolve L343023.act ok_L343023_0 = true := by decide +kernel

/-- References from L20244 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨23, 0⟩, line := 7, tgt := { art := ⟨111, 1⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L20244
