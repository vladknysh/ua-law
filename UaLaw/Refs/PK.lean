import UaLaw.Acts.PK
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Повітряний кодекс України. -/
namespace UaLaw.Refs.PK
open UaLaw

/-- References from PK to PK that resolve (chunk 0). -/
def ok_PK_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨57, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨63, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨119, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 14, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨4, 0⟩, line := 19, tgt := { art := ⟨39, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 11, tgt := { art := ⟨10, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨10, 0⟩, line := 27, tgt := { art := ⟨52, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 1⟩, line := 25, tgt := { art := ⟨12, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 1⟩, line := 25, tgt := { art := ⟨12, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨44, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 6, tgt := { art := ⟨16, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 18, tgt := { art := ⟨16, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 9, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨21, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨122, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 21, tgt := { art := ⟨4, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨46, 0⟩, line := 8, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨46, 0⟩, line := 9, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨49, 0⟩, line := 13, tgt := { art := ⟨49, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨51, 0⟩, line := 6, tgt := { art := ⟨48, 0⟩ } },
  { src := ⟨51, 0⟩, line := 6, tgt := { art := ⟨52, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨51, 0⟩, line := 6, tgt := { art := ⟨60, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨51, 0⟩, line := 6, tgt := { art := ⟨60, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨69, 0⟩, line := 19, tgt := { art := ⟨69, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨69, 0⟩, line := 27, tgt := { art := ⟨69, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨69, 0⟩, line := 27, tgt := { art := ⟨69, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 5, tgt := { art := ⟨73, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨98, 0⟩, line := 13, tgt := { art := ⟨98, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨100, 0⟩, line := 5, tgt := { art := ⟨100, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨100, 0⟩, line := 6, tgt := { art := ⟨100, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨102, 0⟩, line := 9, tgt := { art := ⟨102, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨104, 0⟩, line := 14, tgt := { art := ⟨104, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨104, 0⟩, line := 19, tgt := { art := ⟨104, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨104, 0⟩, line := 19, tgt := { art := ⟨105, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨105, 0⟩, line := 3, tgt := { art := ⟨104, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨105, 0⟩, line := 3, tgt := { art := ⟨104, 0⟩ } },
  { src := ⟨105, 0⟩, line := 8, tgt := { art := ⟨104, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨105, 0⟩, line := 8, tgt := { art := ⟨104, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨106, 0⟩, line := 3, tgt := { art := ⟨105, 0⟩, part := ⟨5, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨106, 0⟩, line := 3, tgt := { art := ⟨105, 0⟩, part := ⟨5, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨106, 0⟩, line := 8, tgt := { art := ⟨104, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨120, 0⟩, line := 20, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨127, 0⟩, line := 8, tgt := { art := ⟨118, 0⟩ } },
  { src := ⟨127, 0⟩, line := 24, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨127, 0⟩, line := 41, tgt := { art := ⟨69, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨129, 0⟩, line := 3, tgt := { art := ⟨127, 0⟩ } },
  { src := ⟨129, 0⟩, line := 8, tgt := { art := ⟨129, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨129, 0⟩, line := 9, tgt := { art := ⟨129, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_PK_0_resolve : allResolve PK.act ok_PK_0 = true := by decide +kernel

/-- References from PK to PK that provably fail, each with its fault. -/
def broken_PK : List (Ref × Fault) := [
  ({ src := ⟨72, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } }, .noPoint)
]

theorem broken_PK_fail : allFail PK.act broken_PK = true := by decide +kernel

/-- References from PK to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨117, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

end UaLaw.Refs.PK
