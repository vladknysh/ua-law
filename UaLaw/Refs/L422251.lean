import UaLaw.Acts.L422251
import UaLaw.Acts.KUpAP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про відновлення довіри до судової влади в Україні". -/
namespace UaLaw.Refs.L422251
open UaLaw

/-- References from L422251 to L422251 that resolve (chunk 0). -/
def ok_L422251_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 16, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L422251_0_resolve : allResolve L422251.act ok_L422251_0 = true := by decide +kernel

/-- References from L422251 to L422251 that provably fail, each with its fault. -/
def broken_L422251 : List (Ref × Fault) := [
  ({ src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } }, .noPart)
]

theorem broken_L422251_fail : allFail L422251.act broken_L422251 = true := by decide +kernel

/-- References from L422251 to KUpAP that resolve (chunk 0). -/
def ok_KUpAP_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨122, 2⟩ } },
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨185, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨185, 1⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨185, 2⟩ } }
]

theorem ok_KUpAP_0_resolve : allResolve KUpAP.act ok_KUpAP_0 = true := by decide +kernel

end UaLaw.Refs.L422251
