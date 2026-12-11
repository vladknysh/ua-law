import UaLaw.Acts.L116231
import UaLaw.Acts.L499296
import UaLaw.Acts.L22927

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про контррозвідувальну діяльність". -/
namespace UaLaw.Refs.L116231
open UaLaw

/-- References from L116231 to L116231 that resolve (chunk 0). -/
def ok_L116231_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L116231_0_resolve : allResolve L116231.act ok_L116231_0 = true := by decide +kernel

/-- References from L116231 to L499296 that resolve (chunk 0). -/
def ok_L499296_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨6, 0⟩, line := 20, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 15, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L499296_0_resolve : allResolve L499296.act ok_L499296_0 = true := by decide +kernel

/-- References from L116231 to L22927 that resolve (chunk 0). -/
def ok_L22927_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L22927_0_resolve : allResolve L22927.act ok_L22927_0 = true := by decide +kernel

end UaLaw.Refs.L116231
