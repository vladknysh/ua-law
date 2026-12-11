import UaLaw.Acts.L498640
import UaLaw.Acts.L438365

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про надання будівельної продукції на ринку". -/
namespace UaLaw.Refs.L498640
open UaLaw

/-- References from L498640 to L498640 that resolve (chunk 0). -/
def ok_L498640_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 16, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 16, tgt := { art := ⟨28, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 18, tgt := { art := ⟨17, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 9, tgt := { art := ⟨21, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 9, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨26, 0⟩, line := 3, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨17, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 5, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 10, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 9, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 9, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨29, 0⟩, line := 35, tgt := { art := ⟨29, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 37, tgt := { art := ⟨29, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 41, tgt := { art := ⟨29, 0⟩, part := ⟨18, 0⟩ } },
  { src := ⟨29, 0⟩, line := 42, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 45, tgt := { art := ⟨29, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨29, 0⟩, line := 45, tgt := { art := ⟨29, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨29, 0⟩, line := 51, tgt := { art := ⟨29, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 60, tgt := { art := ⟨29, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨29, 0⟩, line := 62, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨29, 0⟩, line := 78, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨35, 0⟩, line := 14, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨35, 0⟩, line := 21, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨35, 0⟩, line := 28, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨40, 0⟩, line := 10, tgt := { art := ⟨37, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨40, 0⟩, line := 10, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨40, 0⟩, line := 10, tgt := { art := ⟨40, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨43, 0⟩, line := 11, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨45, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨45, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨45, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨45, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨45, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L498640_0_resolve : allResolve L498640.act ok_L498640_0 = true := by decide +kernel

/-- References from L498640 to L438365 that resolve (chunk 0). -/
def ok_L438365_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 18, tgt := { art := ⟨11, 2⟩, part := ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 84, tgt := { art := ⟨38, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨35, 0⟩, line := 5, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨35, 0⟩, line := 33, tgt := { art := ⟨37, 1⟩ } },
  { src := ⟨36, 0⟩, line := 4, tgt := { art := ⟨33, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 4, tgt := { art := ⟨44, 0⟩ } }
]

theorem ok_L438365_0_resolve : allResolve L438365.act ok_L438365_0 = true := by decide +kernel

end UaLaw.Refs.L498640
