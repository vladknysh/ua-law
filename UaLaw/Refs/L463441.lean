import UaLaw.Acts.L463441
import UaLaw.Acts.TsPK
import UaLaw.Acts.L451439
import UaLaw.Acts.L458170
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Вищу раду правосуддя". -/
namespace UaLaw.Refs.L463441
open UaLaw

/-- References from L463441 to L463441 that resolve (chunk 0). -/
def ok_L463441_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 19, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 17, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 18, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 18, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 18, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨9, 0⟩, line := 20, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 30, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 30, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 30, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨9, 1⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨9, 1⟩, line := 12, tgt := { art := ⟨9, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 1⟩, line := 31, tgt := { art := ⟨9, 1⟩, part := ⟨14, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨20, 0⟩, line := 24, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 24, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 24, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨20, 0⟩, line := 24, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 18, tgt := { art := ⟨22, 0⟩, part := ⟨5, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨22, 0⟩, line := 18, tgt := { art := ⟨22, 0⟩, part := ⟨5, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 18, tgt := { art := ⟨22, 0⟩, part := ⟨5, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨23, 0⟩, line := 5, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨24, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨24, 0⟩, line := 12, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 12, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 13, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 13, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨24, 0⟩, line := 13, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨24, 0⟩, line := 13, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨25, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 13, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 7, tgt := { art := ⟨29, 1⟩ } },
  { src := ⟨27, 0⟩, line := 8, tgt := { art := ⟨27, 1⟩ } },
  { src := ⟨29, 0⟩, line := 9, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨29, 2⟩, line := 12, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨33, 0⟩, line := 5, tgt := { art := ⟨33, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨43, 0⟩, line := 7, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨43, 0⟩, line := 7, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨43, 0⟩, line := 7, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨43, 0⟩, line := 9, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨43, 0⟩, line := 9, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨43, 0⟩, line := 9, tgt := { art := ⟨44, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨47, 0⟩, line := 8, tgt := { art := ⟨48, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨49, 0⟩, line := 4, tgt := { art := ⟨49, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨51, 0⟩, line := 20, tgt := { art := ⟨49, 0⟩ } },
  { src := ⟨52, 0⟩, line := 6, tgt := { art := ⟨51, 0⟩, part := ⟨10, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨52, 0⟩, line := 6, tgt := { art := ⟨51, 0⟩, part := ⟨10, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨52, 0⟩, line := 6, tgt := { art := ⟨51, 0⟩, part := ⟨10, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨52, 0⟩, line := 6, tgt := { art := ⟨51, 0⟩, part := ⟨10, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨52, 0⟩, line := 9, tgt := { art := ⟨49, 0⟩ } },
  { src := ⟨53, 0⟩, line := 5, tgt := { art := ⟨49, 0⟩ } },
  { src := ⟨54, 0⟩, line := 6, tgt := { art := ⟨53, 0⟩, part := ⟨5, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨54, 0⟩, line := 6, tgt := { art := ⟨53, 0⟩, part := ⟨5, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨54, 0⟩, line := 6, tgt := { art := ⟨53, 0⟩, part := ⟨5, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨54, 0⟩, line := 6, tgt := { art := ⟨53, 0⟩, part := ⟨5, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨54, 0⟩, line := 9, tgt := { art := ⟨49, 0⟩ } },
  { src := ⟨57, 0⟩, line := 8, tgt := { art := ⟨57, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨64, 0⟩, line := 3, tgt := { art := ⟨63, 0⟩ } },
  { src := ⟨73, 0⟩, line := 12, tgt := { art := ⟨73, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨74, 0⟩, line := 3, tgt := { art := ⟨73, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨74, 0⟩, line := 3, tgt := { art := ⟨73, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } }
]

theorem ok_L463441_0_resolve : allResolve L463441.act ok_L463441_0 = true := by decide +kernel

/-- References from L463441 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨25, 0⟩, line := 10, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

/-- References from L463441 to L451439 that resolve (chunk 0). -/
def ok_L451439_0 : List Ref := [
  { src := ⟨29, 4⟩, line := 34, tgt := { art := ⟨25, 0⟩ } }
]

theorem ok_L451439_0_resolve : allResolve L451439.act ok_L451439_0 = true := by decide +kernel

/-- References from L463441 to L458170 that resolve (chunk 0). -/
def ok_L458170_0 : List Ref := [
  { src := ⟨31, 0⟩, line := 17, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L458170_0_resolve : allResolve L458170.act ok_L458170_0 = true := by decide +kernel

/-- References from L463441 to L458170 that provably fail, each with its fault. -/
def broken_L458170 : List (Ref × Fault) := [
  ({ src := ⟨37, 0⟩, line := 7, tgt := { art := ⟨79, 0⟩, part := ⟨19, 0⟩, point := some ⟨1, 0⟩ } }, .noPart)
]

theorem broken_L458170_fail : allFail L458170.act broken_L458170 = true := by decide +kernel

/-- References from L463441 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨55, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨55, 0⟩, line := 5, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 5, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨55, 0⟩, line := 5, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨55, 0⟩, line := 5, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨55, 0⟩, line := 5, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨55, 0⟩, line := 6, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 6, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨56, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨56, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨56, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨56, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨56, 0⟩, line := 4, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨56, 0⟩, line := 5, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨56, 0⟩, line := 5, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨56, 0⟩, line := 7, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨56, 0⟩, line := 8, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨56, 0⟩, line := 9, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨56, 0⟩, line := 9, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨56, 0⟩, line := 9, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨56, 0⟩, line := 9, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨57, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨57, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨57, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨57, 0⟩, line := 4, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨57, 0⟩, line := 4, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨57, 0⟩, line := 8, tgt := { art := ⟨126, 0⟩, part := ⟨6, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L463441
