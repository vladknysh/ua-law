import UaLaw.Acts.L376594
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про громадські об'єднання". -/
namespace UaLaw.Refs.L376594
open UaLaw

/-- References from L376594 to L376594 that resolve (chunk 0). -/
def ok_L376594_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨9, 0⟩, line := 15, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 15, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 16, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 16, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 16, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 16, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨28, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨28, 0⟩, line := 8, tgt := { art := ⟨28, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L376594_0_resolve : allResolve L376594.act ok_L376594_0 = true := by decide +kernel

/-- References from L376594 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨133, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L376594 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨28, 0⟩, line := 3, tgt := { art := ⟨111, 1⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L376594
