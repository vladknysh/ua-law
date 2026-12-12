import UaLaw.Acts.L433079
import UaLaw.Acts.L433082
import UaLaw.Acts.TsPK
import UaLaw.Acts.KPK
import UaLaw.Acts.L129651
import UaLaw.Acts.KK
import UaLaw.Acts.L20722

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про прокуратуру". -/
namespace UaLaw.Refs.L433079
open UaLaw

/-- References from L433079 to L433079 that resolve (chunk 0). -/
def ok_L433079_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 17, tgt := { art := ⟨8, 1⟩ } },
  { src := ⟨8, 1⟩, line := 9, tgt := { art := ⟨45, 0⟩ } },
  { src := ⟨8, 1⟩, line := 46, tgt := { art := ⟨29, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨8, 1⟩, line := 61, tgt := { art := ⟨51, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 1⟩, line := 61, tgt := { art := ⟨61, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 1⟩, line := 63, tgt := { art := ⟨8, 1⟩, part := ⟨10, 0⟩ } },
  { src := ⟨15, 0⟩, line := 54, tgt := { art := ⟨33, 3⟩ } },
  { src := ⟨23, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨23, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨26, 0⟩, line := 16, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 18, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨29, 1⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨29, 1⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨29, 1⟩, line := 7, tgt := { art := ⟨29, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨29, 1⟩, line := 8, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 1⟩, line := 8, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 1⟩, line := 8, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 1⟩, line := 8, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨29, 1⟩, line := 46, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 1⟩, line := 46, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 1⟩, line := 46, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 1⟩, line := 48, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 1⟩, line := 48, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 1⟩, line := 48, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 1⟩, line := 51, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 1⟩, line := 51, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 1⟩, line := 51, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 1⟩, line := 52, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 1⟩, line := 52, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 1⟩, line := 52, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 1⟩, line := 55, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 1⟩, line := 55, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 1⟩, line := 55, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 1⟩, line := 56, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 1⟩, line := 56, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 1⟩, line := 56, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 1⟩, line := 57, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 1⟩, line := 57, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 1⟩, line := 57, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 1⟩, line := 58, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 1⟩, line := 58, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 1⟩, line := 58, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨32, 0⟩, line := 5, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨33, 0⟩, line := 8, tgt := { art := ⟨32, 1⟩ } },
  { src := ⟨33, 2⟩, line := 14, tgt := { art := ⟨33, 2⟩, part := ⟨4, 0⟩ } },
  { src := ⟨38, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨38, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨39, 0⟩, line := 28, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨39, 0⟩, line := 28, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨39, 0⟩, line := 28, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨39, 0⟩, line := 28, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨39, 0⟩, line := 28, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨39, 0⟩, line := 28, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨39, 0⟩, line := 30, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨39, 0⟩, line := 30, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨39, 0⟩, line := 34, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 34, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 34, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 34, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 34, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 34, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 41, tgt := { art := ⟨39, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 43, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨40, 0⟩, line := 11, tgt := { art := ⟨27, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 9, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 9, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 9, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 9, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨41, 0⟩, line := 9, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 9, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 17, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 19, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨46, 0⟩, line := 9, tgt := { art := ⟨43, 0⟩ } },
  { src := ⟨46, 0⟩, line := 10, tgt := { art := ⟨51, 0⟩ } },
  { src := ⟨46, 0⟩, line := 14, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨46, 0⟩, line := 21, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨49, 0⟩, line := 7, tgt := { art := ⟨49, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨49, 0⟩, line := 10, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨49, 0⟩, line := 11, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨49, 0⟩, line := 17, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨51, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨51, 0⟩, line := 19, tgt := { art := ⟨33, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨51, 0⟩, line := 38, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨51, 0⟩, line := 38, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨51, 0⟩, line := 38, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨51, 0⟩, line := 38, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨51, 0⟩, line := 38, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨51, 0⟩, line := 38, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨51, 0⟩, line := 39, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 1⟩ } },
  { src := ⟨60, 0⟩, line := 6, tgt := { art := ⟨60, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨64, 0⟩, line := 11, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨70, 0⟩, line := 8, tgt := { art := ⟨67, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨70, 0⟩, line := 8, tgt := { art := ⟨67, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨75, 0⟩, line := 12, tgt := { art := ⟨74, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨75, 0⟩, line := 12, tgt := { art := ⟨74, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨76, 0⟩, line := 10, tgt := { art := ⟨74, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨76, 0⟩, line := 18, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨76, 0⟩, line := 19, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨76, 0⟩, line := 19, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨76, 0⟩, line := 19, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨76, 0⟩, line := 19, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨76, 0⟩, line := 19, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨76, 0⟩, line := 19, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨76, 0⟩, line := 20, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨76, 0⟩, line := 21, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨76, 0⟩, line := 22, tgt := { art := ⟨76, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨78, 0⟩, line := 10, tgt := { art := ⟨45, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨86, 0⟩, line := 19, tgt := { art := ⟨86, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨86, 0⟩, line := 19, tgt := { art := ⟨86, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨86, 0⟩, line := 38, tgt := { art := ⟨86, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L433079_0_resolve : allResolve L433079.act ok_L433079_0 = true := by decide +kernel

/-- References from L433079 to L433079 that provably fail, each with its fault. -/
def broken_L433079 : List (Ref × Fault) := [
  ({ src := ⟨39, 0⟩, line := 32, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } }, .partRepealed),
  ({ src := ⟨39, 0⟩, line := 32, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } }, .partRepealed),
  ({ src := ⟨39, 0⟩, line := 32, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } }, .partRepealed),
  ({ src := ⟨39, 0⟩, line := 32, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } }, .partRepealed)
]

theorem broken_L433079_fail : allFail L433079.act broken_L433079 = true := by decide +kernel

/-- References from L433079 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨32, 0⟩, line := 5, tgt := { art := ⟨57, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

/-- References from L433079 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨51, 0⟩, line := 8, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

/-- References from L433079 to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨64, 0⟩, line := 10, tgt := { art := ⟨154, 0⟩ } },
  { src := ⟨64, 0⟩, line := 10, tgt := { art := ⟨155, 0⟩ } },
  { src := ⟨64, 0⟩, line := 10, tgt := { art := ⟨155, 1⟩ } },
  { src := ⟨64, 0⟩, line := 10, tgt := { art := ⟨156, 0⟩ } },
  { src := ⟨64, 0⟩, line := 10, tgt := { art := ⟨157, 0⟩ } },
  { src := ⟨64, 0⟩, line := 10, tgt := { art := ⟨158, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

/-- References from L433079 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨86, 0⟩, line := 19, tgt := { art := ⟨28, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨86, 0⟩, line := 19, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨86, 0⟩, line := 63, tgt := { art := ⟨36, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

/-- References from L433079 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨111, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨111, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨111, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨111, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨111, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨111, 1⟩, part := ⟨8, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨109, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨110, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨110, 2⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨111, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨111, 2⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨113, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨114, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨114, 1⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨258, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨258, 3⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨258, 5⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨260, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨437, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨438, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨441, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨442, 0⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨442, 1⟩ } },
  { src := ⟨86, 0⟩, line := 43, tgt := { art := ⟨447, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L433079 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨86, 0⟩, line := 50, tgt := { art := ⟨10, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨86, 0⟩, line := 52, tgt := { art := ⟨10, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

end UaLaw.Refs.L433079
