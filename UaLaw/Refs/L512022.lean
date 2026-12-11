import UaLaw.Acts.L512022
import UaLaw.Acts.L23101
import UaLaw.Acts.L34449
import UaLaw.Acts.L518308
import UaLaw.Acts.L39062
import UaLaw.Acts.TsK
import UaLaw.Acts.L513542

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про страхування". -/
namespace UaLaw.Refs.L512022
open UaLaw

/-- References from L512022 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 16, tgt := { art := ⟨87, 0⟩ } },
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨3, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 12, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 16, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 6, tgt := { art := ⟨40, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 11, tgt := { art := ⟨11, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 11, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨11, 0⟩, line := 11, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨11, 0⟩, line := 25, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨11, 0⟩, line := 28, tgt := { art := ⟨11, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 34, tgt := { art := ⟨11, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 30, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨13, 0⟩, line := 34, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 25, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨121, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨18, 0⟩, line := 13, tgt := { art := ⟨18, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨18, 0⟩, line := 15, tgt := { art := ⟨18, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨19, 0⟩, line := 17, tgt := { art := ⟨18, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨19, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 41, tgt := { art := ⟨19, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨23, 0⟩, line := 12, tgt := { art := ⟨23, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨25, 0⟩, line := 10, tgt := { art := ⟨25, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨27, 0⟩, line := 21, tgt := { art := ⟨27, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨29, 0⟩, line := 14, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨36, 0⟩, line := 15, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨36, 0⟩, line := 15, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨38, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨38, 0⟩, line := 13, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨38, 0⟩, line := 25, tgt := { art := ⟨38, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨38, 0⟩, line := 26, tgt := { art := ⟨38, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨38, 0⟩, line := 28, tgt := { art := ⟨38, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨40, 0⟩, line := 5, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨40, 0⟩, line := 9, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨40, 0⟩, line := 9, tgt := { art := ⟨40, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨40, 0⟩, line := 13, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 6, tgt := { art := ⟨40, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨42, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩ } },
  { src := ⟨42, 0⟩, line := 3, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨42, 0⟩, line := 4, tgt := { art := ⟨39, 0⟩ } },
  { src := ⟨42, 0⟩, line := 4, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨42, 0⟩, line := 9, tgt := { art := ⟨39, 0⟩ } },
  { src := ⟨42, 0⟩, line := 9, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨43, 0⟩, line := 10, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨46, 0⟩, line := 24, tgt := { art := ⟨18, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨49, 0⟩, line := 3, tgt := { art := ⟨48, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨49, 0⟩, line := 3, tgt := { art := ⟨48, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨49, 0⟩, line := 11, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨50, 0⟩, line := 14, tgt := { art := ⟨50, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨50, 0⟩, line := 14, tgt := { art := ⟨50, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨51, 0⟩, line := 11, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨51, 0⟩, line := 13, tgt := { art := ⟨62, 0⟩ } },
  { src := ⟨52, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨54, 0⟩, line := 19, tgt := { art := ⟨55, 0⟩ } },
  { src := ⟨56, 0⟩, line := 6, tgt := { art := ⟨56, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨58, 0⟩, line := 8, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨62, 0⟩, line := 17, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 22, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨62, 0⟩, line := 32, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 37, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 38, tgt := { art := ⟨62, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 45, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨62, 0⟩, line := 55, tgt := { art := ⟨62, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨62, 0⟩, line := 63, tgt := { art := ⟨62, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨62, 0⟩, line := 68, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨62, 0⟩, line := 70, tgt := { art := ⟨62, 0⟩, part := ⟨11, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨62, 0⟩, line := 81, tgt := { art := ⟨62, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨62, 0⟩, line := 84, tgt := { art := ⟨11, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨66, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨66, 0⟩, line := 6, tgt := { art := ⟨123, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨66, 0⟩, line := 13, tgt := { art := ⟨124, 0⟩ } },
  { src := ⟨71, 0⟩, line := 10, tgt := { art := ⟨77, 0⟩ } },
  { src := ⟨71, 0⟩, line := 11, tgt := { art := ⟨71, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨72, 0⟩, line := 4, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨72, 0⟩, line := 6, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨72, 0⟩, line := 7, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨72, 0⟩, line := 8, tgt := { art := ⟨71, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨72, 0⟩, line := 9, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨72, 0⟩, line := 10, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨72, 0⟩, line := 11, tgt := { art := ⟨71, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨72, 0⟩, line := 12, tgt := { art := ⟨71, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 14, tgt := { art := ⟨74, 0⟩ } },
  { src := ⟨74, 0⟩, line := 3, tgt := { art := ⟨69, 0⟩ } },
  { src := ⟨74, 0⟩, line := 5, tgt := { art := ⟨74, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨74, 0⟩, line := 5, tgt := { art := ⟨74, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨74, 0⟩, line := 9, tgt := { art := ⟨69, 0⟩ } },
  { src := ⟨74, 0⟩, line := 10, tgt := { art := ⟨69, 0⟩ } },
  { src := ⟨74, 0⟩, line := 11, tgt := { art := ⟨74, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨75, 0⟩, line := 5, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨75, 0⟩, line := 7, tgt := { art := ⟨83, 0⟩ } },
  { src := ⟨75, 0⟩, line := 7, tgt := { art := ⟨84, 0⟩ } },
  { src := ⟨75, 0⟩, line := 8, tgt := { art := ⟨84, 0⟩ } },
  { src := ⟨75, 0⟩, line := 9, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨76, 0⟩, line := 6, tgt := { art := ⟨76, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨76, 0⟩, line := 6, tgt := { art := ⟨76, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨76, 0⟩, line := 6, tgt := { art := ⟨76, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨76, 0⟩, line := 7, tgt := { art := ⟨76, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨76, 0⟩, line := 7, tgt := { art := ⟨76, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨76, 0⟩, line := 7, tgt := { art := ⟨76, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨76, 0⟩, line := 12, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨76, 0⟩, line := 13, tgt := { art := ⟨83, 0⟩ } },
  { src := ⟨76, 0⟩, line := 13, tgt := { art := ⟨84, 0⟩ } },
  { src := ⟨76, 0⟩, line := 15, tgt := { art := ⟨76, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨76, 0⟩, line := 15, tgt := { art := ⟨76, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨76, 0⟩, line := 15, tgt := { art := ⟨76, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨77, 0⟩, line := 6, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨77, 0⟩, line := 7, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨77, 0⟩, line := 17, tgt := { art := ⟨69, 0⟩ } },
  { src := ⟨77, 0⟩, line := 26, tgt := { art := ⟨77, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨77, 0⟩, line := 35, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨77, 0⟩, line := 35, tgt := { art := ⟨83, 0⟩ } },
  { src := ⟨77, 0⟩, line := 35, tgt := { art := ⟨84, 0⟩ } },
  { src := ⟨78, 0⟩, line := 20, tgt := { art := ⟨88, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨78, 0⟩, line := 21, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨78, 0⟩, line := 23, tgt := { art := ⟨83, 0⟩ } },
  { src := ⟨78, 0⟩, line := 23, tgt := { art := ⟨84, 0⟩ } },
  { src := ⟨78, 0⟩, line := 24, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨78, 0⟩, line := 24, tgt := { art := ⟨83, 0⟩ } },
  { src := ⟨78, 0⟩, line := 24, tgt := { art := ⟨84, 0⟩ } },
  { src := ⟨78, 0⟩, line := 25, tgt := { art := ⟨78, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨78, 0⟩, line := 25, tgt := { art := ⟨78, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨79, 0⟩, line := 5, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨80, 0⟩, line := 4, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨81, 0⟩, line := 4, tgt := { art := ⟨77, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨81, 0⟩, line := 6, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨81, 0⟩, line := 9, tgt := { art := ⟨80, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨80, 0⟩ } },
  { src := ⟨81, 0⟩, line := 11, tgt := { art := ⟨80, 0⟩ } },
  { src := ⟨81, 0⟩, line := 16, tgt := { art := ⟨80, 0⟩ } },
  { src := ⟨81, 0⟩, line := 20, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨81, 0⟩, line := 33, tgt := { art := ⟨81, 0⟩, part := ⟨9, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨82, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨82, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨82, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨82, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨82, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨82, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨82, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨82, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨82, 0⟩, line := 4, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨82, 0⟩, line := 6, tgt := { art := ⟨77, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨82, 0⟩, line := 7, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨82, 0⟩, line := 7, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨82, 0⟩, line := 7, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨82, 0⟩, line := 7, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨82, 0⟩, line := 7, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨82, 0⟩, line := 10, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨82, 0⟩, line := 17, tgt := { art := ⟨74, 0⟩ } },
  { src := ⟨82, 0⟩, line := 24, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨82, 0⟩, line := 25, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨82, 0⟩, line := 25, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨82, 0⟩, line := 25, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨82, 0⟩, line := 25, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨82, 0⟩, line := 25, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨82, 0⟩, line := 25, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨82, 0⟩, line := 25, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨82, 0⟩, line := 25, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨82, 0⟩, line := 25, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨82, 0⟩, line := 25, tgt := { art := ⟨82, 0⟩, part := ⟨4, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨83, 0⟩, line := 4, tgt := { art := ⟨83, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨84, 0⟩, line := 3, tgt := { art := ⟨83, 0⟩ } },
  { src := ⟨84, 0⟩, line := 9, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨86, 0⟩, line := 38, tgt := { art := ⟨86, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨86, 0⟩, line := 38, tgt := { art := ⟨86, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨89, 0⟩, line := 19, tgt := { art := ⟨89, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨89, 0⟩, line := 39, tgt := { art := ⟨89, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨95, 0⟩, line := 16, tgt := { art := ⟨105, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨96, 0⟩, line := 5, tgt := { art := ⟨96, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨96, 0⟩, line := 6, tgt := { art := ⟨96, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨98, 0⟩, line := 9, tgt := { art := ⟨98, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨102, 0⟩, line := 8, tgt := { art := ⟨103, 0⟩ } },
  { src := ⟨102, 0⟩, line := 8, tgt := { art := ⟨113, 0⟩ } },
  { src := ⟨105, 0⟩, line := 7, tgt := { art := ⟨100, 0⟩ } },
  { src := ⟨105, 0⟩, line := 12, tgt := { art := ⟨56, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨107, 0⟩, line := 7, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨109, 0⟩, line := 16, tgt := { art := ⟨109, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨109, 0⟩, line := 16, tgt := { art := ⟨109, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨110, 0⟩, line := 8, tgt := { art := ⟨110, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨110, 0⟩, line := 12, tgt := { art := ⟨109, 0⟩ } },
  { src := ⟨113, 0⟩, line := 6, tgt := { art := ⟨113, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨113, 0⟩, line := 6, tgt := { art := ⟨113, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨113, 0⟩, line := 6, tgt := { art := ⟨113, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨114, 0⟩, line := 52, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨116, 0⟩, line := 24, tgt := { art := ⟨116, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨118, 0⟩, line := 7, tgt := { art := ⟨117, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨121, 0⟩, line := 14, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨122, 0⟩, line := 3, tgt := { art := ⟨119, 0⟩ } },
  { src := ⟨122, 0⟩, line := 3, tgt := { art := ⟨120, 0⟩ } },
  { src := ⟨122, 0⟩, line := 3, tgt := { art := ⟨121, 0⟩ } },
  { src := ⟨122, 0⟩, line := 11, tgt := { art := ⟨121, 0⟩ } },
  { src := ⟨123, 0⟩, line := 3, tgt := { art := ⟨124, 0⟩ } },
  { src := ⟨123, 0⟩, line := 17, tgt := { art := ⟨62, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨123, 0⟩, line := 37, tgt := { art := ⟨123, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨123, 0⟩, line := 37, tgt := { art := ⟨123, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

/-- References from L512022 to L23101 that resolve (chunk 0). -/
def ok_L23101_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 14, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 28, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L23101_0_resolve : allResolve L23101.act ok_L23101_0 = true := by decide +kernel

/-- References from L512022 to L34449 that resolve (chunk 0). -/
def ok_L34449_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨56, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 23, tgt := { art := ⟨56, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 44, tgt := { art := ⟨56, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨81, 0⟩, line := 17, tgt := { art := ⟨56, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨121, 0⟩, line := 74, tgt := { art := ⟨56, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L34449_0_resolve : allResolve L34449.act ok_L34449_0 = true := by decide +kernel

/-- References from L512022 to L518308 that provably fail, each with its fault. -/
def broken_L518308 : List (Ref × Fault) := [
  ({ src := ⟨46, 0⟩, line := 44, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } }, .noPart)
]

theorem broken_L518308_fail : allFail L518308.act broken_L518308 = true := by decide +kernel

/-- References from L512022 to L39062 that resolve (chunk 0). -/
def ok_L39062_0 : List Ref := [
  { src := ⟨50, 0⟩, line := 14, tgt := { art := ⟨14, 0⟩ } }
]

theorem ok_L39062_0_resolve : allResolve L39062.act ok_L39062_0 = true := by decide +kernel

/-- References from L512022 to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨66, 0⟩, line := 7, tgt := { art := ⟨110, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨66, 0⟩, line := 10, tgt := { art := ⟨110, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

/-- References from L512022 to L513542 that resolve (chunk 0). -/
def ok_L513542_0 : List Ref := [
  { src := ⟨116, 0⟩, line := 21, tgt := { art := ⟨12, 0⟩ } }
]

theorem ok_L513542_0_resolve : allResolve L513542.act ok_L513542_0 = true := by decide +kernel

/-- References from L512022 to L513542 that provably fail, each with its fault. -/
def broken_L513542 : List (Ref × Fault) := [
  ({ src := ⟨114, 0⟩, line := 15, tgt := { art := ⟨21, 0⟩, part := ⟨7, 0⟩ } }, .noPart)
]

theorem broken_L513542_fail : allFail L513542.act broken_L513542 = true := by decide +kernel

end UaLaw.Refs.L512022
