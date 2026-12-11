import UaLaw.Acts.L533551
import UaLaw.Acts.L23101
import UaLaw.Acts.L457901
import UaLaw.Acts.L511727

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про аграрні ноти". -/
namespace UaLaw.Refs.L533551
open UaLaw

/-- References from L533551 to L23101 that resolve (chunk 0). -/
def ok_L23101_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L23101_0_resolve : allResolve L23101.act ok_L23101_0 = true := by decide +kernel

/-- References from L533551 to L533551 that resolve (chunk 0). -/
def ok_L533551_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 16, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨6, 0⟩, line := 16, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 17, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨7, 0⟩, line := 17, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨8, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨8, 0⟩, line := 18, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 23, tgt := { art := ⟨8, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 11, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨15, 0⟩ } },
  { src := ⟨13, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨13, 0⟩, line := 20, tgt := { art := ⟨13, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨13, 0⟩, line := 26, tgt := { art := ⟨13, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 8, tgt := { art := ⟨16, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨16, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨19, 0⟩, line := 8, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨18, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨21, 0⟩, line := 10, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨22, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 10, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨22, 0⟩, line := 10, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_L533551_0_resolve : allResolve L533551.act ok_L533551_0 = true := by decide +kernel

/-- References from L533551 to L533551 that provably fail, each with its fault. -/
def broken_L533551 : List (Ref × Fault) := [
  ({ src := ⟨19, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨17, 0⟩ } }, .noPoint)
]

theorem broken_L533551_fail : allFail L533551.act broken_L533551 = true := by decide +kernel

/-- References from L533551 to L457901 that resolve (chunk 0). -/
def ok_L457901_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 53, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 54, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 54, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 52, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 53, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 53, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨22, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L457901_0_resolve : allResolve L457901.act ok_L457901_0 = true := by decide +kernel

/-- References from L533551 to L511727 that resolve (chunk 0). -/
def ok_L511727_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L511727_0_resolve : allResolve L511727.act ok_L511727_0 = true := by decide +kernel

end UaLaw.Refs.L533551
