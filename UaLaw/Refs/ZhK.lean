import UaLaw.Acts.ZhK

set_option maxRecDepth 100000

/-! Cross-references found in Житловий кодекс України. -/
namespace UaLaw.Refs.ZhK
open UaLaw

/-- References from ZhK to ZhK that resolve (chunk 0). -/
def ok_ZhK_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := 2 } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨15, 0⟩, part := 0 } },
  { src := ⟨40, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩, part := 2 } },
  { src := ⟨40, 0⟩, line := 11, tgt := { art := ⟨40, 0⟩, part := 0, point := some ⟨4, 0⟩ } },
  { src := ⟨42, 0⟩, line := 3, tgt := { art := ⟨114, 0⟩, part := 1 } },
  { src := ⟨44, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩, part := 0, point := some ⟨4, 0⟩ } },
  { src := ⟨50, 0⟩, line := 5, tgt := { art := ⟨54, 0⟩, part := 5 } },
  { src := ⟨54, 0⟩, line := 4, tgt := { art := ⟨47, 0⟩, part := 0 } },
  { src := ⟨54, 0⟩, line := 5, tgt := { art := ⟨54, 0⟩, part := 1 } },
  { src := ⟨54, 0⟩, line := 5, tgt := { art := ⟨54, 0⟩, part := 2 } },
  { src := ⟨54, 0⟩, line := 7, tgt := { art := ⟨54, 0⟩, part := 2 } },
  { src := ⟨57, 0⟩, line := 4, tgt := { art := ⟨57, 0⟩, part := 1 } },
  { src := ⟨64, 0⟩, line := 5, tgt := { art := ⟨64, 0⟩, part := 2 } },
  { src := ⟨71, 0⟩, line := 15, tgt := { art := ⟨71, 0⟩, part := 0, point := some ⟨1, 0⟩ } },
  { src := ⟨71, 0⟩, line := 15, tgt := { art := ⟨71, 0⟩, part := 0, point := some ⟨2, 0⟩ } },
  { src := ⟨71, 0⟩, line := 15, tgt := { art := ⟨71, 0⟩, part := 0, point := some ⟨3, 0⟩ } },
  { src := ⟨71, 0⟩, line := 15, tgt := { art := ⟨71, 0⟩, part := 0, point := some ⟨4, 0⟩ } },
  { src := ⟨71, 0⟩, line := 15, tgt := { art := ⟨71, 0⟩, part := 0, point := some ⟨5, 0⟩ } },
  { src := ⟨71, 0⟩, line := 15, tgt := { art := ⟨71, 0⟩, part := 0, point := some ⟨6, 0⟩ } },
  { src := ⟨71, 0⟩, line := 15, tgt := { art := ⟨71, 0⟩, part := 0, point := some ⟨7, 0⟩ } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨91, 0⟩, part := 0 } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨92, 0⟩, part := 0 } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨93, 0⟩, part := 0 } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨94, 0⟩, part := 0 } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨95, 0⟩, part := 0 } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨96, 0⟩, part := 0 } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨97, 0⟩, part := 0 } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨98, 0⟩, part := 0 } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨99, 0⟩, part := 0 } },
  { src := ⟨86, 0⟩, line := 10, tgt := { art := ⟨114, 0⟩, part := 1 } },
  { src := ⟨92, 0⟩, line := 3, tgt := { art := ⟨91, 0⟩, part := 1 } },
  { src := ⟨92, 0⟩, line := 3, tgt := { art := ⟨91, 0⟩, part := 3 } },
  { src := ⟨94, 0⟩, line := 3, tgt := { art := ⟨93, 0⟩, part := 0 } },
  { src := ⟨100, 0⟩, line := 4, tgt := { art := ⟨100, 0⟩, part := 1 } },
  { src := ⟨101, 0⟩, line := 8, tgt := { art := ⟨51, 0⟩, part := 0 } },
  { src := ⟨101, 0⟩, line := 8, tgt := { art := ⟨52, 0⟩, part := 0 } },
  { src := ⟨101, 0⟩, line := 8, tgt := { art := ⟨53, 0⟩, part := 0 } },
  { src := ⟨104, 0⟩, line := 3, tgt := { art := ⟨63, 0⟩, part := 0 } },
  { src := ⟨104, 0⟩, line := 5, tgt := { art := ⟨104, 0⟩, part := 1 } },
  { src := ⟨106, 0⟩, line := 5, tgt := { art := ⟨106, 0⟩, part := 1 } },
  { src := ⟨109, 0⟩, line := 6, tgt := { art := ⟨132, 2⟩, part := 0 } },
  { src := ⟨109, 0⟩, line := 6, tgt := { art := ⟨132, 2⟩, part := 0 } },
  { src := ⟨109, 0⟩, line := 6, tgt := { art := ⟨109, 0⟩, part := 3 } },
  { src := ⟨113, 0⟩, line := 3, tgt := { art := ⟨50, 0⟩, part := 0 } },
  { src := ⟨117, 0⟩, line := 4, tgt := { art := ⟨117, 0⟩, part := 1 } },
  { src := ⟨123, 0⟩, line := 4, tgt := { art := ⟨103, 0⟩, part := 0 } },
  { src := ⟨123, 0⟩, line := 4, tgt := { art := ⟨104, 0⟩, part := 0 } },
  { src := ⟨123, 0⟩, line := 4, tgt := { art := ⟨105, 0⟩, part := 0 } },
  { src := ⟨123, 0⟩, line := 4, tgt := { art := ⟨106, 0⟩, part := 0 } },
  { src := ⟨125, 0⟩, line := 3, tgt := { art := ⟨124, 0⟩, part := 0 } },
  { src := ⟨126, 0⟩, line := 3, tgt := { art := ⟨114, 0⟩, part := 2 } },
  { src := ⟨126, 0⟩, line := 4, tgt := { art := ⟨102, 0⟩, part := 0 } },
  { src := ⟨132, 0⟩, line := 5, tgt := { art := ⟨132, 0⟩, part := 2 } },
  { src := ⟨132, 0⟩, line := 5, tgt := { art := ⟨125, 0⟩, part := 0 } },
  { src := ⟨132, 0⟩, line := 6, tgt := { art := ⟨114, 0⟩, part := 2 } },
  { src := ⟨134, 0⟩, line := 6, tgt := { art := ⟨37, 0⟩, part := 2 } },
  { src := ⟨135, 0⟩, line := 4, tgt := { art := ⟨146, 0⟩, part := 1 } },
  { src := ⟨136, 0⟩, line := 5, tgt := { art := ⟨45, 0⟩, part := 0 } },
  { src := ⟨136, 0⟩, line := 6, tgt := { art := ⟨171, 0⟩, part := 0 } },
  { src := ⟨143, 0⟩, line := 4, tgt := { art := ⟨83, 0⟩, part := 0 } },
  { src := ⟨143, 0⟩, line := 6, tgt := { art := ⟨86, 0⟩, part := 0 } },
  { src := ⟨145, 0⟩, line := 5, tgt := { art := ⟨145, 0⟩, part := 2 } },
  { src := ⟨145, 0⟩, line := 7, tgt := { art := ⟨64, 0⟩, part := 2 } },
  { src := ⟨148, 0⟩, line := 3, tgt := { art := ⟨147, 0⟩, part := 0, point := some ⟨1, 0⟩ } },
  { src := ⟨148, 0⟩, line := 3, tgt := { art := ⟨147, 0⟩, part := 0, point := some ⟨2, 0⟩ } },
  { src := ⟨148, 0⟩, line := 3, tgt := { art := ⟨147, 0⟩, part := 0, point := some ⟨4, 0⟩ } },
  { src := ⟨148, 0⟩, line := 3, tgt := { art := ⟨147, 0⟩, part := 0, point := some ⟨6, 0⟩ } },
  { src := ⟨148, 0⟩, line := 3, tgt := { art := ⟨147, 0⟩, part := 0, point := some ⟨7, 0⟩ } },
  { src := ⟨148, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := 1 } },
  { src := ⟨156, 0⟩, line := 6, tgt := { art := ⟨64, 0⟩, part := 2 } },
  { src := ⟨156, 0⟩, line := 6, tgt := { art := ⟨162, 0⟩, part := 0 } },
  { src := ⟨157, 0⟩, line := 3, tgt := { art := ⟨116, 0⟩, part := 1 } },
  { src := ⟨163, 0⟩, line := 3, tgt := { art := ⟨71, 0⟩, part := 4 } },
  { src := ⟨170, 0⟩, line := 4, tgt := { art := ⟨168, 0⟩, part := 0 } }
]

theorem ok_ZhK_0_resolve : allResolve ZhK.act ok_ZhK_0 = true := by decide +kernel

/-- References from ZhK to ZhK that provably fail, each with its fault. -/
def broken_ZhK : List (Ref × Fault) := [
  ({ src := ⟨40, 0⟩, line := 11, tgt := { art := ⟨40, 0⟩, part := 0, point := some ⟨2, 0⟩ } }, .pointRepealed),
  ({ src := ⟨145, 0⟩, line := 7, tgt := { art := ⟨144, 0⟩, part := 5 } }, .partRepealed)
]

theorem broken_ZhK_fail : allFail ZhK.act broken_ZhK = true := by decide +kernel

end UaLaw.Refs.ZhK
