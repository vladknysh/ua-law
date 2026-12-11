import UaLaw.Acts.L548049
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.TsPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Військового омбудсмана". -/
namespace UaLaw.Refs.L548049
open UaLaw

/-- References from L548049 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨106, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L548049 to L548049 that resolve (chunk 0). -/
def ok_L548049_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 10, tgt := { art := ⟨18, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L548049_0_resolve : allResolve L548049.act ok_L548049_0 = true := by decide +kernel

/-- References from L548049 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

end UaLaw.Refs.L548049
