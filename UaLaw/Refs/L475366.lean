import UaLaw.Acts.L475366
import UaLaw.Acts.L430842
import UaLaw.Acts.L458170
import UaLaw.Acts.L433082

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Вищий антикорупційний суд". -/
namespace UaLaw.Refs.L475366
open UaLaw

/-- References from L475366 to L430842 that resolve (chunk 0). -/
def ok_L430842_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } }
]

theorem ok_L430842_0_resolve : allResolve L430842.act ok_L430842_0 = true := by decide +kernel

/-- References from L475366 to L475366 that resolve (chunk 0). -/
def ok_L475366_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L475366_0_resolve : allResolve L475366.act ok_L475366_0 = true := by decide +kernel

/-- References from L475366 to L458170 that resolve (chunk 0). -/
def ok_L458170_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨69, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L458170_0_resolve : allResolve L458170.act ok_L458170_0 = true := by decide +kernel

/-- References from L475366 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

end UaLaw.Refs.L475366
