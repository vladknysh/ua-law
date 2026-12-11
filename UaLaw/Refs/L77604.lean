import UaLaw.Acts.L77604
import UaLaw.Acts.KTsZ

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про об'єкти підвищеної небезпеки". -/
namespace UaLaw.Refs.L77604
open UaLaw

/-- References from L77604 to KTsZ that resolve (chunk 0). -/
def ok_KTsZ_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 23, tgt := { art := ⟨68, 0⟩ } }
]

theorem ok_KTsZ_0_resolve : allResolve KTsZ.act ok_KTsZ_0 = true := by decide +kernel

/-- References from L77604 to L77604 that resolve (chunk 0). -/
def ok_L77604_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 23, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L77604_0_resolve : allResolve L77604.act ok_L77604_0 = true := by decide +kernel

end UaLaw.Refs.L77604
