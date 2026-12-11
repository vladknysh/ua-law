import UaLaw.Acts.L488839
import UaLaw.Acts.L546977
import UaLaw.Acts.L77675
import UaLaw.Acts.L126099
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про концесію". -/
namespace UaLaw.Refs.L488839
open UaLaw

/-- References from L488839 to L546977 that resolve (chunk 0). -/
def ok_L546977_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 20, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 14, tgt := { art := ⟨22, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 15, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L546977_0_resolve : allResolve L546977.act ok_L546977_0 = true := by decide +kernel

/-- References from L488839 to L488839 that resolve (chunk 0). -/
def ok_L488839_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 25, tgt := { art := ⟨56, 1⟩ } },
  { src := ⟨1, 0⟩, line := 33, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 41, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 45, tgt := { art := ⟨42, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 52, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 62, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨2, 0⟩, line := 13, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 14, tgt := { art := ⟨23, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 19, tgt := { art := ⟨27, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 19, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 19, tgt := { art := ⟨28, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 30, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 31, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 13, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨12, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 26, tgt := { art := ⟨44, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨12, 0⟩, line := 30, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨12, 0⟩, line := 35, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨12, 0⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨15, 0⟩, line := 9, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 13, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 15, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨22, 0⟩, line := 9, tgt := { art := ⟨21, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 11, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 11, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨23, 0⟩, line := 11, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨23, 0⟩, line := 11, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨23, 0⟩, line := 33, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨24, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨27, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨28, 0⟩, line := 15, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨30, 0⟩, line := 6, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨30, 0⟩, line := 13, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨30, 0⟩, line := 14, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨33, 0⟩, line := 3, tgt := { art := ⟨33, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 33, tgt := { art := ⟨33, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 45, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨33, 0⟩, line := 45, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨33, 0⟩, line := 45, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨33, 0⟩, line := 45, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨33, 0⟩, line := 45, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨33, 0⟩, line := 45, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨36, 0⟩, line := 19, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨38, 0⟩, line := 17, tgt := { art := ⟨38, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨38, 0⟩, line := 18, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨38, 0⟩, line := 22, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨38, 0⟩, line := 23, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 23, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨38, 0⟩, line := 23, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨38, 0⟩, line := 23, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨38, 0⟩, line := 31, tgt := { art := ⟨38, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨40, 0⟩, line := 11, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨40, 0⟩, line := 12, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨41, 0⟩, line := 10, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨42, 0⟩, line := 15, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨42, 0⟩, line := 24, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨42, 0⟩, line := 26, tgt := { art := ⟨42, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨42, 0⟩, line := 29, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨45, 0⟩, line := 4, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨46, 0⟩, line := 17, tgt := { art := ⟨35, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨46, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨46, 0⟩, line := 22, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 18, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨47, 0⟩, line := 18, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨47, 0⟩, line := 18, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨47, 0⟩, line := 19, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨47, 0⟩, line := 19, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨47, 0⟩, line := 19, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨47, 0⟩, line := 20, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨47, 0⟩, line := 20, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨47, 0⟩, line := 20, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨47, 0⟩, line := 20, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨47, 0⟩, line := 21, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨47, 0⟩, line := 21, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨47, 0⟩, line := 21, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨47, 0⟩, line := 21, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨47, 0⟩, line := 21, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨47, 0⟩, line := 21, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨47, 0⟩, line := 22, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨47, 0⟩, line := 22, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨47, 0⟩, line := 22, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨47, 0⟩, line := 22, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨47, 0⟩, line := 22, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨47, 0⟩, line := 23, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 24, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨47, 0⟩, line := 31, tgt := { art := ⟨47, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨52, 0⟩, line := 8, tgt := { art := ⟨54, 0⟩ } },
  { src := ⟨53, 0⟩, line := 16, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨53, 0⟩, line := 19, tgt := { art := ⟨53, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨53, 0⟩, line := 19, tgt := { art := ⟨53, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨53, 0⟩, line := 19, tgt := { art := ⟨53, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨56, 1⟩, line := 15, tgt := { art := ⟨31, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨56, 1⟩, line := 15, tgt := { art := ⟨7, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨56, 1⟩, line := 15, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨56, 1⟩, line := 29, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨56, 1⟩, line := 32, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L488839_0_resolve : allResolve L488839.act ok_L488839_0 = true := by decide +kernel

/-- References from L488839 to L77675 that resolve (chunk 0). -/
def ok_L77675_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 27, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 27, tgt := { art := ⟨50, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 27, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 27, tgt := { art := ⟨50, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L77675_0_resolve : allResolve L77675.act ok_L77675_0 = true := by decide +kernel

/-- References from L488839 to L126099 that resolve (chunk 0). -/
def ok_L126099_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 29, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } }
]

theorem ok_L126099_0_resolve : allResolve L126099.act ok_L126099_0 = true := by decide +kernel

/-- References from L488839 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨56, 1⟩, line := 8, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨56, 1⟩, line := 9, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨56, 1⟩, line := 10, tgt := { art := ⟨122, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L488839
