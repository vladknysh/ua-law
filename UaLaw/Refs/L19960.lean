import UaLaw.Acts.L19960
import UaLaw.Acts.L20722

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про судову експертизу". -/
namespace UaLaw.Refs.L19960
open UaLaw

/-- References from L19960 to L19960 that resolve (chunk 0). -/
def ok_L19960_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 28, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 38, tgt := { art := ⟨14, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨16, 1⟩, line := 12, tgt := { art := ⟨16, 1⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 1⟩, line := 13, tgt := { art := ⟨16, 1⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 1⟩, line := 14, tgt := { art := ⟨16, 1⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨16, 1⟩, line := 15, tgt := { art := ⟨16, 1⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨16, 1⟩, line := 16, tgt := { art := ⟨16, 1⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨16, 1⟩, line := 17, tgt := { art := ⟨16, 1⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨16, 2⟩, line := 9, tgt := { art := ⟨16, 2⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L19960_0_resolve : allResolve L19960.act ok_L19960_0 = true := by decide +kernel

/-- References from L19960 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

end UaLaw.Refs.L19960
