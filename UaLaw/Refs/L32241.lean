import UaLaw.Acts.L32241
import UaLaw.Acts.L132587
import UaLaw.Acts.L9419
import UaLaw.Acts.L380336
import UaLaw.Acts.L525291

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про місцеві державні адміністрації". -/
namespace UaLaw.Refs.L32241
open UaLaw

/-- References from L32241 to L132587 that resolve (chunk 0). -/
def ok_L132587_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨41, 0⟩, line := 15, tgt := { art := ⟨12, 0⟩ } }
]

theorem ok_L132587_0_resolve : allResolve L132587.act ok_L132587_0 = true := by decide +kernel

/-- References from L32241 to L32241 that resolve (chunk 0). -/
def ok_L32241_0 : List Ref := [
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨46, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨46, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨46, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨46, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨46, 0⟩, line := 7, tgt := { art := ⟨10, 0⟩ } }
]

theorem ok_L32241_0_resolve : allResolve L32241.act ok_L32241_0 = true := by decide +kernel

/-- References from L32241 to L9419 that resolve (chunk 0). -/
def ok_L9419_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨44, 0⟩ } }
]

theorem ok_L9419_0_resolve : allResolve L9419.act ok_L9419_0 = true := by decide +kernel

/-- References from L32241 to L380336 that resolve (chunk 0). -/
def ok_L380336_0 : List Ref := [
  { src := ⟨50, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨50, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L380336_0_resolve : allResolve L380336.act ok_L380336_0 = true := by decide +kernel

/-- References from L32241 to L525291 that resolve (chunk 0). -/
def ok_L525291_0 : List Ref := [
  { src := ⟨50, 0⟩, line := 10, tgt := { art := ⟨8, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨50, 0⟩, line := 10, tgt := { art := ⟨8, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨50, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨50, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_L525291_0_resolve : allResolve L525291.act ok_L525291_0 = true := by decide +kernel

end UaLaw.Refs.L32241
