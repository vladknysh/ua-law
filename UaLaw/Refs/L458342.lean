import UaLaw.Acts.L458342
import UaLaw.Acts.KPB

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про фінансову реструктуризацію". -/
namespace UaLaw.Refs.L458342
open UaLaw

/-- References from L458342 to L458342 that resolve (chunk 0). -/
def ok_L458342_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨18, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 33, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 33, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨21, 0⟩, line := 16, tgt := { art := ⟨21, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨21, 0⟩, line := 20, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨23, 0⟩, line := 12, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨23, 0⟩, line := 13, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 13, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨23, 0⟩, line := 14, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨23, 0⟩, line := 16, tgt := { art := ⟨5, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨25, 0⟩, line := 40, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨25, 0⟩, line := 42, tgt := { art := ⟨5, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨27, 0⟩, line := 9, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨27, 0⟩, line := 10, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 11, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 12, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨27, 0⟩, line := 12, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L458342_0_resolve : allResolve L458342.act ok_L458342_0 = true := by decide +kernel

/-- References from L458342 to KPB that resolve (chunk 0). -/
def ok_KPB_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨42, 0⟩ } }
]

theorem ok_KPB_0_resolve : allResolve KPB.act ok_KPB_0 = true := by decide +kernel

end UaLaw.Refs.L458342
