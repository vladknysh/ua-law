import UaLaw.Acts.L467859
import UaLaw.Acts.L503502
import UaLaw.Acts.L442301
import UaLaw.Acts.MK
import UaLaw.Acts.L5988
import UaLaw.Acts.L481085

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державний контроль за дотриманням законодавства про харчові продукти, корми, побічні продукти тваринного походження, здоров'я тварин та благополуччя тварин". -/
namespace UaLaw.Refs.L467859
open UaLaw

/-- References from L467859 to L467859 that resolve (chunk 0). -/
def ok_L467859_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 11, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨1, 0⟩, line := 12, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 13, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 33, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 34, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨1, 0⟩, line := 34, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨1, 0⟩, line := 38, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 45, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 66, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨8, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 11, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 23, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨9, 0⟩, line := 14, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 23, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 23, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 8, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 36, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 14, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨24, 0⟩, line := 21, tgt := { art := ⟨24, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 8, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨28, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨28, 0⟩, line := 6, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨29, 0⟩, line := 17, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 7, tgt := { art := ⟨34, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨38, 0⟩, line := 8, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 8, tgt := { art := ⟨38, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨38, 0⟩, line := 8, tgt := { art := ⟨38, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨38, 0⟩, line := 8, tgt := { art := ⟨38, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨38, 0⟩, line := 8, tgt := { art := ⟨38, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 16, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨40, 7⟩, line := 7, tgt := { art := ⟨40, 7⟩, part := ⟨2, 0⟩ } },
  { src := ⟨40, 7⟩, line := 8, tgt := { art := ⟨40, 7⟩, part := ⟨2, 0⟩ } },
  { src := ⟨40, 8⟩, line := 25, tgt := { art := ⟨40, 8⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨40, 8⟩, line := 26, tgt := { art := ⟨40, 8⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨40, 8⟩, line := 30, tgt := { art := ⟨40, 8⟩, part := ⟨2, 0⟩ } },
  { src := ⟨40, 8⟩, line := 31, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 12, tgt := { art := ⟨41, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨41, 0⟩, line := 20, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 20, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 20, tgt := { art := ⟨41, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 20, tgt := { art := ⟨41, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨41, 0⟩, line := 20, tgt := { art := ⟨41, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 20, tgt := { art := ⟨41, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨41, 0⟩, line := 20, tgt := { art := ⟨41, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨41, 0⟩, line := 29, tgt := { art := ⟨41, 0⟩, part := ⟨8, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 30, tgt := { art := ⟨41, 0⟩, part := ⟨8, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 31, tgt := { art := ⟨41, 0⟩, part := ⟨8, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 33, tgt := { art := ⟨41, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨41, 0⟩, line := 33, tgt := { art := ⟨56, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨41, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨41, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨41, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨41, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨41, 0⟩, line := 41, tgt := { art := ⟨41, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨42, 0⟩, line := 42, tgt := { art := ⟨41, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨42, 0⟩, line := 54, tgt := { art := ⟨42, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨42, 0⟩, line := 54, tgt := { art := ⟨42, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨42, 0⟩, line := 54, tgt := { art := ⟨42, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨42, 0⟩, line := 54, tgt := { art := ⟨42, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨42, 0⟩, line := 54, tgt := { art := ⟨42, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨43, 0⟩, line := 15, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨43, 0⟩, line := 15, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨43, 0⟩, line := 15, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨43, 0⟩, line := 24, tgt := { art := ⟨54, 0⟩ } },
  { src := ⟨43, 1⟩, line := 16, tgt := { art := ⟨43, 1⟩, part := ⟨5, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨43, 1⟩, line := 20, tgt := { art := ⟨43, 1⟩, part := ⟨5, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨43, 1⟩, line := 20, tgt := { art := ⟨43, 1⟩, part := ⟨5, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨43, 1⟩, line := 22, tgt := { art := ⟨43, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨43, 1⟩, line := 22, tgt := { art := ⟨43, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨43, 1⟩, line := 22, tgt := { art := ⟨43, 1⟩, part := ⟨9, 0⟩ } },
  { src := ⟨43, 1⟩, line := 23, tgt := { art := ⟨43, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨43, 1⟩, line := 23, tgt := { art := ⟨43, 1⟩, part := ⟨8, 0⟩ } },
  { src := ⟨43, 1⟩, line := 30, tgt := { art := ⟨43, 1⟩, part := ⟨10, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨43, 1⟩, line := 30, tgt := { art := ⟨43, 1⟩, part := ⟨10, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨43, 1⟩, line := 30, tgt := { art := ⟨43, 1⟩, part := ⟨10, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨44, 0⟩, line := 3, tgt := { art := ⟨44, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨44, 0⟩, line := 3, tgt := { art := ⟨44, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨44, 0⟩, line := 4, tgt := { art := ⟨44, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨44, 0⟩, line := 4, tgt := { art := ⟨44, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨46, 0⟩, line := 33, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨46, 0⟩, line := 34, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨47, 0⟩, line := 7, tgt := { art := ⟨51, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨48, 0⟩, line := 22, tgt := { art := ⟨48, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨48, 0⟩, line := 33, tgt := { art := ⟨48, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨49, 0⟩, line := 4, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨49, 0⟩, line := 5, tgt := { art := ⟨49, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨49, 0⟩, line := 6, tgt := { art := ⟨49, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨49, 0⟩, line := 11, tgt := { art := ⟨49, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨50, 0⟩, line := 11, tgt := { art := ⟨50, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨52, 0⟩, line := 3, tgt := { art := ⟨42, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨52, 0⟩, line := 3, tgt := { art := ⟨55, 0⟩ } },
  { src := ⟨52, 0⟩, line := 5, tgt := { art := ⟨52, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨54, 0⟩, line := 7, tgt := { art := ⟨54, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨54, 0⟩, line := 9, tgt := { art := ⟨54, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨54, 0⟩, line := 11, tgt := { art := ⟨54, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨54, 0⟩, line := 12, tgt := { art := ⟨41, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨54, 1⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨54, 1⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨54, 1⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨54, 1⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨54, 1⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨54, 1⟩, line := 3, tgt := { art := ⟨54, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨54, 1⟩, line := 6, tgt := { art := ⟨54, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨54, 1⟩, line := 30, tgt := { art := ⟨54, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨54, 1⟩, line := 30, tgt := { art := ⟨54, 1⟩, part := ⟨5, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨54, 1⟩, line := 30, tgt := { art := ⟨54, 1⟩, part := ⟨5, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨54, 1⟩, line := 30, tgt := { art := ⟨54, 1⟩, part := ⟨5, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨54, 1⟩, line := 30, tgt := { art := ⟨54, 1⟩, part := ⟨5, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨54, 1⟩, line := 31, tgt := { art := ⟨54, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨54, 1⟩, line := 37, tgt := { art := ⟨42, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨54, 2⟩, line := 7, tgt := { art := ⟨54, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨54, 2⟩, line := 8, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨54, 2⟩, line := 8, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨54, 2⟩, line := 8, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨54, 2⟩, line := 8, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨54, 2⟩, line := 8, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨54, 2⟩, line := 8, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨54, 2⟩, line := 8, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨54, 2⟩, line := 13, tgt := { art := ⟨54, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨54, 2⟩, line := 14, tgt := { art := ⟨54, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨54, 2⟩, line := 15, tgt := { art := ⟨54, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨54, 2⟩, line := 16, tgt := { art := ⟨54, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨56, 0⟩, line := 6, tgt := { art := ⟨56, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨57, 0⟩, line := 3, tgt := { art := ⟨57, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨57, 0⟩, line := 4, tgt := { art := ⟨56, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨57, 0⟩, line := 11, tgt := { art := ⟨45, 0⟩ } },
  { src := ⟨57, 0⟩, line := 12, tgt := { art := ⟨57, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨57, 0⟩, line := 23, tgt := { art := ⟨57, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨57, 0⟩, line := 33, tgt := { art := ⟨54, 0⟩ } },
  { src := ⟨58, 0⟩, line := 3, tgt := { art := ⟨57, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨59, 0⟩, line := 3, tgt := { art := ⟨59, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨59, 0⟩, line := 3, tgt := { art := ⟨59, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨60, 0⟩, line := 9, tgt := { art := ⟨59, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨60, 0⟩, line := 11, tgt := { art := ⟨60, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨61, 0⟩, line := 8, tgt := { art := ⟨59, 0⟩ } },
  { src := ⟨61, 0⟩, line := 9, tgt := { art := ⟨61, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨61, 0⟩, line := 9, tgt := { art := ⟨61, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨61, 0⟩, line := 9, tgt := { art := ⟨61, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨61, 0⟩, line := 9, tgt := { art := ⟨61, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨61, 0⟩, line := 13, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 3, tgt := { art := ⟨59, 0⟩ } },
  { src := ⟨62, 0⟩, line := 4, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 4, tgt := { art := ⟨60, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 5, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨65, 0⟩, line := 104, tgt := { art := ⟨41, 0⟩, part := ⟨8, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨65, 0⟩, line := 137, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨65, 0⟩, line := 137, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨65, 0⟩, line := 137, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨65, 0⟩, line := 137, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨65, 0⟩, line := 137, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 1⟩ } },
  { src := ⟨65, 0⟩, line := 137, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 2⟩ } },
  { src := ⟨65, 0⟩, line := 137, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 1⟩ } },
  { src := ⟨65, 0⟩, line := 137, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 2⟩ } },
  { src := ⟨65, 0⟩, line := 137, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨65, 0⟩, line := 137, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨65, 0⟩, line := 137, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨66, 0⟩, line := 55, tgt := { art := ⟨66, 0⟩, part := ⟨20, 0⟩ } },
  { src := ⟨66, 0⟩, line := 58, tgt := { art := ⟨66, 0⟩, part := ⟨23, 0⟩ } },
  { src := ⟨67, 0⟩, line := 5, tgt := { art := ⟨67, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L467859_0_resolve : allResolve L467859.act ok_L467859_0 = true := by decide +kernel

/-- References from L467859 to L503502 that resolve (chunk 0). -/
def ok_L503502_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 19, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 19, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨1, 0⟩, line := 20, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 20, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨1, 0⟩, line := 49, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨1, 0⟩, line := 65, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨40, 8⟩, line := 4, tgt := { art := ⟨36, 0⟩ } }
]

theorem ok_L503502_0_resolve : allResolve L503502.act ok_L503502_0 = true := by decide +kernel

/-- References from L467859 to L442301 that resolve (chunk 0). -/
def ok_L442301_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 22, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L442301_0_resolve : allResolve L442301.act ok_L442301_0 = true := by decide +kernel

/-- References from L467859 to MK that resolve (chunk 0). -/
def ok_MK_0 : List Ref := [
  { src := ⟨42, 0⟩, line := 46, tgt := { art := ⟨319, 0⟩ } },
  { src := ⟨57, 0⟩, line := 20, tgt := { art := ⟨319, 0⟩ } },
  { src := ⟨57, 0⟩, line := 25, tgt := { art := ⟨319, 0⟩ } }
]

theorem ok_MK_0_resolve : allResolve MK.act ok_MK_0 = true := by decide +kernel

/-- References from L467859 to L5988 that resolve (chunk 0). -/
def ok_L5988_0 : List Ref := [
  { src := ⟨65, 0⟩, line := 31, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 1⟩ } },
  { src := ⟨65, 0⟩, line := 35, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 1⟩ } },
  { src := ⟨65, 0⟩, line := 134, tgt := { art := ⟨20, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨65, 0⟩, line := 134, tgt := { art := ⟨20, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L5988_0_resolve : allResolve L5988.act ok_L5988_0 = true := by decide +kernel

/-- References from L467859 to L481085 that resolve (chunk 0). -/
def ok_L481085_0 : List Ref := [
  { src := ⟨65, 0⟩, line := 122, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L481085_0_resolve : allResolve L481085.act ok_L481085_0 = true := by decide +kernel

end UaLaw.Refs.L467859
