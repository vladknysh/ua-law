import UaLaw.Acts.KPB
import UaLaw.Acts.L512022
import UaLaw.Acts.HPK
import UaLaw.Acts.L198377
import UaLaw.Acts.TsK
import UaLaw.Acts.L537428
import UaLaw.Acts.L536224
import UaLaw.Acts.L528672
import UaLaw.Acts.L473317
import UaLaw.Acts.L509522

set_option maxRecDepth 100000

/-! Cross-references found in Кодекс України з процедур банкрутства. -/
namespace UaLaw.Refs.KPB
open UaLaw

/-- References from KPB to KPB that resolve (chunk 0). -/
def ok_KPB_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 14, tgt := { art := ⟨42, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 17, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨9, 1⟩, line := 5, tgt := { art := ⟨67, 1⟩ } },
  { src := ⟨9, 1⟩, line := 5, tgt := { art := ⟨67, 2⟩ } },
  { src := ⟨12, 0⟩, line := 52, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨12, 1⟩, line := 3, tgt := { art := ⟨116, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 18, tgt := { art := ⟨20, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 8, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨27, 0⟩, line := 3, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨28, 0⟩, line := 22, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨29, 0⟩, line := 11, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 12, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 2⟩, line := 8, tgt := { art := ⟨33, 23⟩ } },
  { src := ⟨33, 2⟩, line := 10, tgt := { art := ⟨33, 2⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨33, 2⟩, line := 11, tgt := { art := ⟨33, 2⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨33, 2⟩, line := 12, tgt := { art := ⟨33, 2⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨33, 2⟩, line := 32, tgt := { art := ⟨33, 2⟩, part := ⟨8, 0⟩ } },
  { src := ⟨33, 2⟩, line := 37, tgt := { art := ⟨33, 2⟩, part := ⟨4, 0⟩ } },
  { src := ⟨33, 3⟩, line := 20, tgt := { art := ⟨33, 3⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨33, 3⟩, line := 20, tgt := { art := ⟨33, 3⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨33, 3⟩, line := 20, tgt := { art := ⟨33, 3⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨33, 3⟩, line := 20, tgt := { art := ⟨33, 3⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨33, 3⟩, line := 20, tgt := { art := ⟨33, 3⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨33, 3⟩, line := 20, tgt := { art := ⟨33, 3⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨33, 3⟩, line := 20, tgt := { art := ⟨33, 3⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨33, 3⟩, line := 20, tgt := { art := ⟨33, 3⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨33, 3⟩, line := 20, tgt := { art := ⟨33, 3⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨33, 3⟩, line := 22, tgt := { art := ⟨33, 23⟩ } },
  { src := ⟨33, 4⟩, line := 7, tgt := { art := ⟨34, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨33, 4⟩, line := 23, tgt := { art := ⟨33, 15⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨33, 4⟩, line := 23, tgt := { art := ⟨33, 15⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨33, 4⟩, line := 23, tgt := { art := ⟨33, 15⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨33, 4⟩, line := 23, tgt := { art := ⟨33, 15⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨33, 4⟩, line := 23, tgt := { art := ⟨33, 15⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨33, 6⟩, line := 5, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨33, 7⟩, line := 13, tgt := { art := ⟨34, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨33, 7⟩, line := 15, tgt := { art := ⟨34, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨33, 8⟩, line := 9, tgt := { art := ⟨33, 8⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 9⟩, line := 16, tgt := { art := ⟨42, 0⟩ } },
  { src := ⟨33, 9⟩, line := 17, tgt := { art := ⟨42, 0⟩ } },
  { src := ⟨33, 10⟩, line := 6, tgt := { art := ⟨33, 10⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨33, 10⟩, line := 10, tgt := { art := ⟨33, 9⟩, part := ⟨5, 0⟩ } },
  { src := ⟨33, 12⟩, line := 15, tgt := { art := ⟨33, 13⟩ } },
  { src := ⟨33, 12⟩, line := 17, tgt := { art := ⟨33, 13⟩ } },
  { src := ⟨33, 13⟩, line := 7, tgt := { art := ⟨33, 13⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 13⟩, line := 10, tgt := { art := ⟨33, 13⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 13⟩, line := 11, tgt := { art := ⟨33, 11⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨33, 14⟩, line := 9, tgt := { art := ⟨33, 5⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 14⟩, line := 10, tgt := { art := ⟨33, 23⟩ } },
  { src := ⟨33, 14⟩, line := 13, tgt := { art := ⟨33, 14⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨33, 15⟩, line := 21, tgt := { art := ⟨33, 3⟩ } },
  { src := ⟨33, 15⟩, line := 22, tgt := { art := ⟨33, 23⟩ } },
  { src := ⟨33, 15⟩, line := 22, tgt := { art := ⟨33, 3⟩, part := ⟨2, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨33, 23⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨68, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨69, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨70, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨72, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨74, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨75, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨76, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨77, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨78, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨79, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨80, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨81, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨82, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨83, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨84, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨85, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨86, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨87, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨88, 0⟩ } },
  { src := ⟨33, 16⟩, line := 15, tgt := { art := ⟨89, 0⟩ } },
  { src := ⟨33, 20⟩, line := 20, tgt := { art := ⟨33, 23⟩ } },
  { src := ⟨33, 21⟩, line := 10, tgt := { art := ⟨33, 15⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 21⟩, line := 14, tgt := { art := ⟨33, 15⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 21⟩, line := 14, tgt := { art := ⟨33, 18⟩ } },
  { src := ⟨33, 21⟩, line := 14, tgt := { art := ⟨33, 15⟩, part := ⟨7, 0⟩ } },
  { src := ⟨33, 21⟩, line := 15, tgt := { art := ⟨33, 21⟩, part := ⟨4, 0⟩ } },
  { src := ⟨33, 21⟩, line := 16, tgt := { art := ⟨33, 21⟩, part := ⟨4, 0⟩ } },
  { src := ⟨33, 21⟩, line := 17, tgt := { art := ⟨33, 15⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 22⟩, line := 4, tgt := { art := ⟨33, 20⟩ } },
  { src := ⟨33, 22⟩, line := 5, tgt := { art := ⟨33, 18⟩, part := ⟨4, 0⟩ } },
  { src := ⟨33, 22⟩, line := 10, tgt := { art := ⟨33, 22⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨33, 22⟩, line := 10, tgt := { art := ⟨33, 22⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨33, 22⟩, line := 20, tgt := { art := ⟨33, 21⟩, part := ⟨6, 0⟩ } },
  { src := ⟨33, 22⟩, line := 20, tgt := { art := ⟨33, 22⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 23⟩, line := 3, tgt := { art := ⟨33, 20⟩, part := ⟨8, 0⟩ } },
  { src := ⟨33, 23⟩, line := 3, tgt := { art := ⟨33, 21⟩ } },
  { src := ⟨33, 23⟩, line := 3, tgt := { art := ⟨33, 22⟩ } },
  { src := ⟨33, 23⟩, line := 5, tgt := { art := ⟨33, 22⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 23⟩, line := 5, tgt := { art := ⟨33, 22⟩, part := ⟨5, 0⟩ } },
  { src := ⟨33, 23⟩, line := 12, tgt := { art := ⟨33, 18⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 23⟩, line := 12, tgt := { art := ⟨33, 18⟩, part := ⟨2, 0⟩ } },
  { src := ⟨33, 24⟩, line := 5, tgt := { art := ⟨33, 23⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨33, 24⟩, line := 9, tgt := { art := ⟨33, 23⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨33, 27⟩, line := 5, tgt := { art := ⟨33, 5⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 27⟩, line := 13, tgt := { art := ⟨33, 23⟩ } },
  { src := ⟨33, 27⟩, line := 13, tgt := { art := ⟨33, 21⟩, part := ⟨4, 0⟩ } },
  { src := ⟨33, 29⟩, line := 4, tgt := { art := ⟨33, 15⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 29⟩, line := 5, tgt := { art := ⟨33, 20⟩ } },
  { src := ⟨33, 29⟩, line := 9, tgt := { art := ⟨33, 23⟩ } },
  { src := ⟨33, 30⟩, line := 5, tgt := { art := ⟨138, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨33, 30⟩, line := 6, tgt := { art := ⟨33, 30⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 30⟩, line := 10, tgt := { art := ⟨33, 22⟩, part := ⟨2, 0⟩ } },
  { src := ⟨33, 30⟩, line := 11, tgt := { art := ⟨33, 23⟩ } },
  { src := ⟨33, 30⟩, line := 12, tgt := { art := ⟨33, 30⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 30⟩, line := 13, tgt := { art := ⟨134, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 18, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨34, 0⟩, line := 55, tgt := { art := ⟨67, 1⟩ } },
  { src := ⟨35, 0⟩, line := 14, tgt := { art := ⟨45, 0⟩ } },
  { src := ⟨37, 0⟩, line := 6, tgt := { art := ⟨33, 11⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 11, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 17, tgt := { art := ⟨34, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 39, tgt := { art := ⟨44, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 20, tgt := { art := ⟨94, 0⟩ } },
  { src := ⟨41, 0⟩, line := 22, tgt := { art := ⟨94, 0⟩ } },
  { src := ⟨41, 0⟩, line := 26, tgt := { art := ⟨41, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨41, 0⟩, line := 26, tgt := { art := ⟨94, 0⟩ } },
  { src := ⟨41, 0⟩, line := 28, tgt := { art := ⟨41, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨42, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨42, 0⟩, line := 15, tgt := { art := ⟨42, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨42, 0⟩, line := 15, tgt := { art := ⟨42, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨42, 0⟩, line := 19, tgt := { art := ⟨42, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨42, 0⟩, line := 19, tgt := { art := ⟨42, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨44, 0⟩, line := 42, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨45, 0⟩, line := 4, tgt := { art := ⟨93, 1⟩ } },
  { src := ⟨45, 0⟩, line := 7, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨45, 0⟩, line := 30, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨45, 0⟩, line := 32, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨45, 0⟩, line := 34, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 4, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 13, tgt := { art := ⟨44, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨48, 0⟩, line := 19, tgt := { art := ⟨48, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨48, 0⟩, line := 39, tgt := { art := ⟨48, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨48, 0⟩, line := 62, tgt := { art := ⟨52, 0⟩ } },
  { src := ⟨48, 0⟩, line := 62, tgt := { art := ⟨52, 0⟩ } },
  { src := ⟨56, 0⟩, line := 3, tgt := { art := ⟨54, 0⟩ } },
  { src := ⟨56, 0⟩, line := 3, tgt := { art := ⟨55, 0⟩ } },
  { src := ⟨57, 0⟩, line := 22, tgt := { art := ⟨57, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨58, 0⟩, line := 6, tgt := { art := ⟨52, 0⟩ } },
  { src := ⟨58, 0⟩, line := 7, tgt := { art := ⟨52, 0⟩ } },
  { src := ⟨58, 0⟩, line := 7, tgt := { art := ⟨52, 0⟩ } },
  { src := ⟨58, 0⟩, line := 9, tgt := { art := ⟨52, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨59, 0⟩, line := 20, tgt := { art := ⟨45, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨59, 0⟩, line := 21, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨60, 0⟩, line := 8, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨61, 0⟩, line := 28, tgt := { art := ⟨67, 1⟩ } },
  { src := ⟨61, 0⟩, line := 28, tgt := { art := ⟨67, 2⟩ } },
  { src := ⟨61, 0⟩, line := 28, tgt := { art := ⟨67, 3⟩ } },
  { src := ⟨62, 0⟩, line := 17, tgt := { art := ⟨59, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨65, 0⟩, line := 8, tgt := { art := ⟨61, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨67, 1⟩, line := 4, tgt := { art := ⟨34, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨67, 2⟩, line := 4, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨67, 3⟩, line := 3, tgt := { art := ⟨67, 1⟩ } },
  { src := ⟨67, 3⟩, line := 3, tgt := { art := ⟨67, 2⟩ } },
  { src := ⟨67, 3⟩, line := 4, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨67, 3⟩, line := 5, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨67, 3⟩, line := 6, tgt := { art := ⟨34, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨68, 0⟩, line := 11, tgt := { art := ⟨96, 0⟩ } },
  { src := ⟨74, 0⟩, line := 3, tgt := { art := ⟨68, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨74, 0⟩, line := 5, tgt := { art := ⟨74, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨77, 0⟩, line := 9, tgt := { art := ⟨86, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨77, 0⟩, line := 18, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨78, 0⟩, line := 5, tgt := { art := ⟨86, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨79, 0⟩, line := 7, tgt := { art := ⟨79, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨79, 0⟩, line := 7, tgt := { art := ⟨79, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨84, 0⟩, line := 3, tgt := { art := ⟨84, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨84, 0⟩, line := 3, tgt := { art := ⟨84, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨85, 0⟩, line := 5, tgt := { art := ⟨85, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨90, 0⟩, line := 27, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨90, 0⟩, line := 27, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨90, 0⟩, line := 27, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨90, 0⟩, line := 27, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 1⟩ } },
  { src := ⟨90, 0⟩, line := 27, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨90, 0⟩, line := 27, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨90, 0⟩, line := 27, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨90, 0⟩, line := 28, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨90, 0⟩, line := 28, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨90, 0⟩, line := 28, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨90, 0⟩, line := 28, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨90, 0⟩, line := 28, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨90, 0⟩, line := 28, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨90, 0⟩, line := 29, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨90, 0⟩, line := 32, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨90, 0⟩, line := 32, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨90, 0⟩, line := 32, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨90, 0⟩, line := 32, tgt := { art := ⟨90, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨92, 0⟩, line := 24, tgt := { art := ⟨92, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨92, 0⟩, line := 28, tgt := { art := ⟨92, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨92, 0⟩, line := 29, tgt := { art := ⟨92, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨92, 0⟩, line := 30, tgt := { art := ⟨92, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨92, 0⟩, line := 31, tgt := { art := ⟨92, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨92, 0⟩, line := 32, tgt := { art := ⟨92, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨92, 0⟩, line := 33, tgt := { art := ⟨92, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨93, 4⟩, line := 3, tgt := { art := ⟨93, 4⟩, part := ⟨4, 0⟩ } },
  { src := ⟨93, 4⟩, line := 3, tgt := { art := ⟨93, 5⟩ } },
  { src := ⟨93, 4⟩, line := 3, tgt := { art := ⟨93, 6⟩ } },
  { src := ⟨93, 4⟩, line := 4, tgt := { art := ⟨93, 5⟩ } },
  { src := ⟨93, 4⟩, line := 4, tgt := { art := ⟨93, 6⟩ } },
  { src := ⟨93, 4⟩, line := 7, tgt := { art := ⟨93, 4⟩, part := ⟨3, 0⟩ } },
  { src := ⟨93, 4⟩, line := 14, tgt := { art := ⟨42, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨93, 4⟩, line := 14, tgt := { art := ⟨42, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨93, 5⟩, line := 3, tgt := { art := ⟨93, 4⟩ } },
  { src := ⟨93, 5⟩, line := 5, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨93, 6⟩, line := 4, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨94, 0⟩, line := 11, tgt := { art := ⟨94, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨94, 0⟩, line := 14, tgt := { art := ⟨94, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨94, 0⟩, line := 15, tgt := { art := ⟨94, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨94, 0⟩, line := 16, tgt := { art := ⟨94, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨94, 0⟩, line := 16, tgt := { art := ⟨94, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨96, 0⟩, line := 28, tgt := { art := ⟨75, 0⟩ } },
  { src := ⟨96, 0⟩, line := 29, tgt := { art := ⟨75, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨96, 0⟩, line := 30, tgt := { art := ⟨79, 0⟩ } },
  { src := ⟨100, 0⟩, line := 21, tgt := { art := ⟨100, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨109, 0⟩, line := 12, tgt := { art := ⟨109, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨116, 0⟩, line := 24, tgt := { art := ⟨115, 0⟩ } },
  { src := ⟨124, 0⟩, line := 20, tgt := { art := ⟨133, 0⟩ } },
  { src := ⟨126, 0⟩, line := 16, tgt := { art := ⟨124, 0⟩ } },
  { src := ⟨131, 0⟩, line := 4, tgt := { art := ⟨131, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨131, 0⟩, line := 4, tgt := { art := ⟨131, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨131, 0⟩, line := 4, tgt := { art := ⟨132, 0⟩ } },
  { src := ⟨133, 0⟩, line := 7, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨137, 0⟩, line := 7, tgt := { art := ⟨134, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨137, 0⟩, line := 14, tgt := { art := ⟨79, 0⟩ } },
  { src := ⟨137, 0⟩, line := 14, tgt := { art := ⟨80, 0⟩ } },
  { src := ⟨138, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨138, 0⟩, line := 22, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨139, 0⟩, line := 11, tgt := { art := ⟨28, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨139, 0⟩, line := 13, tgt := { art := ⟨40, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨140, 0⟩, line := 6, tgt := { art := ⟨138, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨140, 0⟩, line := 25, tgt := { art := ⟨138, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨140, 0⟩, line := 25, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨140, 0⟩, line := 31, tgt := { art := ⟨140, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨140, 0⟩, line := 32, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨140, 0⟩, line := 32, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨140, 0⟩, line := 32, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨140, 0⟩, line := 32, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨141, 0⟩, line := 12, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨141, 0⟩, line := 12, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨141, 0⟩, line := 12, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨141, 0⟩, line := 12, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨141, 0⟩, line := 12, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨141, 0⟩, line := 12, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨141, 0⟩, line := 12, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨141, 0⟩, line := 12, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨141, 0⟩, line := 12, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨141, 0⟩, line := 12, tgt := { art := ⟨140, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨141, 0⟩, line := 18, tgt := { art := ⟨138, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨141, 0⟩, line := 26, tgt := { art := ⟨143, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨142, 0⟩, line := 6, tgt := { art := ⟨142, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨142, 0⟩, line := 6, tgt := { art := ⟨45, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨142, 0⟩, line := 12, tgt := { art := ⟨138, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨143, 0⟩, line := 14, tgt := { art := ⟨138, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨143, 0⟩, line := 23, tgt := { art := ⟨59, 0⟩ } },
  { src := ⟨143, 0⟩, line := 24, tgt := { art := ⟨131, 0⟩ } },
  { src := ⟨144, 0⟩, line := 10, tgt := { art := ⟨70, 0⟩ } },
  { src := ⟨146, 0⟩, line := 8, tgt := { art := ⟨146, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨147, 0⟩, line := 8, tgt := { art := ⟨134, 0⟩ } },
  { src := ⟨148, 0⟩, line := 3, tgt := { art := ⟨90, 0⟩ } },
  { src := ⟨148, 0⟩, line := 6, tgt := { art := ⟨148, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨148, 0⟩, line := 7, tgt := { art := ⟨148, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨148, 0⟩, line := 7, tgt := { art := ⟨138, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨148, 0⟩, line := 8, tgt := { art := ⟨34, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨148, 0⟩, line := 8, tgt := { art := ⟨116, 0⟩, part := ⟨3, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨148, 0⟩, line := 25, tgt := { art := ⟨148, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_KPB_0_resolve : allResolve KPB.act ok_KPB_0 = true := by decide +kernel

/-- References from KPB to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨24, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

/-- References from KPB to HPK that resolve (chunk 0). -/
def ok_HPK_0 : List Ref := [
  { src := ⟨37, 0⟩, line := 12, tgt := { art := ⟨174, 0⟩ } },
  { src := ⟨90, 0⟩, line := 22, tgt := { art := ⟨192, 0⟩ } }
]

theorem ok_HPK_0_resolve : allResolve HPK.act ok_HPK_0 = true := by decide +kernel

/-- References from KPB to L198377 that resolve (chunk 0). -/
def ok_L198377_0 : List Ref := [
  { src := ⟨50, 0⟩, line := 42, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨93, 1⟩, line := 5, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨94, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨94, 0⟩, line := 4, tgt := { art := ⟨40, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨94, 0⟩, line := 5, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L198377_0_resolve : allResolve L198377.act ok_L198377_0 = true := by decide +kernel

/-- References from KPB to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨51, 0⟩, line := 36, tgt := { art := ⟨604, 0⟩ } },
  { src := ⟨92, 0⟩, line := 9, tgt := { art := ⟨110, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨92, 0⟩, line := 11, tgt := { art := ⟨105, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨110, 0⟩ } },
  { src := ⟨93, 3⟩, line := 8, tgt := { art := ⟨110, 0⟩ } },
  { src := ⟨93, 3⟩, line := 9, tgt := { art := ⟨105, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨93, 3⟩, line := 10, tgt := { art := ⟨110, 0⟩ } },
  { src := ⟨94, 0⟩, line := 9, tgt := { art := ⟨604, 0⟩ } },
  { src := ⟨127, 0⟩, line := 18, tgt := { art := ⟨604, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

/-- References from KPB to L537428 that resolve (chunk 0). -/
def ok_L537428_0 : List Ref := [
  { src := ⟨61, 0⟩, line := 17, tgt := { art := ⟨25, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨61, 0⟩, line := 17, tgt := { art := ⟨25, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨61, 0⟩, line := 17, tgt := { art := ⟨25, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨65, 0⟩, line := 8, tgt := { art := ⟨25, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨65, 0⟩, line := 8, tgt := { art := ⟨25, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨65, 0⟩, line := 8, tgt := { art := ⟨25, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L537428_0_resolve : allResolve L537428.act ok_L537428_0 = true := by decide +kernel

/-- References from KPB to L536224 that resolve (chunk 0). -/
def ok_L536224_0 : List Ref := [
  { src := ⟨92, 0⟩, line := 25, tgt := { art := ⟨54, 0⟩, part := ⟨11, 0⟩ } }
]

theorem ok_L536224_0_resolve : allResolve L536224.act ok_L536224_0 = true := by decide +kernel

/-- References from KPB to L528672 that resolve (chunk 0). -/
def ok_L528672_0 : List Ref := [
  { src := ⟨93, 3⟩, line := 17, tgt := { art := ⟨60, 0⟩ } }
]

theorem ok_L528672_0_resolve : allResolve L528672.act ok_L528672_0 = true := by decide +kernel

/-- References from KPB to L473317 that resolve (chunk 0). -/
def ok_L473317_0 : List Ref := [
  { src := ⟨96, 0⟩, line := 23, tgt := { art := ⟨15, 0⟩, part := ⟨11, 0⟩ } }
]

theorem ok_L473317_0_resolve : allResolve L473317.act ok_L473317_0 = true := by decide +kernel

/-- References from KPB to L509522 that resolve (chunk 0). -/
def ok_L509522_0 : List Ref := [
  { src := ⟨96, 0⟩, line := 34, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L509522_0_resolve : allResolve L509522.act ok_L509522_0 = true := by decide +kernel

end UaLaw.Refs.KPB
