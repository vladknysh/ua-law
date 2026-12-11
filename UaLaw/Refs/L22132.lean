import UaLaw.Acts.L22132
import UaLaw.Acts.L536698
import UaLaw.Acts.SK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну допомогу сім'ям з дітьми". -/
namespace UaLaw.Refs.L22132
open UaLaw

/-- References from L22132 to L22132 that resolve (chunk 0). -/
def ok_L22132_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨18, 4⟩, line := 15, tgt := { art := ⟨18, 4⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 4⟩, line := 17, tgt := { art := ⟨18, 4⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 4⟩, line := 17, tgt := { art := ⟨18, 4⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 6⟩, line := 25, tgt := { art := ⟨18, 6⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 6⟩, line := 25, tgt := { art := ⟨18, 6⟩, part := ⟨4, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L22132_0_resolve : allResolve L22132.act ok_L22132_0 = true := by decide +kernel

/-- References from L22132 to L22132 that provably fail, each with its fault. -/
def broken_L22132 : List (Ref × Fault) := [
  ({ src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨11, 0⟩ } }, .noPart)
]

theorem broken_L22132_fail : allFail L22132.act broken_L22132 = true := by decide +kernel

/-- References from L22132 to L536698 that resolve (chunk 0). -/
def ok_L536698_0 : List Ref := [
  { src := ⟨12, 7⟩, line := 3, tgt := { art := ⟨50, 0⟩ } }
]

theorem ok_L536698_0_resolve : allResolve L536698.act ok_L536698_0 = true := by decide +kernel

/-- References from L22132 to SK that resolve (chunk 0). -/
def ok_SK_0 : List Ref := [
  { src := ⟨18, 2⟩, line := 3, tgt := { art := ⟨135, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_SK_0_resolve : allResolve SK.act ok_SK_0 = true := by decide +kernel

end UaLaw.Refs.L22132
