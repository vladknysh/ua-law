import UaLaw.Acts.L440334
import UaLaw.Acts.KAS
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про ліцензування видів господарської діяльності". -/
namespace UaLaw.Refs.L440334
open UaLaw

/-- References from L440334 to L440334 that resolve (chunk 0). -/
def ok_L440334_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨3, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨3, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨4, 0⟩, line := 25, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 25, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 25, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 36, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 36, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 36, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 36, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 36, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 36, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨4, 0⟩, line := 36, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨4, 0⟩, line := 36, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨4, 0⟩, line := 36, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨4, 0⟩, line := 36, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 64, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 64, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 64, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 74, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 74, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 74, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 79, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 79, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 79, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 84, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 84, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 85, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 69, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 71, tgt := { art := ⟨9, 0⟩, part := ⟨9, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 25, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 15, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨12, 0⟩, line := 8, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 20, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 20, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 20, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨13, 0⟩, line := 20, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨13, 0⟩, line := 20, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 20, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨13, 0⟩, line := 22, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 23, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 46, tgt := { art := ⟨13, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 55, tgt := { art := ⟨13, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨15, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨15, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨15, 0⟩, line := 33, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 33, tgt := { art := ⟨15, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 43, tgt := { art := ⟨15, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨15, 0⟩, line := 49, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨15, 0⟩, line := 50, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 54, tgt := { art := ⟨13, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨16, 0⟩, line := 16, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 16, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 16, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 21, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 21, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 22, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 25, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 28, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 28, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 42, tgt := { art := ⟨16, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 42, tgt := { art := ⟨16, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨16, 0⟩, line := 54, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 54, tgt := { art := ⟨15, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 54, tgt := { art := ⟨15, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 63, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 63, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 63, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 68, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 69, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 69, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 69, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨16, 0⟩, line := 69, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨16, 0⟩, line := 72, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 72, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨16, 0⟩, line := 72, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨16, 0⟩, line := 74, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 74, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 74, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 74, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨16, 0⟩, line := 74, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨16, 0⟩, line := 74, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨16, 0⟩, line := 75, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 75, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 75, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 85, tgt := { art := ⟨16, 0⟩, part := ⟨16, 0⟩ } },
  { src := ⟨16, 0⟩, line := 85, tgt := { art := ⟨16, 0⟩, part := ⟨17, 0⟩ } },
  { src := ⟨16, 0⟩, line := 85, tgt := { art := ⟨16, 0⟩, part := ⟨21, 0⟩ } },
  { src := ⟨16, 0⟩, line := 87, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 87, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 87, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 87, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 87, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨16, 0⟩, line := 87, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨16, 0⟩, line := 87, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨16, 0⟩, line := 89, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 89, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 89, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 89, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨16, 0⟩, line := 89, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨16, 0⟩, line := 95, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 95, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 95, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 95, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨16, 0⟩, line := 95, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨16, 0⟩, line := 95, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨19, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨19, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨19, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨19, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨19, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨19, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨19, 0⟩, line := 32, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 32, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨19, 0⟩, line := 32, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 33, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 33, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨19, 0⟩, line := 33, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_L440334_0_resolve : allResolve L440334.act ok_L440334_0 = true := by decide +kernel

/-- References from L440334 to KAS that resolve (chunk 0). -/
def ok_KAS_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 18, tgt := { art := ⟨255, 0⟩ } }
]

theorem ok_KAS_0_resolve : allResolve KAS.act ok_KAS_0 = true := by decide +kernel

/-- References from L440334 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 13, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 23, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 26, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 45, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L440334
