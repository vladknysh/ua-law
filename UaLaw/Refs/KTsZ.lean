import UaLaw.Acts.KTsZ
import UaLaw.Acts.TsK
import UaLaw.Acts.TsPK

set_option maxRecDepth 100000

/-! Cross-references found in Кодекс цивільного захисту України. -/
namespace UaLaw.Refs.KTsZ
open UaLaw

/-- References from KTsZ to KTsZ that resolve (chunk 0). -/
def ok_KTsZ_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 14, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨17, 1⟩, line := 63, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨20, 0⟩, line := 28, tgt := { art := ⟨133, 0⟩ } },
  { src := ⟨22, 0⟩, line := 26, tgt := { art := ⟨133, 0⟩ } },
  { src := ⟨23, 0⟩, line := 27, tgt := { art := ⟨133, 0⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨31, 0⟩, line := 8, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 27, tgt := { art := ⟨32, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨32, 0⟩, line := 54, tgt := { art := ⟨32, 0⟩, part := ⟨16, 0⟩ } },
  { src := ⟨33, 0⟩, line := 69, tgt := { art := ⟨33, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 83, tgt := { art := ⟨33, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 83, tgt := { art := ⟨33, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨36, 0⟩, line := 19, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨57, 0⟩, line := 24, tgt := { art := ⟨57, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨63, 0⟩, line := 13, tgt := { art := ⟨63, 0⟩, part := ⟨13, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨63, 0⟩, line := 13, tgt := { art := ⟨63, 0⟩, part := ⟨13, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨63, 0⟩, line := 13, tgt := { art := ⟨63, 0⟩, part := ⟨13, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨66, 0⟩, line := 8, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨66, 0⟩, line := 12, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨66, 0⟩, line := 13, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨66, 0⟩, line := 17, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨66, 0⟩, line := 18, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨66, 0⟩, line := 23, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨66, 0⟩, line := 25, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨66, 0⟩, line := 26, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨66, 0⟩, line := 27, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨68, 0⟩, line := 8, tgt := { art := ⟨68, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨79, 0⟩, line := 28, tgt := { art := ⟨103, 0⟩ } },
  { src := ⟨86, 0⟩, line := 9, tgt := { art := ⟨86, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨99, 0⟩, line := 9, tgt := { art := ⟨107, 0⟩ } },
  { src := ⟨106, 0⟩, line := 21, tgt := { art := ⟨106, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨106, 0⟩, line := 24, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨106, 0⟩, line := 24, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨106, 0⟩, line := 24, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨106, 0⟩, line := 24, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨106, 0⟩, line := 24, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨118, 1⟩, line := 3, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨118, 1⟩, line := 3, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨118, 1⟩, line := 6, tgt := { art := ⟨118, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨118, 1⟩, line := 7, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨118, 1⟩, line := 7, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨118, 1⟩, line := 14, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨118, 1⟩, line := 14, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨118, 1⟩, line := 14, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨118, 2⟩, line := 4, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨118, 2⟩, line := 5, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨118, 2⟩, line := 6, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨118, 2⟩, line := 7, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨118, 2⟩, line := 8, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨118, 2⟩, line := 9, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨118, 2⟩, line := 10, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨118, 2⟩, line := 11, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨118, 2⟩, line := 12, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨118, 3⟩, line := 3, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨118, 3⟩, line := 3, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨118, 3⟩, line := 4, tgt := { art := ⟨118, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨118, 3⟩, line := 4, tgt := { art := ⟨118, 3⟩, part := ⟨7, 0⟩ } },
  { src := ⟨118, 3⟩, line := 5, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨118, 3⟩, line := 5, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨118, 3⟩, line := 5, tgt := { art := ⟨118, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨118, 3⟩, line := 6, tgt := { art := ⟨118, 3⟩, part := ⟨7, 0⟩ } },
  { src := ⟨120, 0⟩, line := 7, tgt := { art := ⟨120, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨129, 0⟩, line := 20, tgt := { art := ⟨129, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨129, 0⟩, line := 26, tgt := { art := ⟨129, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨129, 0⟩, line := 35, tgt := { art := ⟨129, 0⟩, part := ⟨16, 0⟩ } },
  { src := ⟨129, 0⟩, line := 35, tgt := { art := ⟨129, 0⟩, part := ⟨17, 0⟩ } },
  { src := ⟨129, 0⟩, line := 35, tgt := { art := ⟨129, 0⟩, part := ⟨18, 0⟩ } },
  { src := ⟨129, 0⟩, line := 35, tgt := { art := ⟨129, 0⟩, part := ⟨19, 0⟩ } },
  { src := ⟨129, 0⟩, line := 61, tgt := { art := ⟨129, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_KTsZ_0_resolve : allResolve KTsZ.act ok_KTsZ_0 = true := by decide +kernel

/-- References from KTsZ to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨66, 0⟩, line := 46, tgt := { art := ⟨1200, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

/-- References from KTsZ to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨106, 0⟩, line := 20, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

end UaLaw.Refs.KTsZ
