import UaLaw.Acts.L458170
import UaLaw.Acts.TsPK
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.L38886
import UaLaw.Acts.L129651

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про судоустрій і статус суддів". -/
namespace UaLaw.Refs.L458170
open UaLaw

/-- References from L458170 to L458170 that resolve (chunk 0). -/
def ok_L458170_0 : List Ref := [
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨31, 0⟩, part := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨31, 0⟩, part := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 23, tgt := { art := ⟨31, 0⟩, part := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨37, 0⟩, line := 12, tgt := { art := ⟨37, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨37, 0⟩, line := 12, tgt := { art := ⟨37, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨41, 0⟩, line := 6, tgt := { art := ⟨41, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨49, 0⟩, line := 8, tgt := { art := ⟨49, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨55, 0⟩, line := 4, tgt := { art := ⟨147, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨61, 0⟩, line := 46, tgt := { art := ⟨61, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨62, 0⟩, line := 5, tgt := { art := ⟨61, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨62, 0⟩, line := 7, tgt := { art := ⟨61, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨62, 0⟩, line := 8, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 10, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 18, tgt := { art := ⟨62, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨62, 0⟩, line := 18, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 19, tgt := { art := ⟨83, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨62, 0⟩, line := 20, tgt := { art := ⟨93, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨62, 0⟩, line := 36, tgt := { art := ⟨62, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨62, 0⟩, line := 37, tgt := { art := ⟨62, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨62, 0⟩, line := 40, tgt := { art := ⟨62, 0⟩, part := ⟨10, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 40, tgt := { art := ⟨62, 0⟩, part := ⟨10, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨62, 1⟩, line := 4, tgt := { art := ⟨61, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨63, 0⟩, line := 4, tgt := { art := ⟨56, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨63, 0⟩, line := 4, tgt := { art := ⟨56, 0⟩, part := ⟨7, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨63, 0⟩, line := 4, tgt := { art := ⟨56, 0⟩, part := ⟨7, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨63, 0⟩, line := 4, tgt := { art := ⟨56, 0⟩, part := ⟨7, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨63, 0⟩, line := 4, tgt := { art := ⟨56, 0⟩, part := ⟨7, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨64, 0⟩, line := 3, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨64, 0⟩, line := 4, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨66, 0⟩, line := 3, tgt := { art := ⟨65, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨66, 0⟩, line := 9, tgt := { art := ⟨66, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨72, 0⟩, line := 17, tgt := { art := ⟨69, 0⟩ } },
  { src := ⟨73, 0⟩, line := 4, tgt := { art := ⟨72, 0⟩ } },
  { src := ⟨75, 0⟩, line := 8, tgt := { art := ⟨86, 0⟩ } },
  { src := ⟨77, 0⟩, line := 3, tgt := { art := ⟨76, 0⟩ } },
  { src := ⟨77, 0⟩, line := 4, tgt := { art := ⟨74, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨74, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨79, 2⟩, line := 4, tgt := { art := ⟨82, 0⟩ } },
  { src := ⟨79, 2⟩, line := 5, tgt := { art := ⟨79, 3⟩ } },
  { src := ⟨79, 3⟩, line := 3, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨79, 3⟩, line := 7, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨79, 3⟩, line := 8, tgt := { art := ⟨33, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨79, 3⟩, line := 8, tgt := { art := ⟨33, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨79, 3⟩, line := 8, tgt := { art := ⟨28, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨79, 3⟩, line := 8, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨79, 3⟩, line := 12, tgt := { art := ⟨75, 0⟩ } },
  { src := ⟨82, 0⟩, line := 5, tgt := { art := ⟨74, 0⟩ } },
  { src := ⟨82, 0⟩, line := 6, tgt := { art := ⟨82, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨82, 0⟩, line := 6, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨82, 0⟩, line := 9, tgt := { art := ⟨82, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨82, 0⟩, line := 17, tgt := { art := ⟨82, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨82, 0⟩, line := 18, tgt := { art := ⟨77, 0⟩ } },
  { src := ⟨82, 0⟩, line := 18, tgt := { art := ⟨78, 0⟩ } },
  { src := ⟨82, 0⟩, line := 20, tgt := { art := ⟨82, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨82, 0⟩, line := 20, tgt := { art := ⟨77, 0⟩ } },
  { src := ⟨82, 0⟩, line := 20, tgt := { art := ⟨78, 0⟩ } },
  { src := ⟨85, 0⟩, line := 9, tgt := { art := ⟨74, 0⟩ } },
  { src := ⟨85, 0⟩, line := 11, tgt := { art := ⟨109, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨85, 0⟩, line := 51, tgt := { art := ⟨72, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨85, 0⟩, line := 51, tgt := { art := ⟨79, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨85, 0⟩, line := 57, tgt := { art := ⟨85, 0⟩, part := ⟨4, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨85, 0⟩, line := 57, tgt := { art := ⟨85, 0⟩, part := ⟨4, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨85, 0⟩, line := 57, tgt := { art := ⟨85, 0⟩, part := ⟨4, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨85, 0⟩, line := 57, tgt := { art := ⟨85, 0⟩, part := ⟨4, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨85, 0⟩, line := 57, tgt := { art := ⟨85, 0⟩, part := ⟨4, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨85, 0⟩, line := 57, tgt := { art := ⟨85, 0⟩, part := ⟨4, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨85, 0⟩, line := 65, tgt := { art := ⟨85, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨86, 0⟩, line := 7, tgt := { art := ⟨86, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨86, 0⟩, line := 8, tgt := { art := ⟨86, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨95, 0⟩, line := 32, tgt := { art := ⟨95, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨95, 0⟩, line := 32, tgt := { art := ⟨95, 0⟩, part := ⟨12, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨95, 0⟩, line := 32, tgt := { art := ⟨95, 0⟩, part := ⟨12, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨95, 0⟩, line := 32, tgt := { art := ⟨95, 0⟩, part := ⟨12, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨95, 0⟩, line := 33, tgt := { art := ⟨95, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨95, 0⟩, line := 44, tgt := { art := ⟨95, 0⟩, part := ⟨18, 0⟩ } },
  { src := ⟨95, 0⟩, line := 44, tgt := { art := ⟨95, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨96, 0⟩, line := 12, tgt := { art := ⟨96, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨96, 0⟩, line := 12, tgt := { art := ⟨96, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨96, 0⟩, line := 15, tgt := { art := ⟨96, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨96, 0⟩, line := 15, tgt := { art := ⟨96, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨96, 0⟩, line := 15, tgt := { art := ⟨96, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨96, 0⟩, line := 15, tgt := { art := ⟨96, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨97, 0⟩, line := 13, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨105, 0⟩, line := 4, tgt := { art := ⟨89, 0⟩ } },
  { src := ⟨106, 0⟩, line := 29, tgt := { art := ⟨89, 0⟩ } },
  { src := ⟨107, 0⟩, line := 9, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨109, 0⟩, line := 11, tgt := { art := ⟨109, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨109, 0⟩, line := 11, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨109, 0⟩, line := 11, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨109, 0⟩, line := 11, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨109, 0⟩, line := 11, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨109, 0⟩, line := 12, tgt := { art := ⟨109, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨109, 0⟩, line := 12, tgt := { art := ⟨109, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨109, 0⟩, line := 12, tgt := { art := ⟨109, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨109, 0⟩, line := 12, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨109, 0⟩, line := 12, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨109, 0⟩, line := 12, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨109, 0⟩, line := 12, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨109, 0⟩, line := 12, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨109, 0⟩, line := 12, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨109, 0⟩, line := 13, tgt := { art := ⟨109, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨109, 0⟩, line := 13, tgt := { art := ⟨109, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨109, 0⟩, line := 15, tgt := { art := ⟨109, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨109, 0⟩, line := 15, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨109, 0⟩, line := 15, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨109, 0⟩, line := 15, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨109, 0⟩, line := 15, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨109, 0⟩, line := 28, tgt := { art := ⟨109, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨109, 0⟩, line := 28, tgt := { art := ⟨109, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨109, 0⟩, line := 31, tgt := { art := ⟨109, 0⟩, part := ⟨8, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨116, 0⟩, line := 3, tgt := { art := ⟨137, 0⟩ } },
  { src := ⟨120, 0⟩, line := 4, tgt := { art := ⟨120, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨128, 0⟩, line := 28, tgt := { art := ⟨128, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨128, 0⟩, line := 28, tgt := { art := ⟨128, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨128, 0⟩, line := 28, tgt := { art := ⟨128, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨128, 0⟩, line := 28, tgt := { art := ⟨128, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨128, 0⟩, line := 28, tgt := { art := ⟨128, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨128, 0⟩, line := 28, tgt := { art := ⟨128, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨128, 0⟩, line := 28, tgt := { art := ⟨128, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨128, 0⟩, line := 28, tgt := { art := ⟨128, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨128, 0⟩, line := 28, tgt := { art := ⟨128, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨128, 0⟩, line := 28, tgt := { art := ⟨128, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨128, 0⟩, line := 28, tgt := { art := ⟨128, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨130, 0⟩, line := 5, tgt := { art := ⟨130, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨130, 0⟩, line := 7, tgt := { art := ⟨130, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨130, 0⟩, line := 7, tgt := { art := ⟨130, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨130, 0⟩, line := 9, tgt := { art := ⟨130, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨132, 0⟩, line := 8, tgt := { art := ⟨129, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨132, 0⟩, line := 8, tgt := { art := ⟨129, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨132, 0⟩, line := 8, tgt := { art := ⟨129, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨135, 0⟩, line := 17, tgt := { art := ⟨135, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨142, 0⟩, line := 6, tgt := { art := ⟨142, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨142, 0⟩, line := 6, tgt := { art := ⟨142, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨145, 0⟩, line := 9, tgt := { art := ⟨145, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨150, 0⟩, line := 11, tgt := { art := ⟨150, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨155, 0⟩, line := 21, tgt := { art := ⟨147, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_L458170_0_resolve : allResolve L458170.act ok_L458170_0 = true := by decide +kernel

/-- References from L458170 to L458170 that provably fail, each with its fault. -/
def broken_L458170 : List (Ref × Fault) := [
  ({ src := ⟨132, 0⟩, line := 8, tgt := { art := ⟨129, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } }, .pointRepealed)
]

theorem broken_L458170_fail : allFail L458170.act broken_L458170 = true := by decide +kernel

/-- References from L458170 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨97, 0⟩, line := 11, tgt := { art := ⟨290, 0⟩ } },
  { src := ⟨122, 1⟩, line := 3, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

/-- References from L458170 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨112, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨115, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨118, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨119, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L458170 to L38886 that resolve (chunk 0). -/
def ok_L38886_0 : List Ref := [
  { src := ⟨135, 0⟩, line := 14, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L38886_0_resolve : allResolve L38886.act ok_L38886_0 = true := by decide +kernel

/-- References from L458170 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨142, 0⟩, line := 3, tgt := { art := ⟨26, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

end UaLaw.Refs.L458170
