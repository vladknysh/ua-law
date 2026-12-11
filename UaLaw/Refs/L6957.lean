import UaLaw.Acts.L6957
import UaLaw.Acts.L22817

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про охорону прав на компонування напівпровідникових виробів". -/
namespace UaLaw.Refs.L6957
open UaLaw

/-- References from L6957 to L6957 that resolve (chunk 0). -/
def ok_L6957_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 1⟩, line := 13, tgt := { art := ⟨7, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨11, 0⟩, line := 23, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 25, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨11, 0⟩, line := 29, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 31, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 32, tgt := { art := ⟨9, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨11, 0⟩, line := 33, tgt := { art := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 33, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨11, 0⟩, line := 35, tgt := { art := ⟨11, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨15, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨17, 0⟩, line := 21, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 21, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨24, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨25, 1⟩, line := 4, tgt := { art := ⟨25, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L6957_0_resolve : allResolve L6957.act ok_L6957_0 = true := by decide +kernel

/-- References from L6957 to L22817 that resolve (chunk 0). -/
def ok_L22817_0 : List Ref := [
  { src := ⟨7, 1⟩, line := 3, tgt := { art := ⟨43, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 1⟩, line := 8, tgt := { art := ⟨43, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 1⟩, line := 9, tgt := { art := ⟨43, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 1⟩, line := 10, tgt := { art := ⟨43, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 1⟩, line := 11, tgt := { art := ⟨43, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 1⟩, line := 13, tgt := { art := ⟨43, 2⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L22817_0_resolve : allResolve L22817.act ok_L22817_0 = true := by decide +kernel

end UaLaw.Refs.L6957
