import UaLaw.Acts.L23300
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про реабілітацію жертв репресій комуністичного тоталітарного режиму 1917-1991 років". -/
namespace UaLaw.Refs.L23300
open UaLaw

/-- References from L23300 to L23300 that resolve (chunk 0). -/
def ok_L23300_0 : List Ref := [
  { src := ⟨1, 2⟩, line := 5, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨1, 2⟩, line := 8, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨1, 4⟩, line := 4, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨1, 4⟩, line := 4, tgt := { art := ⟨1, 3⟩ } },
  { src := ⟨1, 4⟩, line := 5, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨1, 4⟩, line := 5, tgt := { art := ⟨1, 3⟩ } },
  { src := ⟨1, 4⟩, line := 6, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨1, 4⟩, line := 6, tgt := { art := ⟨1, 3⟩ } },
  { src := ⟨1, 4⟩, line := 7, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨1, 4⟩, line := 7, tgt := { art := ⟨1, 3⟩ } },
  { src := ⟨1, 4⟩, line := 8, tgt := { art := ⟨6, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨3, 0⟩, line := 26, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨8, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨7, 1⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 15, tgt := { art := ⟨1, 2⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L23300_0_resolve : allResolve L23300.act ok_L23300_0 = true := by decide +kernel

/-- References from L23300 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨57, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨58, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨59, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨59, 1⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨60, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨61, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨62, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨63, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨67, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨69, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨69, 1⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨69, 2⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨70, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨72, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨81, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨110, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨110, 2⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨111, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨111, 1⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨111, 2⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨112, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨113, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨114, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L23300 to KK that provably fail, each with its fault. -/
def broken_KK : List (Ref × Fault) := [
  ({ src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨85, 1⟩ } }, .noArticle),
  ({ src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨187, 2⟩, part := ⟨1, 0⟩ } }, .noArticle)
]

theorem broken_KK_fail : allFail KK.act broken_KK = true := by decide +kernel

end UaLaw.Refs.L23300
