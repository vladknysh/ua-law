import UaLaw.Acts.L185508
import UaLaw.Acts.L501486
import UaLaw.Acts.L129651

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про реабілітацію осіб з інвалідністю в Україні". -/
namespace UaLaw.Refs.L185508
open UaLaw

/-- References from L185508 to L501486 that resolve (chunk 0). -/
def ok_L501486_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 52, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L501486_0_resolve : allResolve L501486.act ok_L501486_0 = true := by decide +kernel

/-- References from L185508 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨26, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

/-- References from L185508 to L185508 that resolve (chunk 0). -/
def ok_L185508_0 : List Ref := [
  { src := ⟨26, 0⟩, line := 34, tgt := { art := ⟨26, 0⟩, part := ⟨18, 0⟩ } },
  { src := ⟨26, 0⟩, line := 36, tgt := { art := ⟨26, 0⟩, part := ⟨18, 0⟩ } },
  { src := ⟨26, 0⟩, line := 38, tgt := { art := ⟨26, 0⟩, part := ⟨18, 0⟩ } }
]

theorem ok_L185508_0_resolve : allResolve L185508.act ok_L185508_0 = true := by decide +kernel

end UaLaw.Refs.L185508
