import UaLaw.Acts.L552059
import UaLaw.Acts.L271649

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основні засади житлової політики". -/
namespace UaLaw.Refs.L552059
open UaLaw

/-- References from L552059 to L552059 that resolve (chunk 0). -/
def ok_L552059_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 16, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨26, 0⟩, line := 9, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨27, 0⟩, line := 17, tgt := { art := ⟨25, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨30, 0⟩, line := 7, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 36, tgt := { art := ⟨32, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L552059_0_resolve : allResolve L552059.act ok_L552059_0 = true := by decide +kernel

/-- References from L552059 to L271649 that resolve (chunk 0). -/
def ok_L271649_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L271649_0_resolve : allResolve L271649.act ok_L271649_0 = true := by decide +kernel

end UaLaw.Refs.L552059
