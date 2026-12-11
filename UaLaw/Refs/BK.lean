import UaLaw.Acts.BK
import UaLaw.Acts.L23176
import UaLaw.Acts.ZK
import UaLaw.Acts.L81073
import UaLaw.Acts.KUpAP
import UaLaw.Acts.L151977
import UaLaw.Acts.L466294
import UaLaw.Acts.L469700
import UaLaw.Acts.L129651
import UaLaw.Acts.L148833
import UaLaw.Acts.L24059
import UaLaw.Acts.L341257
import UaLaw.Acts.L17749
import UaLaw.Acts.L16459
import UaLaw.Acts.L7722

set_option maxRecDepth 100000

/-! Cross-references found in Бюджетний кодекс України. -/
namespace UaLaw.Refs.BK
open UaLaw

/-- References from BK to BK that resolve (chunk 0). -/
def ok_BK_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 36, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨2, 0⟩, line := 102, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 102, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 106, tgt := { art := ⟨24, 5⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 106, tgt := { art := ⟨24, 5⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 106, tgt := { art := ⟨24, 5⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 106, tgt := { art := ⟨24, 5⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 126, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 126, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨2, 0⟩, line := 126, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 126, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 2⟩ } },
  { src := ⟨2, 0⟩, line := 126, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 3⟩ } },
  { src := ⟨2, 0⟩, line := 126, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 14⟩ } },
  { src := ⟨2, 0⟩, line := 126, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 15⟩ } },
  { src := ⟨2, 0⟩, line := 126, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 16⟩ } },
  { src := ⟨2, 0⟩, line := 126, tgt := { art := ⟨71, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 2⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 9, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 23, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 35, tgt := { art := ⟨51, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 48, tgt := { art := ⟨57, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 49, tgt := { art := ⟨57, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 50, tgt := { art := ⟨16, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨13, 0⟩, line := 50, tgt := { art := ⟨78, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 50, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨13, 0⟩, line := 50, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 50, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨72, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨72, 0⟩ } },
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨16, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨16, 0⟩, line := 17, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨16, 0⟩, line := 18, tgt := { art := ⟨74, 0⟩ } },
  { src := ⟨16, 0⟩, line := 22, tgt := { art := ⟨16, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 53, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 35, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 41, tgt := { art := ⟨16, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 11, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 24, tgt := { art := ⟨20, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨23, 0⟩, line := 8, tgt := { art := ⟨57, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 14, tgt := { art := ⟨108, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨23, 0⟩, line := 28, tgt := { art := ⟨23, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨23, 0⟩, line := 30, tgt := { art := ⟨23, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨23, 0⟩, line := 40, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 6⟩ } },
  { src := ⟨23, 0⟩, line := 41, tgt := { art := ⟨24, 2⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 41, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 41, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 42, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 42, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨23, 0⟩, line := 42, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 2⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 2⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨24, 2⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨24, 2⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨24, 2⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 2⟩ } },
  { src := ⟨24, 2⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 3⟩ } },
  { src := ⟨24, 2⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 4⟩ } },
  { src := ⟨24, 2⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 5⟩ } },
  { src := ⟨24, 2⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 8⟩ } },
  { src := ⟨24, 2⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 9⟩ } },
  { src := ⟨24, 2⟩, line := 7, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 2⟩, line := 19, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨24, 2⟩, line := 19, tgt := { art := ⟨24, 2⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 2⟩, line := 20, tgt := { art := ⟨24, 2⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 2⟩, line := 20, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨24, 2⟩, line := 21, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 2⟩, line := 22, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨24, 2⟩, line := 23, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨24, 2⟩, line := 25, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨24, 2⟩, line := 27, tgt := { art := ⟨24, 2⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 2⟩, line := 27, tgt := { art := ⟨23, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨24, 2⟩, line := 27, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨24, 2⟩, line := 27, tgt := { art := ⟨103, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 2⟩, line := 27, tgt := { art := ⟨108, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨24, 3⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 4⟩ } },
  { src := ⟨24, 4⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 3⟩ } },
  { src := ⟨24, 5⟩, line := 5, tgt := { art := ⟨24, 2⟩, part := ⟨4, 0⟩ } },
  { src := ⟨24, 5⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨24, 5⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 9⟩ } },
  { src := ⟨24, 5⟩, line := 6, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 6⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 5⟩ } },
  { src := ⟨24, 6⟩, line := 6, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 14, tgt := { art := ⟨59, 0⟩ } },
  { src := ⟨28, 0⟩, line := 14, tgt := { art := ⟨60, 0⟩ } },
  { src := ⟨28, 0⟩, line := 14, tgt := { art := ⟨61, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨64, 1⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨66, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨69, 1⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨29, 0⟩, line := 5, tgt := { art := ⟨67, 1⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 15, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨29, 0⟩, line := 15, tgt := { art := ⟨64, 1⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 15, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 2⟩ } },
  { src := ⟨29, 0⟩, line := 29, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 29, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨29, 0⟩, line := 31, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 33, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 61, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 61, tgt := { art := ⟨64, 1⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨29, 0⟩, line := 61, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨37, 0⟩ } },
  { src := ⟨29, 0⟩, line := 61, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨37, 1⟩ } },
  { src := ⟨29, 0⟩, line := 61, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨37, 2⟩ } },
  { src := ⟨29, 0⟩, line := 61, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨38, 0⟩ } },
  { src := ⟨29, 0⟩, line := 61, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨38, 1⟩ } },
  { src := ⟨29, 0⟩, line := 61, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨39, 0⟩ } },
  { src := ⟨29, 0⟩, line := 61, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨29, 0⟩, line := 61, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨27, 0⟩ } },
  { src := ⟨29, 0⟩, line := 63, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 6⟩ } },
  { src := ⟨29, 0⟩, line := 63, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨36, 0⟩ } },
  { src := ⟨29, 0⟩, line := 63, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨36, 5⟩ } },
  { src := ⟨29, 0⟩, line := 63, tgt := { art := ⟨64, 1⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨29, 0⟩, line := 65, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨36, 1⟩ } },
  { src := ⟨29, 0⟩, line := 65, tgt := { art := ⟨64, 1⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨29, 0⟩, line := 70, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨36, 3⟩ } },
  { src := ⟨29, 0⟩, line := 70, tgt := { art := ⟨64, 1⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 1⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 1⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨28, 1⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨43, 1⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨43, 2⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨64, 1⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 1⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨29, 0⟩, line := 74, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 1⟩ } },
  { src := ⟨29, 0⟩, line := 76, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨36, 2⟩ } },
  { src := ⟨29, 0⟩, line := 76, tgt := { art := ⟨64, 1⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨29, 0⟩, line := 87, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 15⟩ } },
  { src := ⟨29, 0⟩, line := 99, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨29, 0⟩, line := 109, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨12, 1⟩ } },
  { src := ⟨29, 0⟩, line := 126, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 5⟩ } },
  { src := ⟨29, 0⟩, line := 145, tgt := { art := ⟨67, 1⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 148, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 1⟩ } },
  { src := ⟨29, 0⟩, line := 148, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨29, 0⟩, line := 151, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 1⟩ } },
  { src := ⟨29, 0⟩, line := 161, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨43, 1⟩ } },
  { src := ⟨29, 0⟩, line := 161, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨43, 2⟩ } },
  { src := ⟨29, 0⟩, line := 206, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨57, 1⟩ } },
  { src := ⟨29, 0⟩, line := 206, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨57, 2⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨87, 0⟩ } },
  { src := ⟨30, 0⟩, line := 17, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 17, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 17, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 18, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 20, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 6⟩ } },
  { src := ⟨30, 0⟩, line := 20, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 7⟩ } },
  { src := ⟨30, 0⟩, line := 22, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 14⟩ } },
  { src := ⟨30, 0⟩, line := 22, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 15⟩ } },
  { src := ⟨30, 0⟩, line := 22, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 16⟩ } },
  { src := ⟨30, 0⟩, line := 25, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 25, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 25, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨30, 0⟩, line := 25, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 25, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨30, 0⟩, line := 25, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 2⟩ } },
  { src := ⟨30, 0⟩, line := 25, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 3⟩ } },
  { src := ⟨30, 0⟩, line := 25, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 4⟩ } },
  { src := ⟨30, 0⟩, line := 25, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 5⟩ } },
  { src := ⟨30, 0⟩, line := 25, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 8⟩ } },
  { src := ⟨30, 0⟩, line := 25, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 9⟩ } },
  { src := ⟨30, 0⟩, line := 27, tgt := { art := ⟨24, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 27, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 4⟩ } },
  { src := ⟨30, 0⟩, line := 29, tgt := { art := ⟨24, 4⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 29, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 3⟩ } },
  { src := ⟨30, 0⟩, line := 31, tgt := { art := ⟨24, 5⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 31, tgt := { art := ⟨24, 2⟩, part := ⟨4, 0⟩ } },
  { src := ⟨30, 0⟩, line := 31, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨30, 0⟩, line := 31, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 9⟩ } },
  { src := ⟨30, 0⟩, line := 33, tgt := { art := ⟨24, 6⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 33, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 5⟩ } },
  { src := ⟨30, 0⟩, line := 37, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨30, 0⟩, line := 39, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 1⟩ } },
  { src := ⟨30, 0⟩, line := 41, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨30, 0⟩, line := 42, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 1⟩ } },
  { src := ⟨30, 0⟩, line := 45, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨30, 0⟩, line := 47, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨30, 0⟩, line := 49, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨30, 0⟩, line := 49, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨30, 0⟩, line := 51, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨30, 0⟩, line := 52, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨30, 0⟩, line := 52, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨30, 0⟩, line := 53, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨30, 0⟩, line := 55, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 56, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨30, 0⟩, line := 57, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 58, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 4⟩ } },
  { src := ⟨30, 0⟩, line := 60, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨30, 0⟩, line := 61, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨30, 0⟩, line := 61, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨30, 0⟩, line := 61, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨30, 0⟩, line := 62, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 1⟩ } },
  { src := ⟨30, 0⟩, line := 64, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 1⟩ } },
  { src := ⟨30, 0⟩, line := 66, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 2⟩ } },
  { src := ⟨30, 0⟩, line := 68, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 5⟩ } },
  { src := ⟨30, 0⟩, line := 68, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 5⟩ } },
  { src := ⟨30, 0⟩, line := 70, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 6⟩ } },
  { src := ⟨30, 0⟩, line := 70, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 7⟩ } },
  { src := ⟨30, 0⟩, line := 70, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 8⟩ } },
  { src := ⟨30, 0⟩, line := 72, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨12, 1⟩ } },
  { src := ⟨30, 0⟩, line := 74, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨30, 0⟩, line := 76, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 6⟩ } },
  { src := ⟨30, 0⟩, line := 78, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨12, 2⟩ } },
  { src := ⟨30, 0⟩, line := 80, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 11⟩ } },
  { src := ⟨30, 0⟩, line := 82, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 12⟩ } },
  { src := ⟨30, 0⟩, line := 84, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 13⟩ } },
  { src := ⟨32, 1⟩, line := 6, tgt := { art := ⟨32, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 1⟩, line := 12, tgt := { art := ⟨32, 1⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨32, 1⟩, line := 13, tgt := { art := ⟨32, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 1⟩, line := 19, tgt := { art := ⟨32, 1⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨32, 1⟩, line := 19, tgt := { art := ⟨32, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 1⟩, line := 19, tgt := { art := ⟨32, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨32, 1⟩, line := 20, tgt := { art := ⟨32, 1⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨32, 1⟩, line := 20, tgt := { art := ⟨32, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 33, tgt := { art := ⟨33, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 53, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 53, tgt := { art := ⟨24, 5⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 53, tgt := { art := ⟨24, 6⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 1⟩, line := 3, tgt := { art := ⟨75, 2⟩ } },
  { src := ⟨36, 0⟩, line := 7, tgt := { art := ⟨35, 0⟩ } },
  { src := ⟨40, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨16, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨48, 0⟩, line := 9, tgt := { art := ⟨48, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨48, 0⟩, line := 9, tgt := { art := ⟨23, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨48, 0⟩, line := 14, tgt := { art := ⟨57, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨48, 0⟩, line := 15, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨48, 0⟩, line := 15, tgt := { art := ⟨24, 2⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨48, 0⟩, line := 17, tgt := { art := ⟨24, 5⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨48, 0⟩, line := 17, tgt := { art := ⟨24, 5⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨48, 0⟩, line := 17, tgt := { art := ⟨24, 5⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨48, 0⟩, line := 17, tgt := { art := ⟨24, 5⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨48, 0⟩, line := 24, tgt := { art := ⟨48, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨49, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨51, 0⟩, line := 11, tgt := { art := ⟨55, 0⟩ } },
  { src := ⟨52, 0⟩, line := 5, tgt := { art := ⟨53, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨52, 0⟩, line := 7, tgt := { art := ⟨54, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨52, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨52, 0⟩, line := 11, tgt := { art := ⟨23, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨52, 0⟩, line := 11, tgt := { art := ⟨23, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨52, 0⟩, line := 11, tgt := { art := ⟨23, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨52, 0⟩, line := 12, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨52, 0⟩, line := 13, tgt := { art := ⟨29, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨52, 0⟩, line := 14, tgt := { art := ⟨117, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨52, 0⟩, line := 17, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨52, 0⟩, line := 22, tgt := { art := ⟨52, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨52, 0⟩, line := 22, tgt := { art := ⟨52, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨52, 0⟩, line := 22, tgt := { art := ⟨52, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨52, 0⟩, line := 22, tgt := { art := ⟨52, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨57, 0⟩, line := 10, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨12, 2⟩ } },
  { src := ⟨57, 0⟩, line := 10, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨64, 0⟩, line := 6, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨64, 0⟩, line := 8, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨64, 0⟩, line := 8, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨64, 0⟩, line := 38, tgt := { art := ⟨64, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨64, 0⟩, line := 40, tgt := { art := ⟨64, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨64, 0⟩, line := 43, tgt := { art := ⟨64, 1⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨64, 0⟩, line := 43, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 2⟩ } },
  { src := ⟨64, 0⟩, line := 48, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 4⟩ } },
  { src := ⟨64, 0⟩, line := 48, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 5⟩ } },
  { src := ⟨64, 0⟩, line := 57, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨25, 2⟩ } },
  { src := ⟨64, 0⟩, line := 137, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 1⟩ } },
  { src := ⟨66, 0⟩, line := 6, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨66, 0⟩, line := 8, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨66, 0⟩, line := 8, tgt := { art := ⟨64, 1⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨66, 0⟩, line := 43, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨25, 2⟩ } },
  { src := ⟨67, 0⟩, line := 7, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨67, 0⟩, line := 7, tgt := { art := ⟨69, 1⟩ } },
  { src := ⟨67, 0⟩, line := 11, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨67, 0⟩, line := 11, tgt := { art := ⟨64, 1⟩ } },
  { src := ⟨67, 0⟩, line := 11, tgt := { art := ⟨66, 0⟩ } },
  { src := ⟨67, 0⟩, line := 11, tgt := { art := ⟨69, 1⟩ } },
  { src := ⟨67, 0⟩, line := 11, tgt := { art := ⟨71, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨67, 0⟩, line := 14, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨67, 0⟩, line := 14, tgt := { art := ⟨69, 1⟩ } },
  { src := ⟨67, 1⟩, line := 6, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨67, 1⟩, line := 6, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨67, 1⟩, line := 6, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 14⟩ } }
]

theorem ok_BK_0_resolve : allResolve BK.act ok_BK_0 = true := by decide +kernel

/-- References from BK to BK that resolve (chunk 1). -/
def ok_BK_1 : List Ref := [
  { src := ⟨67, 1⟩, line := 6, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 15⟩ } },
  { src := ⟨67, 1⟩, line := 6, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 16⟩ } },
  { src := ⟨67, 1⟩, line := 6, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨67, 1⟩, line := 8, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨67, 1⟩, line := 8, tgt := { art := ⟨64, 1⟩ } },
  { src := ⟨67, 1⟩, line := 8, tgt := { art := ⟨66, 0⟩ } },
  { src := ⟨67, 1⟩, line := 8, tgt := { art := ⟨69, 1⟩ } },
  { src := ⟨67, 1⟩, line := 8, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨67, 1⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨67, 1⟩, line := 17, tgt := { art := ⟨73, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨69, 1⟩, line := 4, tgt := { art := ⟨71, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨69, 1⟩, line := 11, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 1⟩ } },
  { src := ⟨70, 0⟩, line := 3, tgt := { art := ⟨89, 0⟩ } },
  { src := ⟨70, 0⟩, line := 3, tgt := { art := ⟨90, 0⟩ } },
  { src := ⟨70, 0⟩, line := 3, tgt := { art := ⟨91, 0⟩ } },
  { src := ⟨71, 0⟩, line := 9, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨71, 0⟩, line := 25, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨71, 0⟩, line := 25, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨71, 0⟩, line := 33, tgt := { art := ⟨69, 1⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨73, 0⟩, line := 6, tgt := { art := ⟨43, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨75, 0⟩, line := 16, tgt := { art := ⟨75, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨75, 0⟩, line := 16, tgt := { art := ⟨75, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨75, 0⟩, line := 16, tgt := { art := ⟨75, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨75, 0⟩, line := 18, tgt := { art := ⟨93, 0⟩ } },
  { src := ⟨75, 0⟩, line := 23, tgt := { art := ⟨75, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨75, 0⟩, line := 23, tgt := { art := ⟨75, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨75, 0⟩, line := 23, tgt := { art := ⟨75, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨75, 0⟩, line := 23, tgt := { art := ⟨75, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨76, 0⟩, line := 29, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨76, 0⟩, line := 39, tgt := { art := ⟨55, 0⟩ } },
  { src := ⟨77, 0⟩, line := 3, tgt := { art := ⟨75, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨77, 0⟩, line := 3, tgt := { art := ⟨75, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨77, 0⟩, line := 14, tgt := { art := ⟨93, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨43, 0⟩ } },
  { src := ⟨78, 0⟩, line := 18, tgt := { art := ⟨78, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨78, 0⟩, line := 31, tgt := { art := ⟨52, 0⟩ } },
  { src := ⟨79, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨79, 0⟩, line := 3, tgt := { art := ⟨23, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨79, 0⟩, line := 7, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨79, 0⟩, line := 7, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨79, 0⟩, line := 7, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨80, 0⟩, line := 3, tgt := { art := ⟨58, 0⟩ } },
  { src := ⟨80, 0⟩, line := 3, tgt := { art := ⟨59, 0⟩ } },
  { src := ⟨80, 0⟩, line := 3, tgt := { art := ⟨60, 0⟩ } },
  { src := ⟨80, 0⟩, line := 3, tgt := { art := ⟨61, 0⟩ } },
  { src := ⟨80, 0⟩, line := 4, tgt := { art := ⟨80, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨80, 0⟩, line := 6, tgt := { art := ⟨59, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨80, 0⟩, line := 6, tgt := { art := ⟨60, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨83, 0⟩, line := 3, tgt := { art := ⟨82, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨83, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨83, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨84, 0⟩, line := 3, tgt := { art := ⟨82, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨84, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨84, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨85, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨85, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨85, 0⟩, line := 4, tgt := { art := ⟨89, 0⟩ } },
  { src := ⟨85, 0⟩, line := 4, tgt := { art := ⟨90, 0⟩ } },
  { src := ⟨85, 0⟩, line := 4, tgt := { art := ⟨91, 0⟩ } },
  { src := ⟨86, 0⟩, line := 3, tgt := { art := ⟨82, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨86, 0⟩, line := 3, tgt := { art := ⟨82, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨87, 0⟩, line := 3, tgt := { art := ⟨67, 1⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨87, 0⟩, line := 14, tgt := { art := ⟨91, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨89, 0⟩, line := 14, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨90, 0⟩, line := 13, tgt := { art := ⟨89, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨90, 0⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨90, 0⟩, line := 18, tgt := { art := ⟨89, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨90, 0⟩, line := 20, tgt := { art := ⟨89, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨90, 0⟩, line := 22, tgt := { art := ⟨89, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨90, 0⟩, line := 43, tgt := { art := ⟨89, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨93, 0⟩, line := 4, tgt := { art := ⟨86, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨98, 0⟩, line := 5, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨98, 0⟩, line := 6, tgt := { art := ⟨66, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨99, 0⟩, line := 7, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨103, 1⟩, line := 3, tgt := { art := ⟨24, 2⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨103, 1⟩, line := 3, tgt := { art := ⟨24, 2⟩, part := ⟨4, 0⟩ } },
  { src := ⟨103, 2⟩, line := 29, tgt := { art := ⟨103, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨103, 3⟩, line := 3, tgt := { art := ⟨103, 3⟩, part := ⟨2, 0⟩ } },
  { src := ⟨103, 6⟩, line := 4, tgt := { art := ⟨103, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨103, 6⟩, line := 4, tgt := { art := ⟨103, 2⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨103, 6⟩, line := 4, tgt := { art := ⟨103, 2⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨103, 6⟩, line := 4, tgt := { art := ⟨103, 2⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨103, 6⟩, line := 4, tgt := { art := ⟨103, 2⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨103, 6⟩, line := 4, tgt := { art := ⟨103, 2⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨103, 6⟩, line := 4, tgt := { art := ⟨103, 2⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨103, 6⟩, line := 6, tgt := { art := ⟨89, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨103, 6⟩, line := 6, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨112, 0⟩, line := 4, tgt := { art := ⟨78, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨116, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨116, 0⟩, line := 51, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 1⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨27, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨29, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨32, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨34, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨35, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨36, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨38, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨40, 0⟩ } },
  { src := ⟨117, 0⟩, line := 5, tgt := { art := ⟨120, 0⟩ } },
  { src := ⟨117, 0⟩, line := 6, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨117, 0⟩, line := 6, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨117, 0⟩, line := 6, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨117, 0⟩, line := 6, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨117, 0⟩, line := 6, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨117, 0⟩, line := 6, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨117, 0⟩, line := 6, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨27, 0⟩ } },
  { src := ⟨117, 0⟩, line := 6, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨117, 0⟩, line := 6, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨29, 0⟩ } },
  { src := ⟨117, 0⟩, line := 6, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨38, 0⟩ } },
  { src := ⟨117, 0⟩, line := 6, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨40, 0⟩ } },
  { src := ⟨117, 0⟩, line := 8, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨38, 0⟩ } },
  { src := ⟨117, 0⟩, line := 10, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨117, 0⟩, line := 11, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨117, 0⟩, line := 11, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨117, 0⟩, line := 12, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨118, 0⟩, line := 4, tgt := { art := ⟨117, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨118, 0⟩, line := 4, tgt := { art := ⟨117, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨118, 0⟩, line := 4, tgt := { art := ⟨117, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨118, 0⟩, line := 4, tgt := { art := ⟨117, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨118, 0⟩, line := 4, tgt := { art := ⟨117, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨118, 0⟩, line := 7, tgt := { art := ⟨117, 0⟩ } },
  { src := ⟨122, 0⟩, line := 9, tgt := { art := ⟨79, 0⟩ } }
]

theorem ok_BK_1_resolve : allResolve BK.act ok_BK_1 = true := by decide +kernel

/-- References from BK to BK that provably fail, each with its fault. -/
def broken_BK : List (Ref × Fault) := [
  ({ src := ⟨52, 0⟩, line := 11, tgt := { art := ⟨23, 0⟩, part := ⟨9, 0⟩ } }, .partRepealed),
  ({ src := ⟨123, 0⟩, line := 5, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 3⟩ } }, .noPoint),
  ({ src := ⟨123, 0⟩, line := 5, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 1⟩ } }, .noPoint)
]

theorem broken_BK_fail : allFail BK.act broken_BK = true := by decide +kernel

/-- References from BK to L23176 that resolve (chunk 0). -/
def ok_L23176_0 : List Ref := [
  { src := ⟨24, 2⟩, line := 13, tgt := { art := ⟨3, 0⟩, part := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 2⟩, line := 14, tgt := { art := ⟨3, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_L23176_0_resolve : allResolve L23176.act ok_L23176_0 = true := by decide +kernel

/-- References from BK to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 51, tgt := { art := ⟨120, 1⟩ } },
  { src := ⟨64, 0⟩, line := 50, tgt := { art := ⟨120, 1⟩ } },
  { src := ⟨71, 0⟩, line := 36, tgt := { art := ⟨128, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from BK to L81073 that resolve (chunk 0). -/
def ok_L81073_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 170, tgt := { art := ⟨60, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L81073_0_resolve : allResolve L81073.act ok_L81073_0 = true := by decide +kernel

/-- References from BK to KUpAP that resolve (chunk 0). -/
def ok_KUpAP_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 172, tgt := { art := ⟨122, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 172, tgt := { art := ⟨132, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 182, tgt := { art := ⟨132, 2⟩ } }
]

theorem ok_KUpAP_0_resolve : allResolve KUpAP.act ok_KUpAP_0 = true := by decide +kernel

/-- References from BK to L151977 that resolve (chunk 0). -/
def ok_L151977_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 195, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨30, 0⟩, line := 45, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L151977_0_resolve : allResolve L151977.act ok_L151977_0 = true := by decide +kernel

/-- References from BK to L466294 that resolve (chunk 0). -/
def ok_L466294_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 222, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 222, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } }
]

theorem ok_L466294_0_resolve : allResolve L466294.act ok_L466294_0 = true := by decide +kernel

/-- References from BK to L469700 that resolve (chunk 0). -/
def ok_L469700_0 : List Ref := [
  { src := ⟨51, 0⟩, line := 5, tgt := { art := ⟨57, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨87, 0⟩, line := 65, tgt := { art := ⟨57, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L469700_0_resolve : allResolve L469700.act ok_L469700_0 = true := by decide +kernel

/-- References from BK to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨87, 0⟩, line := 48, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨87, 0⟩, line := 48, tgt := { art := ⟨28, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨87, 0⟩, line := 48, tgt := { art := ⟨27, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

/-- References from BK to L148833 that resolve (chunk 0). -/
def ok_L148833_0 : List Ref := [
  { src := ⟨87, 0⟩, line := 48, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨87, 0⟩, line := 48, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨87, 0⟩, line := 48, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨87, 0⟩, line := 68, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨87, 0⟩, line := 68, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨87, 0⟩, line := 68, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } }
]

theorem ok_L148833_0_resolve : allResolve L148833.act ok_L148833_0 = true := by decide +kernel

/-- References from BK to L24059 that resolve (chunk 0). -/
def ok_L24059_0 : List Ref := [
  { src := ⟨87, 0⟩, line := 65, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L24059_0_resolve : allResolve L24059.act ok_L24059_0 = true := by decide +kernel

/-- References from BK to L341257 that resolve (chunk 0). -/
def ok_L341257_0 : List Ref := [
  { src := ⟨87, 0⟩, line := 65, tgt := { art := ⟨29, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L341257_0_resolve : allResolve L341257.act ok_L341257_0 = true := by decide +kernel

/-- References from BK to L17749 that resolve (chunk 0). -/
def ok_L17749_0 : List Ref := [
  { src := ⟨87, 0⟩, line := 65, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L17749_0_resolve : allResolve L17749.act ok_L17749_0 = true := by decide +kernel

/-- References from BK to L16459 that resolve (chunk 0). -/
def ok_L16459_0 : List Ref := [
  { src := ⟨87, 0⟩, line := 65, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L16459_0_resolve : allResolve L16459.act ok_L16459_0 = true := by decide +kernel

/-- References from BK to L7722 that resolve (chunk 0). -/
def ok_L7722_0 : List Ref := [
  { src := ⟨87, 0⟩, line := 79, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L7722_0_resolve : allResolve L7722.act ok_L7722_0 = true := by decide +kernel

end UaLaw.Refs.BK
