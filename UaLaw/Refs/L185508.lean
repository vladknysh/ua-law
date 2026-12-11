import UaLaw.Acts.L185508

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про реабілітацію осіб з інвалідністю в Україні". -/
namespace UaLaw.Refs.L185508
open UaLaw

/-- References from L185508 to L185508 that resolve (chunk 0). -/
def ok_L185508_0 : List Ref := [
  { src := ⟨26, 0⟩, line := 34, tgt := { art := ⟨26, 0⟩, part := ⟨18, 0⟩ } },
  { src := ⟨26, 0⟩, line := 36, tgt := { art := ⟨26, 0⟩, part := ⟨18, 0⟩ } },
  { src := ⟨26, 0⟩, line := 38, tgt := { art := ⟨26, 0⟩, part := ⟨18, 0⟩ } }
]

theorem ok_L185508_0_resolve : allResolve L185508.act ok_L185508_0 = true := by decide +kernel

end UaLaw.Refs.L185508
