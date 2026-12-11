import UaLaw.Acts.L8999
import UaLaw.Acts.L23134
import UaLaw.Acts.L129651

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про збір на обов'язкове державне пенсійне страхування". -/
namespace UaLaw.Refs.L8999
open UaLaw

/-- References from L8999 to L8999 that resolve (chunk 0). -/
def ok_L8999_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 38, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 14, tgt := { art := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨2, 0⟩, line := 17, tgt := { art := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨2, 0⟩, line := 19, tgt := { art := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 7, tgt := { art := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 22, tgt := { art := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨4, 0⟩, line := 22, tgt := { art := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨4, 0⟩, line := 28, tgt := { art := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨4, 0⟩, line := 28, tgt := { art := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨4, 0⟩, line := 30, tgt := { art := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨4, 0⟩, line := 30, tgt := { art := ⟨2, 0⟩, point := some ⟨9, 0⟩ } }
]

theorem ok_L8999_0_resolve : allResolve L8999.act ok_L8999_0 = true := by decide +kernel

/-- References from L8999 to L8999 that provably fail, each with its fault. -/
def broken_L8999 : List (Ref × Fault) := [
  ({ src := ⟨4, 0⟩, line := 19, tgt := { art := ⟨1, 0⟩, point := some ⟨5, 1⟩ } }, .noPoint),
  ({ src := ⟨4, 0⟩, line := 19, tgt := { art := ⟨2, 0⟩, point := some ⟨41, 0⟩ } }, .noPoint)
]

theorem broken_L8999_fail : allFail L8999.act broken_L8999 = true := by decide +kernel

/-- References from L8999 to L23134 that resolve (chunk 0). -/
def ok_L23134_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L23134_0_resolve : allResolve L23134.act ok_L23134_0 = true := by decide +kernel

/-- References from L8999 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨114, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨114, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨114, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨114, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨114, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨114, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨114, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨26, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

end UaLaw.Refs.L8999
