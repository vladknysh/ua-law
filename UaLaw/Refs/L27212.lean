import UaLaw.Acts.L27212
import UaLaw.Acts.BK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про столицю України - місто-герой Київ". -/
namespace UaLaw.Refs.L27212
open UaLaw

/-- References from L27212 to L27212 that resolve (chunk 0). -/
def ok_L27212_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L27212_0_resolve : allResolve L27212.act ok_L27212_0 = true := by decide +kernel

/-- References from L27212 to BK that resolve (chunk 0). -/
def ok_BK_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨64, 0⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨64, 1⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨68, 0⟩ } }
]

theorem ok_BK_0_resolve : allResolve BK.act ok_BK_0 = true := by decide +kernel

/-- References from L27212 to BK that provably fail, each with its fault. -/
def broken_BK : List (Ref × Fault) := [
  ({ src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨65, 0⟩ } }, .articleRepealed),
  ({ src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨69, 0⟩ } }, .articleRepealed)
]

theorem broken_BK_fail : allFail BK.act broken_BK = true := by decide +kernel

end UaLaw.Refs.L27212
