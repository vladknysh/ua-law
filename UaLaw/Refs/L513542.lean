import UaLaw.Acts.L513542
import UaLaw.Acts.L198377
import UaLaw.Acts.L528672
import UaLaw.Acts.L503337
import UaLaw.Acts.TsK
import UaLaw.Acts.L34449

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про фінансові послуги та фінансові компанії". -/
namespace UaLaw.Refs.L513542
open UaLaw

/-- References from L513542 to L198377 that resolve (chunk 0). -/
def ok_L198377_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 66, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 12, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L198377_0_resolve : allResolve L198377.act ok_L198377_0 = true := by decide +kernel

/-- References from L513542 to L513542 that resolve (chunk 0). -/
def ok_L513542_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 16, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 21, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 24, tgt := { art := ⟨7, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 29, tgt := { art := ⟨7, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 40, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 40, tgt := { art := ⟨7, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 32, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 33, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 38, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 41, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 46, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 46, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 46, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨9, 1⟩, line := 7, tgt := { art := ⟨9, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 1⟩, line := 7, tgt := { art := ⟨9, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 1⟩, line := 7, tgt := { art := ⟨9, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 1⟩, line := 13, tgt := { art := ⟨9, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 1⟩, line := 13, tgt := { art := ⟨9, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 1⟩, line := 13, tgt := { art := ⟨9, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨9, 1⟩, line := 13, tgt := { art := ⟨9, 1⟩, part := ⟨8, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 9, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 9, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 21, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 8, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨22, 0⟩, line := 10, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 13, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨23, 0⟩, line := 12, tgt := { art := ⟨23, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨23, 0⟩, line := 31, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 37, tgt := { art := ⟨23, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 10, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 10, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 22, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 23, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨27, 0⟩, line := 107, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 8, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨28, 0⟩, line := 36, tgt := { art := ⟨48, 0⟩, part := ⟨17, 0⟩ } },
  { src := ⟨28, 0⟩, line := 38, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨28, 0⟩, line := 38, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨28, 0⟩, line := 38, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨28, 0⟩, line := 38, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨28, 0⟩, line := 38, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨28, 0⟩, line := 38, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨28, 0⟩, line := 38, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨28, 0⟩, line := 38, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨28, 0⟩, line := 38, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨28, 0⟩, line := 38, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨28, 0⟩, line := 38, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨29, 0⟩, line := 10, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 10, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 10, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 10, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 10, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨29, 0⟩, line := 12, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨29, 0⟩, line := 13, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 13, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 13, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 13, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 13, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨29, 0⟩, line := 25, tgt := { art := ⟨9, 1⟩ } },
  { src := ⟨29, 0⟩, line := 27, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 27, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 27, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨30, 0⟩, line := 7, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 9, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 12, tgt := { art := ⟨30, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨32, 0⟩, line := 4, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 4, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 10, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨32, 0⟩, line := 15, tgt := { art := ⟨50, 0⟩ } },
  { src := ⟨33, 0⟩, line := 11, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 12, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨33, 0⟩, line := 13, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 13, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 13, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨33, 0⟩, line := 13, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨33, 0⟩, line := 14, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 14, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 14, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨33, 0⟩, line := 14, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨33, 0⟩, line := 14, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨33, 0⟩, line := 15, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨35, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨35, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨35, 0⟩, line := 5, tgt := { art := ⟨49, 0⟩ } },
  { src := ⟨36, 0⟩, line := 20, tgt := { art := ⟨37, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 3, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 9, tgt := { art := ⟨36, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨37, 0⟩, line := 9, tgt := { art := ⟨37, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 24, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨37, 0⟩, line := 27, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 28, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 11, tgt := { art := ⟨50, 0⟩ } },
  { src := ⟨38, 0⟩, line := 12, tgt := { art := ⟨50, 0⟩ } },
  { src := ⟨38, 0⟩, line := 27, tgt := { art := ⟨50, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨39, 0⟩, line := 15, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨43, 0⟩, line := 10, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨44, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨44, 0⟩, line := 8, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨44, 0⟩, line := 10, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨45, 0⟩, line := 4, tgt := { art := ⟨27, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨45, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨45, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨46, 0⟩, line := 9, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨47, 0⟩, line := 3, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨47, 0⟩, line := 23, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨47, 0⟩, line := 24, tgt := { art := ⟨47, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨47, 0⟩, line := 24, tgt := { art := ⟨47, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨48, 0⟩, line := 13, tgt := { art := ⟨48, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨48, 0⟩, line := 15, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨48, 0⟩, line := 19, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨48, 0⟩, line := 19, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨48, 0⟩, line := 19, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨48, 0⟩, line := 19, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨48, 0⟩, line := 21, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨48, 0⟩, line := 35, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨48, 0⟩, line := 51, tgt := { art := ⟨48, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨48, 0⟩, line := 53, tgt := { art := ⟨50, 0⟩ } },
  { src := ⟨48, 0⟩, line := 60, tgt := { art := ⟨48, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨50, 0⟩, line := 26, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨50, 0⟩, line := 36, tgt := { art := ⟨50, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L513542_0_resolve : allResolve L513542.act ok_L513542_0 = true := by decide +kernel

/-- References from L513542 to L528672 that resolve (chunk 0). -/
def ok_L528672_0 : List Ref := [
  { src := ⟨28, 0⟩, line := 33, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } }
]

theorem ok_L528672_0_resolve : allResolve L528672.act ok_L528672_0 = true := by decide +kernel

/-- References from L513542 to L503337 that resolve (chunk 0). -/
def ok_L503337_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L503337_0_resolve : allResolve L503337.act ok_L503337_0 = true := by decide +kernel

/-- References from L513542 to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨30, 0⟩, line := 20, tgt := { art := ⟨576, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

/-- References from L513542 to L34449 that resolve (chunk 0). -/
def ok_L34449_0 : List Ref := [
  { src := ⟨37, 0⟩, line := 13, tgt := { art := ⟨56, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨38, 0⟩, line := 25, tgt := { art := ⟨56, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨48, 0⟩, line := 41, tgt := { art := ⟨56, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L34449_0_resolve : allResolve L34449.act ok_L34449_0 = true := by decide +kernel

end UaLaw.Refs.L513542
