import UaLaw.Acts.L357164
import UaLaw.Acts.KPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про судовий збір". -/
namespace UaLaw.Refs.L357164
open UaLaw

/-- References from L357164 to L357164 that resolve (chunk 0). -/
def ok_L357164_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 142, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 51, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨6, 0⟩, line := 29, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 10, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 10, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L357164_0_resolve : allResolve L357164.act ok_L357164_0 = true := by decide +kernel

/-- References from L357164 to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 28, tgt := { art := ⟨537, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

end UaLaw.Refs.L357164
