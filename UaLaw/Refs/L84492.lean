import UaLaw.Acts.L84492
import UaLaw.Acts.L363592
import UaLaw.Acts.L78246

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про імміграцію". -/
namespace UaLaw.Refs.L84492
open UaLaw

/-- References from L84492 to L84492 that resolve (chunk 0). -/
def ok_L84492_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨4, 1⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 16, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨9, 0⟩, line := 16, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 2⟩ } },
  { src := ⟨9, 0⟩, line := 16, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 3⟩ } },
  { src := ⟨9, 0⟩, line := 21, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 28, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 28, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨9, 0⟩, line := 28, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 2⟩ } },
  { src := ⟨9, 0⟩, line := 28, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 3⟩ } },
  { src := ⟨9, 0⟩, line := 28, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 28, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 31, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 33, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 35, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 37, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 39, tgt := { art := ⟨4, 1⟩ } },
  { src := ⟨9, 0⟩, line := 41, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 45, tgt := { art := ⟨4, 1⟩ } },
  { src := ⟨9, 0⟩, line := 49, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 51, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨9, 0⟩, line := 53, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨9, 0⟩, line := 55, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 57, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 59, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 61, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 63, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 65, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨9, 0⟩, line := 67, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨9, 0⟩, line := 69, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 2⟩ } },
  { src := ⟨9, 0⟩, line := 71, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 3⟩ } },
  { src := ⟨9, 0⟩, line := 73, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 73, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨9, 0⟩, line := 73, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 2⟩ } },
  { src := ⟨9, 0⟩, line := 73, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 3⟩ } },
  { src := ⟨9, 0⟩, line := 73, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 73, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 87, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 87, tgt := { art := ⟨9, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 87, tgt := { art := ⟨9, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 11, tgt := { art := ⟨4, 1⟩ } },
  { src := ⟨10, 0⟩, line := 22, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 22, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨12, 1⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨12, 1⟩, line := 5, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L84492_0_resolve : allResolve L84492.act ok_L84492_0 = true := by decide +kernel

/-- References from L84492 to L363592 that resolve (chunk 0). -/
def ok_L363592_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, part := ⟨15, 0⟩ } },
  { src := ⟨12, 0⟩, line := 8, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 8, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L363592_0_resolve : allResolve L363592.act ok_L363592_0 = true := by decide +kernel

/-- References from L84492 to L78246 that resolve (chunk 0). -/
def ok_L78246_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 57, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L78246_0_resolve : allResolve L78246.act ok_L78246_0 = true := by decide +kernel

end UaLaw.Refs.L84492
