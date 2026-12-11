import UaLaw.Acts.L129720
import UaLaw.Acts.L20722

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про поховання та похоронну справу". -/
namespace UaLaw.Refs.L129720
open UaLaw

/-- References from L129720 to L129720 that resolve (chunk 0). -/
def ok_L129720_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 40, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨23, 1⟩ } },
  { src := ⟨8, 0⟩, line := 18, tgt := { art := ⟨23, 1⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨14, 0⟩, line := 32, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 34, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 1⟩, line := 10, tgt := { art := ⟨15, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 1⟩, line := 12, tgt := { art := ⟨15, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 1⟩, line := 13, tgt := { art := ⟨15, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 8, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 10, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨23, 1⟩, line := 17, tgt := { art := ⟨15, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨28, 0⟩, line := 3, tgt := { art := ⟨23, 1⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨23, 1⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨23, 1⟩ } },
  { src := ⟨30, 0⟩, line := 10, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨31, 0⟩, line := 3, tgt := { art := ⟨23, 1⟩ } },
  { src := ⟨31, 0⟩, line := 8, tgt := { art := ⟨23, 1⟩ } }
]

theorem ok_L129720_0_resolve : allResolve L129720.act ok_L129720_0 = true := by decide +kernel

/-- References from L129720 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨15, 1⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨15, 1⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨15, 1⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨15, 1⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨15, 1⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨15, 1⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨15, 1⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨15, 1⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨15, 1⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨15, 1⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨15, 1⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨15, 1⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨15, 1⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

end UaLaw.Refs.L129720
