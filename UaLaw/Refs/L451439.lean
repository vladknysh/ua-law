import UaLaw.Acts.L451439
import UaLaw.Acts.L432363
import UaLaw.Acts.TsPK
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну службу". -/
namespace UaLaw.Refs.L451439
open UaLaw

/-- References from L451439 to L451439 that resolve (chunk 0). -/
def ok_L451439_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 11, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 18, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 12, tgt := { art := ⟨91, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨9, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 13, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 8, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨51, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 20, tgt := { art := ⟨34, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 34, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 21, tgt := { art := ⟨16, 1⟩ } },
  { src := ⟨22, 0⟩, line := 8, tgt := { art := ⟨83, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨23, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 11, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨25, 0⟩, line := 21, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨25, 0⟩, line := 27, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 28, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 16, tgt := { art := ⟨14, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨27, 0⟩, line := 16, tgt := { art := ⟨27, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 8, tgt := { art := ⟨48, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨28, 1⟩, line := 6, tgt := { art := ⟨23, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨28, 1⟩, line := 8, tgt := { art := ⟨28, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨29, 0⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 8, tgt := { art := ⟨34, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 10, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨28, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 6, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨31, 0⟩, line := 33, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨32, 0⟩, line := 4, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 6, tgt := { art := ⟨32, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 7, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨35, 0⟩, line := 16, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨35, 1⟩, line := 4, tgt := { art := ⟨35, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨40, 0⟩, line := 3, tgt := { art := ⟨22, 1⟩ } },
  { src := ⟨40, 0⟩, line := 3, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨40, 0⟩, line := 3, tgt := { art := ⟨44, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨40, 0⟩, line := 7, tgt := { art := ⟨44, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨41, 0⟩, line := 22, tgt := { art := ⟨34, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨43, 0⟩, line := 12, tgt := { art := ⟨83, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨44, 0⟩, line := 8, tgt := { art := ⟨91, 0⟩ } },
  { src := ⟨44, 0⟩, line := 15, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨46, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨46, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨46, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨46, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨46, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨46, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨46, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 1⟩ } },
  { src := ⟨46, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨46, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨46, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨9, 1⟩ } },
  { src := ⟨46, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨46, 0⟩, line := 17, tgt := { art := ⟨92, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨49, 0⟩, line := 3, tgt := { art := ⟨44, 0⟩ } },
  { src := ⟨58, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨60, 0⟩, line := 3, tgt := { art := ⟨58, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨66, 0⟩, line := 8, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨66, 0⟩, line := 11, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨66, 0⟩, line := 11, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨66, 0⟩, line := 11, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨66, 0⟩, line := 11, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨66, 0⟩, line := 12, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨66, 0⟩, line := 12, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨66, 0⟩, line := 12, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨66, 0⟩, line := 12, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨66, 0⟩, line := 12, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 1⟩ } },
  { src := ⟨66, 0⟩, line := 12, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨66, 0⟩, line := 12, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨66, 0⟩, line := 12, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨66, 0⟩, line := 12, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨66, 0⟩, line := 12, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨67, 0⟩, line := 12, tgt := { art := ⟨67, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨72, 0⟩, line := 3, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨72, 0⟩, line := 3, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨72, 0⟩, line := 3, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨72, 0⟩, line := 3, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨72, 0⟩, line := 3, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 1⟩ } },
  { src := ⟨72, 0⟩, line := 3, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨72, 0⟩, line := 3, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨83, 0⟩, line := 4, tgt := { art := ⟨84, 0⟩ } },
  { src := ⟨83, 0⟩, line := 5, tgt := { art := ⟨85, 0⟩ } },
  { src := ⟨83, 0⟩, line := 6, tgt := { art := ⟨86, 0⟩ } },
  { src := ⟨83, 0⟩, line := 7, tgt := { art := ⟨87, 0⟩ } },
  { src := ⟨83, 0⟩, line := 9, tgt := { art := ⟨88, 0⟩ } },
  { src := ⟨83, 0⟩, line := 10, tgt := { art := ⟨43, 0⟩ } },
  { src := ⟨83, 0⟩, line := 22, tgt := { art := ⟨83, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨83, 0⟩, line := 22, tgt := { art := ⟨83, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨83, 0⟩, line := 22, tgt := { art := ⟨83, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 1⟩ } },
  { src := ⟨83, 0⟩, line := 22, tgt := { art := ⟨83, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨83, 0⟩, line := 22, tgt := { art := ⟨83, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 1⟩ } },
  { src := ⟨83, 0⟩, line := 24, tgt := { art := ⟨83, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 1⟩ } },
  { src := ⟨84, 0⟩, line := 13, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨84, 0⟩, line := 17, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨84, 0⟩, line := 17, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨84, 0⟩, line := 17, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨84, 0⟩, line := 17, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨84, 0⟩, line := 17, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨84, 0⟩, line := 17, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨86, 0⟩, line := 4, tgt := { art := ⟨86, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨87, 0⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨87, 0⟩, line := 14, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨87, 0⟩, line := 15, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨87, 0⟩, line := 17, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨87, 0⟩, line := 19, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨87, 0⟩, line := 19, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨87, 0⟩, line := 21, tgt := { art := ⟨87, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨91, 0⟩, line := 5, tgt := { art := ⟨91, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨91, 0⟩, line := 29, tgt := { art := ⟨91, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨91, 0⟩, line := 29, tgt := { art := ⟨91, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨91, 0⟩, line := 29, tgt := { art := ⟨91, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨91, 0⟩, line := 29, tgt := { art := ⟨91, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨91, 0⟩, line := 29, tgt := { art := ⟨91, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨91, 0⟩, line := 29, tgt := { art := ⟨91, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨91, 0⟩, line := 37, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨91, 0⟩, line := 37, tgt := { art := ⟨31, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨91, 0⟩, line := 37, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨91, 0⟩, line := 37, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨91, 0⟩, line := 37, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L451439_0_resolve : allResolve L451439.act ok_L451439_0 = true := by decide +kernel

/-- References from L451439 to L451439 that provably fail, each with its fault. -/
def broken_L451439 : List (Ref × Fault) := [
  ({ src := ⟨20, 0⟩, line := 21, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } }, .noPart),
  ({ src := ⟨84, 0⟩, line := 17, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } }, .pointRepealed)
]

theorem broken_L451439_fail : allFail L451439.act broken_L451439 = true := by decide +kernel

/-- References from L451439 to L432363 that resolve (chunk 0). -/
def ok_L432363_0 : List Ref := [
  { src := ⟨25, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L432363_0_resolve : allResolve L432363.act ok_L432363_0 = true := by decide +kernel

/-- References from L451439 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨84, 0⟩, line := 11, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

/-- References from L451439 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨91, 0⟩, line := 10, tgt := { art := ⟨85, 0⟩, part := ⟨1, 0⟩, point := some ⟨35, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L451439 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨92, 0⟩, line := 11, tgt := { art := ⟨184, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

end UaLaw.Refs.L451439
