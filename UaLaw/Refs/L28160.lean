import UaLaw.Acts.L28160
import UaLaw.Acts.KpN
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державний бюджет України на 1999 рік". -/
namespace UaLaw.Refs.L28160
open UaLaw

/-- References from L28160 to L28160 that resolve (chunk 0). -/
def ok_L28160_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 23, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨44, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨45, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨45, 0⟩, line := 35, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨48, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨48, 0⟩, line := 8, tgt := { art := ⟨48, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨48, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨48, 0⟩, line := 11, tgt := { art := ⟨7, 0⟩ } }
]

theorem ok_L28160_0_resolve : allResolve L28160.act ok_L28160_0 = true := by decide +kernel

/-- References from L28160 to KpN that provably fail, each with its fault. -/
def broken_KpN : List (Ref × Fault) := [
  ({ src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨31, 0⟩, point := some ⟨3, 0⟩ } }, .noPoint),
  ({ src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨31, 0⟩, point := some ⟨4, 0⟩ } }, .noPoint)
]

theorem broken_KpN_fail : allFail KpN.act broken_KpN = true := by decide +kernel

/-- References from L28160 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨42, 0⟩, line := 2, tgt := { art := ⟨130, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L28160
