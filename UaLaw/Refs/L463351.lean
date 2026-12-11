import UaLaw.Acts.L463351
import UaLaw.Acts.L512022
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про фінансові механізми стимулювання експортної діяльності". -/
namespace UaLaw.Refs.L463351
open UaLaw

/-- References from L463351 to L463351 that resolve (chunk 0). -/
def ok_L463351_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 48, tgt := { art := ⟨5, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 24, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 33, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 34, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨6, 0⟩, line := 35, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 10, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 30, tgt := { art := ⟨9, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 12, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨11, 1⟩, line := 9, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 2⟩, line := 9, tgt := { art := ⟨11, 3⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 2⟩, line := 9, tgt := { art := ⟨11, 3⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 2⟩, line := 9, tgt := { art := ⟨11, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 2⟩, line := 10, tgt := { art := ⟨11, 3⟩, part := ⟨6, 0⟩ } },
  { src := ⟨11, 2⟩, line := 13, tgt := { art := ⟨11, 7⟩, part := ⟨5, 0⟩ } },
  { src := ⟨11, 2⟩, line := 15, tgt := { art := ⟨11, 7⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 3⟩, line := 3, tgt := { art := ⟨11, 3⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 3⟩, line := 21, tgt := { art := ⟨11, 3⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 3⟩, line := 23, tgt := { art := ⟨11, 3⟩, part := ⟨6, 0⟩ } },
  { src := ⟨11, 3⟩, line := 24, tgt := { art := ⟨11, 6⟩, part := ⟨8, 0⟩ } },
  { src := ⟨11, 3⟩, line := 26, tgt := { art := ⟨11, 6⟩, part := ⟨8, 0⟩ } },
  { src := ⟨11, 5⟩, line := 5, tgt := { art := ⟨11, 6⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 6⟩, line := 21, tgt := { art := ⟨11, 7⟩ } },
  { src := ⟨11, 6⟩, line := 31, tgt := { art := ⟨11, 3⟩, part := ⟨6, 0⟩ } },
  { src := ⟨11, 6⟩, line := 31, tgt := { art := ⟨11, 3⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L463351_0_resolve : allResolve L463351.act ok_L463351_0 = true := by decide +kernel

/-- References from L463351 to L463351 that provably fail, each with its fault. -/
def broken_L463351 : List (Ref × Fault) := [
  ({ src := ⟨1, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩ } }, .noArticle)
]

theorem broken_L463351_fail : allFail L463351.act broken_L463351 = true := by decide +kernel

/-- References from L463351 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 31, tgt := { art := ⟨121, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

/-- References from L463351 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 17, tgt := { art := ⟨96, 1001⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L463351
