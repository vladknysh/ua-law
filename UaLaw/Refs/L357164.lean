import UaLaw.Acts.L357164
import UaLaw.Acts.L357168
import UaLaw.Acts.L20722
import UaLaw.Acts.KPK
import UaLaw.Acts.L374963
import UaLaw.Acts.L430842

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

/-- References from L357164 to L357168 that resolve (chunk 0). -/
def ok_L357168_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 21, tgt := { art := ⟨12, 0⟩ } }
]

theorem ok_L357168_0_resolve : allResolve L357168.act ok_L357168_0 = true := by decide +kernel

/-- References from L357164 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 26, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨5, 0⟩, line := 26, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨5, 0⟩, line := 26, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

/-- References from L357164 to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 28, tgt := { art := ⟨537, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

/-- References from L357164 to L374963 that resolve (chunk 0). -/
def ok_L374963_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 41, tgt := { art := ⟨52, 0⟩ } }
]

theorem ok_L374963_0_resolve : allResolve L374963.act ok_L374963_0 = true := by decide +kernel

/-- References from L357164 to L430842 that resolve (chunk 0). -/
def ok_L430842_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 43, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } }
]

theorem ok_L430842_0_resolve : allResolve L430842.act ok_L430842_0 = true := by decide +kernel

end UaLaw.Refs.L357164
