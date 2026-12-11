import UaLaw.Acts.L271649
import UaLaw.Acts.ZhK
import UaLaw.Acts.TsK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про забезпечення реалізації житлових прав мешканців гуртожитків". -/
namespace UaLaw.Refs.L271649
open UaLaw

/-- References from L271649 to ZhK that resolve (chunk 0). -/
def ok_ZhK_0 : List Ref := [
  { src := ⟨1, 1⟩, line := 12, tgt := { art := ⟨129, 0⟩ } },
  { src := ⟨1, 1⟩, line := 18, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨1, 1⟩, line := 20, tgt := { art := ⟨129, 0⟩ } },
  { src := ⟨1, 1⟩, line := 22, tgt := { art := ⟨129, 0⟩ } },
  { src := ⟨1, 1⟩, line := 23, tgt := { art := ⟨129, 0⟩ } }
]

theorem ok_ZhK_0_resolve : allResolve ZhK.act ok_ZhK_0 = true := by decide +kernel

/-- References from L271649 to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨1, 1⟩, line := 13, tgt := { art := ⟨810, 0⟩ } },
  { src := ⟨1, 1⟩, line := 13, tgt := { art := ⟨811, 0⟩ } },
  { src := ⟨1, 1⟩, line := 13, tgt := { art := ⟨812, 0⟩ } },
  { src := ⟨1, 1⟩, line := 13, tgt := { art := ⟨813, 0⟩ } },
  { src := ⟨1, 1⟩, line := 23, tgt := { art := ⟨810, 0⟩ } },
  { src := ⟨1, 1⟩, line := 23, tgt := { art := ⟨811, 0⟩ } },
  { src := ⟨1, 1⟩, line := 23, tgt := { art := ⟨812, 0⟩ } },
  { src := ⟨1, 1⟩, line := 23, tgt := { art := ⟨813, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

/-- References from L271649 to L271649 that resolve (chunk 0). -/
def ok_L271649_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 10, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 11, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 12, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨18, 0⟩, line := 26, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 29, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L271649_0_resolve : allResolve L271649.act ok_L271649_0 = true := by decide +kernel

/-- References from L271649 to L271649 that provably fail, each with its fault. -/
def broken_L271649 : List (Ref × Fault) := [
  ({ src := ⟨18, 0⟩, line := 31, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } }, .noPoint),
  ({ src := ⟨18, 0⟩, line := 33, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } }, .noPoint)
]

theorem broken_L271649_fail : allFail L271649.act broken_L271649 = true := by decide +kernel

end UaLaw.Refs.L271649
