import UaLaw.Acts.L445864
import UaLaw.Acts.KUpAP
import UaLaw.Acts.KPK
import UaLaw.Acts.TsPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Національну поліцію". -/
namespace UaLaw.Refs.L445864
open UaLaw

/-- References from L445864 to L445864 that resolve (chunk 0). -/
def ok_L445864_0 : List Ref := [
  { src := ⟨5, 1⟩, line := 5, tgt := { art := ⟨5, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 32, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨27, 0⟩, line := 7, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨27, 0⟩, line := 7, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨27, 0⟩, line := 7, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨28, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨28, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨37, 0⟩, line := 5, tgt := { art := ⟨37, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 9, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 10, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 10, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 11, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨41, 0⟩, line := 17, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨42, 0⟩, line := 31, tgt := { art := ⟨45, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨42, 0⟩, line := 31, tgt := { art := ⟨45, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨42, 0⟩, line := 31, tgt := { art := ⟨43, 0⟩ } },
  { src := ⟨42, 0⟩, line := 31, tgt := { art := ⟨46, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨42, 0⟩, line := 33, tgt := { art := ⟨42, 0⟩ } },
  { src := ⟨48, 0⟩, line := 3, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨48, 0⟩, line := 5, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨49, 0⟩, line := 6, tgt := { art := ⟨61, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨52, 0⟩, line := 6, tgt := { art := ⟨52, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨54, 0⟩, line := 16, tgt := { art := ⟨54, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 4, tgt := { art := ⟨55, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨59, 0⟩, line := 8, tgt := { art := ⟨67, 0⟩ } },
  { src := ⟨59, 0⟩, line := 14, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨62, 0⟩, line := 12, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 12, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨62, 0⟩, line := 12, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨62, 0⟩, line := 12, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨62, 0⟩, line := 12, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨62, 0⟩, line := 12, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨63, 0⟩, line := 15, tgt := { art := ⟨63, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨63, 0⟩, line := 17, tgt := { art := ⟨63, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨65, 0⟩, line := 13, tgt := { art := ⟨87, 0⟩ } },
  { src := ⟨65, 0⟩, line := 20, tgt := { art := ⟨87, 0⟩ } },
  { src := ⟨67, 0⟩, line := 10, tgt := { art := ⟨67, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨67, 0⟩, line := 10, tgt := { art := ⟨67, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨67, 0⟩, line := 11, tgt := { art := ⟨67, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨67, 0⟩, line := 11, tgt := { art := ⟨67, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨67, 0⟩, line := 11, tgt := { art := ⟨67, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨67, 0⟩, line := 12, tgt := { art := ⟨67, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨68, 0⟩, line := 4, tgt := { art := ⟨68, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨68, 0⟩, line := 5, tgt := { art := ⟨68, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨68, 0⟩, line := 5, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨70, 0⟩, line := 4, tgt := { art := ⟨87, 0⟩ } },
  { src := ⟨73, 0⟩, line := 4, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨73, 0⟩, line := 15, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 16, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨73, 0⟩, line := 16, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨74, 0⟩, line := 6, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨74, 0⟩, line := 6, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨74, 0⟩, line := 7, tgt := { art := ⟨74, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨90, 1⟩, line := 3, tgt := { art := ⟨86, 0⟩ } },
  { src := ⟨90, 1⟩, line := 3, tgt := { art := ⟨87, 0⟩ } },
  { src := ⟨90, 1⟩, line := 3, tgt := { art := ⟨88, 0⟩ } },
  { src := ⟨90, 1⟩, line := 3, tgt := { art := ⟨90, 0⟩ } },
  { src := ⟨93, 0⟩, line := 20, tgt := { art := ⟨94, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨95, 0⟩, line := 15, tgt := { art := ⟨95, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨95, 0⟩, line := 15, tgt := { art := ⟨95, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨95, 0⟩, line := 15, tgt := { art := ⟨95, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨95, 0⟩, line := 15, tgt := { art := ⟨95, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨95, 0⟩, line := 15, tgt := { art := ⟨95, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨95, 0⟩, line := 15, tgt := { art := ⟨95, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨95, 0⟩, line := 15, tgt := { art := ⟨95, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨96, 0⟩, line := 11, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨98, 0⟩, line := 3, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨98, 0⟩, line := 3, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨98, 0⟩, line := 6, tgt := { art := ⟨98, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨98, 0⟩, line := 7, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨98, 0⟩, line := 7, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨98, 0⟩, line := 14, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨98, 0⟩, line := 14, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨98, 0⟩, line := 14, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨98, 0⟩, line := 14, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨100, 0⟩, line := 3, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨100, 0⟩, line := 3, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨100, 0⟩, line := 4, tgt := { art := ⟨98, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨100, 0⟩, line := 4, tgt := { art := ⟨100, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨100, 0⟩, line := 5, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨100, 0⟩, line := 5, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨100, 0⟩, line := 5, tgt := { art := ⟨98, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨100, 0⟩, line := 6, tgt := { art := ⟨100, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨100, 0⟩, line := 10, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨100, 0⟩, line := 10, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨100, 0⟩, line := 10, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨100, 0⟩, line := 10, tgt := { art := ⟨97, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨100, 0⟩, line := 13, tgt := { art := ⟨100, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L445864_0_resolve : allResolve L445864.act ok_L445864_0 = true := by decide +kernel

/-- References from L445864 to KUpAP that resolve (chunk 0). -/
def ok_KUpAP_0 : List Ref := [
  { src := ⟨24, 0⟩, line := 10, tgt := { art := ⟨210, 0⟩ } },
  { src := ⟨24, 0⟩, line := 10, tgt := { art := ⟨210, 1⟩ } }
]

theorem ok_KUpAP_0_resolve : allResolve KUpAP.act ok_KUpAP_0 = true := by decide +kernel

/-- References from L445864 to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨34, 0⟩, line := 12, tgt := { art := ⟨237, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

/-- References from L445864 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨77, 0⟩, line := 17, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

end UaLaw.Refs.L445864
