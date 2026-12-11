import UaLaw.Acts.L485450
import UaLaw.Acts.L432363
import UaLaw.Acts.L20722
import UaLaw.Acts.L22817

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про фахову передвищу освіту". -/
namespace UaLaw.Refs.L485450
open UaLaw

/-- References from L485450 to L432363 that resolve (chunk 0). -/
def ok_L432363_0 : List Ref := [
  { src := ⟨38, 0⟩, line := 11, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L432363_0_resolve : allResolve L432363.act ok_L432363_0 = true := by decide +kernel

/-- References from L485450 to L485450 that resolve (chunk 0). -/
def ok_L485450_0 : List Ref := [
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨46, 0⟩, line := 11, tgt := { art := ⟨46, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨67, 0⟩, line := 3, tgt := { art := ⟨66, 0⟩ } },
  { src := ⟨72, 0⟩, line := 12, tgt := { art := ⟨72, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨72, 0⟩, line := 16, tgt := { art := ⟨72, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L485450_0_resolve : allResolve L485450.act ok_L485450_0 = true := by decide +kernel

/-- References from L485450 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨43, 0⟩, line := 18, tgt := { art := ⟨10, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

/-- References from L485450 to L22817 that resolve (chunk 0). -/
def ok_L22817_0 : List Ref := [
  { src := ⟨44, 0⟩, line := 14, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L22817_0_resolve : allResolve L22817.act ok_L22817_0 = true := by decide +kernel

end UaLaw.Refs.L485450
