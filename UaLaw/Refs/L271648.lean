import UaLaw.Acts.L271648
import UaLaw.Acts.L20722

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про оздоровлення та відпочинок дітей". -/
namespace UaLaw.Refs.L271648
open UaLaw

/-- References from L271648 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨1, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨1, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨1, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨1, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨1, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨1, 0⟩, line := 20, tgt := { art := ⟨10, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

/-- References from L271648 to L271648 that resolve (chunk 0). -/
def ok_L271648_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨28, 0⟩, line := 7, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L271648_0_resolve : allResolve L271648.act ok_L271648_0 = true := by decide +kernel

end UaLaw.Refs.L271648
