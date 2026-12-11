import UaLaw.Acts.L20592
import UaLaw.Acts.L77675
import UaLaw.Acts.L343023
import UaLaw.Acts.L451439
import UaLaw.Acts.L20402

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Антимонопольний комітет України". -/
namespace UaLaw.Refs.L20592
open UaLaw

/-- References from L20592 to L77675 that resolve (chunk 0). -/
def ok_L77675_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L77675_0_resolve : allResolve L77675.act ok_L77675_0 = true := by decide +kernel

/-- References from L20592 to L20592 that resolve (chunk 0). -/
def ok_L20592_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨7, 0⟩, line := 47, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 47, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨7, 0⟩, line := 47, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨7, 0⟩, line := 47, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨7, 0⟩, line := 64, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨7, 0⟩, line := 64, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨7, 0⟩, line := 64, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨7, 0⟩, line := 64, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨7, 0⟩, line := 64, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 18, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 23, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 19, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 19, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 19, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 19, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨17, 0⟩, line := 17, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 17, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 17, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 17, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨17, 0⟩, line := 28, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 28, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨22, 1⟩, line := 20, tgt := { art := ⟨22, 1⟩, part := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨22, 1⟩, line := 20, tgt := { art := ⟨22, 1⟩, part := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨22, 1⟩, line := 20, tgt := { art := ⟨22, 1⟩, part := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨22, 1⟩, line := 20, tgt := { art := ⟨22, 1⟩, part := ⟨6, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨29, 1⟩, line := 7, tgt := { art := ⟨27, 0⟩ } }
]

theorem ok_L20592_0_resolve : allResolve L20592.act ok_L20592_0 = true := by decide +kernel

/-- References from L20592 to L343023 that resolve (chunk 0). -/
def ok_L343023_0 : List Ref := [
  { src := ⟨22, 1⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L343023_0_resolve : allResolve L343023.act ok_L343023_0 = true := by decide +kernel

/-- References from L20592 to L451439 that resolve (chunk 0). -/
def ok_L451439_0 : List Ref := [
  { src := ⟨27, 0⟩, line := 36, tgt := { art := ⟨46, 0⟩ } }
]

theorem ok_L451439_0_resolve : allResolve L451439.act ok_L451439_0 = true := by decide +kernel

/-- References from L20592 to L20402 that resolve (chunk 0). -/
def ok_L20402_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L20402_0_resolve : allResolve L20402.act ok_L20402_0 = true := by decide +kernel

end UaLaw.Refs.L20592
