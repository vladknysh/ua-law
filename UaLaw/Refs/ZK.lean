import UaLaw.Acts.ZK
import UaLaw.Acts.L308521
import UaLaw.Acts.L345848
import UaLaw.Acts.L509522
import UaLaw.Acts.L443589
import UaLaw.Acts.L379944
import UaLaw.Acts.L325
import UaLaw.Acts.L20722
import UaLaw.Acts.L127978

set_option maxRecDepth 100000

/-! Cross-references found in Земельний кодекс України. -/
namespace UaLaw.Refs.ZK
open UaLaw

/-- References from ZK to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨17, 2⟩, line := 8, tgt := { art := ⟨17, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 2⟩, line := 9, tgt := { art := ⟨17, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 32, tgt := { art := ⟨150, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 41, tgt := { art := ⟨150, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 43, tgt := { art := ⟨150, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 11, tgt := { art := ⟨130, 0⟩ } },
  { src := ⟨24, 0⟩, line := 3, tgt := { art := ⟨92, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨25, 0⟩, line := 5, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 7, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 10, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 4, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨124, 0⟩ } },
  { src := ⟨60, 0⟩, line := 13, tgt := { art := ⟨60, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨75, 0⟩, line := 7, tgt := { art := ⟨75, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨79, 1⟩, line := 18, tgt := { art := ⟨79, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨79, 1⟩, line := 18, tgt := { art := ⟨79, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨81, 0⟩, line := 12, tgt := { art := ⟨81, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨84, 0⟩, line := 5, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨84, 0⟩, line := 7, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨94, 0⟩, line := 10, tgt := { art := ⟨94, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨98, 0⟩, line := 12, tgt := { art := ⟨98, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨98, 0⟩, line := 12, tgt := { art := ⟨100, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨99, 0⟩, line := 13, tgt := { art := ⟨98, 0⟩ } },
  { src := ⟨100, 0⟩, line := 24, tgt := { art := ⟨99, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨101, 0⟩, line := 6, tgt := { art := ⟨99, 0⟩ } },
  { src := ⟨102, 1⟩, line := 5, tgt := { art := ⟨102, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨102, 1⟩, line := 44, tgt := { art := ⟨102, 1⟩, part := ⟨9, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨116, 0⟩, line := 6, tgt := { art := ⟨128, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨118, 0⟩, line := 3, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨118, 0⟩, line := 6, tgt := { art := ⟨118, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨118, 0⟩, line := 8, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨118, 0⟩, line := 14, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨118, 0⟩, line := 14, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨118, 0⟩, line := 16, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨118, 0⟩, line := 17, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨118, 0⟩, line := 19, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨118, 0⟩, line := 23, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨118, 0⟩, line := 25, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨119, 0⟩, line := 4, tgt := { art := ⟨118, 0⟩ } },
  { src := ⟨119, 0⟩, line := 4, tgt := { art := ⟨121, 0⟩ } },
  { src := ⟨120, 0⟩, line := 4, tgt := { art := ⟨120, 0⟩, part := ⟨16, 0⟩ } },
  { src := ⟨120, 0⟩, line := 6, tgt := { art := ⟨120, 0⟩, part := ⟨16, 0⟩ } },
  { src := ⟨120, 0⟩, line := 10, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨120, 0⟩, line := 10, tgt := { art := ⟨117, 0⟩ } },
  { src := ⟨120, 0⟩, line := 12, tgt := { art := ⟨120, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨120, 0⟩, line := 16, tgt := { art := ⟨123, 0⟩ } },
  { src := ⟨120, 0⟩, line := 20, tgt := { art := ⟨120, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨120, 0⟩, line := 23, tgt := { art := ⟨120, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨120, 0⟩, line := 23, tgt := { art := ⟨120, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨120, 0⟩, line := 23, tgt := { art := ⟨120, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨120, 0⟩, line := 23, tgt := { art := ⟨120, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨120, 0⟩, line := 23, tgt := { art := ⟨120, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨120, 0⟩, line := 23, tgt := { art := ⟨120, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨120, 0⟩, line := 25, tgt := { art := ⟨120, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨120, 0⟩, line := 25, tgt := { art := ⟨120, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨120, 0⟩, line := 25, tgt := { art := ⟨120, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨120, 0⟩, line := 25, tgt := { art := ⟨120, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨120, 0⟩, line := 25, tgt := { art := ⟨120, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨120, 0⟩, line := 25, tgt := { art := ⟨120, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨120, 0⟩, line := 26, tgt := { art := ⟨121, 0⟩ } },
  { src := ⟨120, 0⟩, line := 27, tgt := { art := ⟨118, 0⟩ } },
  { src := ⟨120, 0⟩, line := 27, tgt := { art := ⟨123, 0⟩ } },
  { src := ⟨120, 0⟩, line := 27, tgt := { art := ⟨128, 0⟩ } },
  { src := ⟨120, 0⟩, line := 29, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨120, 0⟩, line := 33, tgt := { art := ⟨118, 0⟩ } },
  { src := ⟨120, 0⟩, line := 33, tgt := { art := ⟨123, 0⟩ } },
  { src := ⟨120, 0⟩, line := 33, tgt := { art := ⟨128, 0⟩ } },
  { src := ⟨120, 1⟩, line := 6, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨120, 1⟩, line := 6, tgt := { art := ⟨123, 0⟩ } },
  { src := ⟨121, 0⟩, line := 14, tgt := { art := ⟨121, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨122, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨122, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨122, 0⟩, line := 8, tgt := { art := ⟨122, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨122, 0⟩, line := 10, tgt := { art := ⟨122, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨122, 0⟩, line := 11, tgt := { art := ⟨122, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨122, 0⟩, line := 11, tgt := { art := ⟨122, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨122, 0⟩, line := 11, tgt := { art := ⟨122, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨122, 0⟩, line := 15, tgt := { art := ⟨122, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨122, 0⟩, line := 15, tgt := { art := ⟨122, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨122, 0⟩, line := 16, tgt := { art := ⟨122, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨122, 0⟩, line := 16, tgt := { art := ⟨122, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨122, 0⟩, line := 16, tgt := { art := ⟨122, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨122, 0⟩, line := 17, tgt := { art := ⟨149, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨123, 0⟩, line := 11, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨123, 0⟩, line := 12, tgt := { art := ⟨92, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨123, 0⟩, line := 13, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨123, 0⟩, line := 16, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨123, 0⟩, line := 18, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨123, 0⟩, line := 26, tgt := { art := ⟨151, 0⟩ } },
  { src := ⟨123, 0⟩, line := 28, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨123, 0⟩, line := 30, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨123, 0⟩, line := 51, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨123, 0⟩, line := 58, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨123, 0⟩, line := 61, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨124, 0⟩, line := 3, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨124, 0⟩, line := 5, tgt := { art := ⟨134, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨124, 0⟩, line := 5, tgt := { art := ⟨134, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨124, 0⟩, line := 6, tgt := { art := ⟨134, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨124, 0⟩, line := 6, tgt := { art := ⟨134, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨124, 0⟩, line := 6, tgt := { art := ⟨123, 0⟩ } },
  { src := ⟨124, 0⟩, line := 10, tgt := { art := ⟨123, 0⟩ } },
  { src := ⟨124, 0⟩, line := 10, tgt := { art := ⟨120, 1⟩ } },
  { src := ⟨124, 1⟩, line := 14, tgt := { art := ⟨124, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨124, 1⟩, line := 15, tgt := { art := ⟨124, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨124, 1⟩, line := 31, tgt := { art := ⟨124, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨127, 0⟩, line := 4, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨127, 0⟩, line := 6, tgt := { art := ⟨120, 1⟩ } },
  { src := ⟨128, 0⟩, line := 31, tgt := { art := ⟨128, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨130, 0⟩, line := 27, tgt := { art := ⟨130, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨130, 0⟩, line := 27, tgt := { art := ⟨130, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨130, 1⟩, line := 6, tgt := { art := ⟨135, 0⟩ } },
  { src := ⟨130, 1⟩, line := 6, tgt := { art := ⟨136, 0⟩ } },
  { src := ⟨130, 1⟩, line := 6, tgt := { art := ⟨137, 0⟩ } },
  { src := ⟨130, 1⟩, line := 6, tgt := { art := ⟨138, 0⟩ } },
  { src := ⟨130, 1⟩, line := 6, tgt := { art := ⟨139, 0⟩ } },
  { src := ⟨130, 1⟩, line := 8, tgt := { art := ⟨130, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨130, 1⟩, line := 41, tgt := { art := ⟨130, 1⟩, part := ⟨9, 0⟩ } },
  { src := ⟨130, 1⟩, line := 43, tgt := { art := ⟨130, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨130, 1⟩, line := 50, tgt := { art := ⟨135, 0⟩ } },
  { src := ⟨130, 1⟩, line := 50, tgt := { art := ⟨136, 0⟩ } },
  { src := ⟨130, 1⟩, line := 50, tgt := { art := ⟨137, 0⟩ } },
  { src := ⟨130, 1⟩, line := 50, tgt := { art := ⟨138, 0⟩ } },
  { src := ⟨130, 1⟩, line := 50, tgt := { art := ⟨139, 0⟩ } },
  { src := ⟨130, 1⟩, line := 52, tgt := { art := ⟨130, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨131, 0⟩, line := 11, tgt := { art := ⟨37, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨134, 0⟩, line := 4, tgt := { art := ⟨134, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨134, 0⟩, line := 5, tgt := { art := ⟨134, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨134, 0⟩, line := 47, tgt := { art := ⟨37, 1⟩ } },
  { src := ⟨134, 0⟩, line := 62, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨134, 0⟩, line := 62, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨134, 0⟩, line := 62, tgt := { art := ⟨121, 0⟩ } },
  { src := ⟨135, 0⟩, line := 18, tgt := { art := ⟨137, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨135, 0⟩, line := 19, tgt := { art := ⟨138, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨135, 0⟩, line := 19, tgt := { art := ⟨137, 0⟩, part := ⟨17, 0⟩ } },
  { src := ⟨135, 0⟩, line := 22, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨135, 0⟩, line := 26, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨135, 0⟩, line := 34, tgt := { art := ⟨137, 0⟩, part := ⟨17, 0⟩ } },
  { src := ⟨135, 0⟩, line := 43, tgt := { art := ⟨138, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨135, 0⟩, line := 46, tgt := { art := ⟨138, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨137, 0⟩, line := 4, tgt := { art := ⟨135, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨137, 0⟩, line := 4, tgt := { art := ⟨136, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨137, 0⟩, line := 29, tgt := { art := ⟨135, 0⟩ } },
  { src := ⟨137, 0⟩, line := 39, tgt := { art := ⟨130, 0⟩ } },
  { src := ⟨137, 0⟩, line := 46, tgt := { art := ⟨138, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨137, 0⟩, line := 69, tgt := { art := ⟨137, 0⟩, part := ⟨19, 0⟩ } },
  { src := ⟨137, 0⟩, line := 73, tgt := { art := ⟨137, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨137, 0⟩, line := 74, tgt := { art := ⟨137, 0⟩, part := ⟨23, 0⟩ } },
  { src := ⟨138, 0⟩, line := 8, tgt := { art := ⟨138, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨138, 0⟩, line := 9, tgt := { art := ⟨138, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨138, 0⟩, line := 10, tgt := { art := ⟨137, 0⟩, part := ⟨19, 0⟩ } },
  { src := ⟨138, 0⟩, line := 13, tgt := { art := ⟨136, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨141, 0⟩, line := 7, tgt := { art := ⟨120, 1⟩ } },
  { src := ⟨141, 0⟩, line := 20, tgt := { art := ⟨120, 1⟩ } },
  { src := ⟨145, 0⟩, line := 5, tgt := { art := ⟨130, 0⟩ } },
  { src := ⟨149, 0⟩, line := 3, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨149, 0⟩, line := 3, tgt := { art := ⟨150, 0⟩ } },
  { src := ⟨149, 0⟩, line := 8, tgt := { art := ⟨149, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨149, 0⟩, line := 9, tgt := { art := ⟨149, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨149, 0⟩, line := 10, tgt := { art := ⟨149, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨150, 0⟩, line := 11, tgt := { art := ⟨150, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨151, 0⟩, line := 7, tgt := { art := ⟨151, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨151, 0⟩, line := 25, tgt := { art := ⟨151, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨158, 1⟩, line := 4, tgt := { art := ⟨158, 0⟩ } },
  { src := ⟨172, 0⟩, line := 9, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨172, 0⟩, line := 11, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨172, 0⟩, line := 12, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨173, 0⟩, line := 8, tgt := { art := ⟨173, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨186, 0⟩, line := 27, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨186, 0⟩, line := 30, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨186, 0⟩, line := 41, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨186, 0⟩, line := 47, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨186, 0⟩, line := 58, tgt := { art := ⟨122, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from ZK to L308521 that resolve (chunk 0). -/
def ok_L308521_0 : List Ref := [
  { src := ⟨17, 2⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L308521_0_resolve : allResolve L308521.act ok_L308521_0 = true := by decide +kernel

/-- References from ZK to L345848 that resolve (chunk 0). -/
def ok_L345848_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 13, tgt := { art := ⟨24, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L345848_0_resolve : allResolve L345848.act ok_L345848_0 = true := by decide +kernel

/-- References from ZK to L509522 that resolve (chunk 0). -/
def ok_L509522_0 : List Ref := [
  { src := ⟨92, 0⟩, line := 18, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨92, 0⟩, line := 25, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L509522_0_resolve : allResolve L509522.act ok_L509522_0 = true := by decide +kernel

/-- References from ZK to L443589 that resolve (chunk 0). -/
def ok_L443589_0 : List Ref := [
  { src := ⟨93, 0⟩, line := 25, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L443589_0_resolve : allResolve L443589.act ok_L443589_0 = true := by decide +kernel

/-- References from ZK to L379944 that resolve (chunk 0). -/
def ok_L379944_0 : List Ref := [
  { src := ⟨102, 0⟩, line := 13, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨102, 1⟩, line := 38, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨102, 1⟩, line := 42, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨122, 0⟩, line := 12, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨186, 0⟩, line := 51, tgt := { art := ⟨14, 1⟩ } }
]

theorem ok_L379944_0_resolve : allResolve L379944.act ok_L379944_0 = true := by decide +kernel

/-- References from ZK to L325 that resolve (chunk 0). -/
def ok_L325_0 : List Ref := [
  { src := ⟨102, 1⟩, line := 44, tgt := { art := ⟨32, 1⟩ } },
  { src := ⟨102, 1⟩, line := 46, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨134, 0⟩, line := 55, tgt := { art := ⟨16, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L325_0_resolve : allResolve L325.act ok_L325_0 = true := by decide +kernel

/-- References from ZK to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨134, 0⟩, line := 62, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨134, 0⟩, line := 62, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨134, 0⟩, line := 62, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

/-- References from ZK to L127978 that resolve (chunk 0). -/
def ok_L127978_0 : List Ref := [
  { src := ⟨172, 0⟩, line := 4, tgt := { art := ⟨51, 0⟩ } },
  { src := ⟨172, 0⟩, line := 12, tgt := { art := ⟨51, 0⟩ } }
]

theorem ok_L127978_0_resolve : allResolve L127978.act ok_L127978_0 = true := by decide +kernel

end UaLaw.Refs.ZK
