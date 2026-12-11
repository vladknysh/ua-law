import UaLaw.Acts.L22253
import UaLaw.Acts.L345848
import UaLaw.Acts.L430842
import UaLaw.Acts.L270847

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про охорону праці". -/
namespace UaLaw.Refs.L22253
open UaLaw

/-- References from L22253 to L22253 that resolve (chunk 0). -/
def ok_L22253_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 43, tgt := { art := ⟨21, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨35, 0⟩, line := 7, tgt := { art := ⟨35, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨43, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨43, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L22253_0_resolve : allResolve L22253.act ok_L22253_0 = true := by decide +kernel

/-- References from L22253 to L345848 that resolve (chunk 0). -/
def ok_L345848_0 : List Ref := [
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨31, 0⟩ } }
]

theorem ok_L345848_0_resolve : allResolve L345848.act ok_L345848_0 = true := by decide +kernel

/-- References from L22253 to L430842 that resolve (chunk 0). -/
def ok_L430842_0 : List Ref := [
  { src := ⟨21, 0⟩, line := 41, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_L430842_0_resolve : allResolve L430842.act ok_L430842_0 = true := by decide +kernel

/-- References from L22253 to L270847 that resolve (chunk 0). -/
def ok_L270847_0 : List Ref := [
  { src := ⟨41, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L270847_0_resolve : allResolve L270847.act ok_L270847_0 = true := by decide +kernel

end UaLaw.Refs.L22253
