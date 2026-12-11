import UaLaw.Acts.L22927
import UaLaw.Acts.L499296
import UaLaw.Acts.KPK
import UaLaw.Acts.KK
import UaLaw.Acts.L116231

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про оперативно-розшукову діяльність". -/
namespace UaLaw.Refs.L22927
open UaLaw

/-- References from L22927 to L22927 that resolve (chunk 0). -/
def ok_L22927_0 : List Ref := [
  { src := ⟨5, 1⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 44, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 2⟩, line := 19, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L22927_0_resolve : allResolve L22927.act ok_L22927_0 = true := by decide +kernel

/-- References from L22927 to L22927 that provably fail, each with its fault. -/
def broken_L22927 : List (Ref × Fault) := [
  ({ src := ⟨9, 1⟩, line := 14, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } }, .partRepealed),
  ({ src := ⟨9, 1⟩, line := 16, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } }, .partRepealed)
]

theorem broken_L22927_fail : allFail L22927.act broken_L22927 = true := by decide +kernel

/-- References from L22927 to L499296 that resolve (chunk 0). -/
def ok_L499296_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 16, tgt := { art := ⟨17, 0⟩ } }
]

theorem ok_L499296_0_resolve : allResolve L499296.act ok_L499296_0 = true := by decide +kernel

/-- References from L22927 to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨271, 0⟩ } },
  { src := ⟨8, 0⟩, line := 14, tgt := { art := ⟨267, 0⟩ } },
  { src := ⟨8, 0⟩, line := 18, tgt := { art := ⟨272, 0⟩ } },
  { src := ⟨8, 0⟩, line := 23, tgt := { art := ⟨268, 0⟩ } },
  { src := ⟨8, 0⟩, line := 25, tgt := { art := ⟨275, 0⟩ } },
  { src := ⟨8, 0⟩, line := 29, tgt := { art := ⟨273, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

/-- References from L22927 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨305, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨307, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨309, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨311, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨318, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨321, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨364, 1⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨365, 2⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨368, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨368, 3⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨368, 4⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨369, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨369, 2⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L22927 to L116231 that resolve (chunk 0). -/
def ok_L116231_0 : List Ref := [
  { src := ⟨9, 1⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨9, 1⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_L116231_0_resolve : allResolve L116231.act ok_L116231_0 = true := by decide +kernel

end UaLaw.Refs.L22927
