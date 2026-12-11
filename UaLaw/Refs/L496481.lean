import UaLaw.Acts.L496481
import UaLaw.Acts.L214141
import UaLaw.Acts.L467435

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про заходи, спрямовані на погашення заборгованості, що утворилася на оптовому ринку електричної енергії". -/
namespace UaLaw.Refs.L496481
open UaLaw

/-- References from L496481 to L496481 that resolve (chunk 0). -/
def ok_L496481_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 14, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L496481_0_resolve : allResolve L496481.act ok_L496481_0 = true := by decide +kernel

/-- References from L496481 to L214141 that resolve (chunk 0). -/
def ok_L214141_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 10, tgt := { art := ⟨11, 1⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L214141_0_resolve : allResolve L214141.act ok_L214141_0 = true := by decide +kernel

/-- References from L496481 to L467435 that resolve (chunk 0). -/
def ok_L467435_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L467435_0_resolve : allResolve L467435.act ok_L467435_0 = true := by decide +kernel

end UaLaw.Refs.L496481
