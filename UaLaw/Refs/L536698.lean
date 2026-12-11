import UaLaw.Acts.L536698
import UaLaw.Acts.L469700
import UaLaw.Acts.L20722

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про дошкільну освіту". -/
namespace UaLaw.Refs.L536698
open UaLaw

/-- References from L536698 to L469700 that resolve (chunk 0). -/
def ok_L469700_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 18, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨5, 0⟩, line := 19, tgt := { art := ⟨70, 0⟩ } },
  { src := ⟨19, 0⟩, line := 12, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨19, 0⟩, line := 20, tgt := { art := ⟨77, 1⟩ } },
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨20, 0⟩, line := 10, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨58, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨31, 0⟩, line := 7, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨38, 0⟩, line := 34, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨50, 0⟩, line := 12, tgt := { art := ⟨30, 0⟩ } }
]

theorem ok_L469700_0_resolve : allResolve L469700.act ok_L469700_0 = true := by decide +kernel

/-- References from L536698 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨10, 1⟩ } },
  { src := ⟨19, 0⟩, line := 28, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨19, 0⟩, line := 28, tgt := { art := ⟨10, 1⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

/-- References from L536698 to L536698 that resolve (chunk 0). -/
def ok_L536698_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 15, tgt := { art := ⟨16, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 23, tgt := { art := ⟨16, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨17, 0⟩, line := 21, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 21, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 21, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 34, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 6, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L536698_0_resolve : allResolve L536698.act ok_L536698_0 = true := by decide +kernel

end UaLaw.Refs.L536698
