import UaLaw.Acts.L341530
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про соціальний діалог в Україні". -/
namespace UaLaw.Refs.L341530
open UaLaw

/-- References from L341530 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨133, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L341530 to L341530 that resolve (chunk 0). -/
def ok_L341530_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨11, 0⟩, line := 8, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L341530_0_resolve : allResolve L341530.act ok_L341530_0 = true := by decide +kernel

/-- References from L341530 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L341530
