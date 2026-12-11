import UaLaw.Acts.L6691
import UaLaw.Acts.L17656
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про видобування і переробку уранових руд". -/
namespace UaLaw.Refs.L6691
open UaLaw

/-- References from L6691 to L6691 that resolve (chunk 0). -/
def ok_L6691_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩ } }
]

theorem ok_L6691_0_resolve : allResolve L6691.act ok_L6691_0 = true := by decide +kernel

/-- References from L6691 to L17656 that resolve (chunk 0). -/
def ok_L17656_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 5, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨15, 0⟩, line := 5, tgt := { art := ⟨45, 0⟩ } }
]

theorem ok_L17656_0_resolve : allResolve L17656.act ok_L17656_0 = true := by decide +kernel

/-- References from L6691 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

end UaLaw.Refs.L6691
