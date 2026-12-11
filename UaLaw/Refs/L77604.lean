import UaLaw.Acts.L77604
import UaLaw.Acts.KTsZ
import UaLaw.Acts.L512022
import UaLaw.Acts.L9419

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про об'єкти підвищеної небезпеки". -/
namespace UaLaw.Refs.L77604
open UaLaw

/-- References from L77604 to KTsZ that resolve (chunk 0). -/
def ok_KTsZ_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 23, tgt := { art := ⟨68, 0⟩ } }
]

theorem ok_KTsZ_0_resolve : allResolve KTsZ.act ok_KTsZ_0 = true := by decide +kernel

/-- References from L77604 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

/-- References from L77604 to L77604 that resolve (chunk 0). -/
def ok_L77604_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 23, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L77604_0_resolve : allResolve L77604.act ok_L77604_0 = true := by decide +kernel

/-- References from L77604 to L9419 that resolve (chunk 0). -/
def ok_L9419_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 31, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L9419_0_resolve : allResolve L9419.act ok_L9419_0 = true := by decide +kernel

end UaLaw.Refs.L77604
