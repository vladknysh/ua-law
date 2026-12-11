import UaLaw.Acts.L19992

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про міжнародний комерційний арбітраж". -/
namespace UaLaw.Refs.L19992
open UaLaw

/-- References from L19992 to L19992 that resolve (chunk 0). -/
def ok_L19992_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨35, 0⟩ } },
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨1, 0⟩, line := 13, tgt := { art := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 15, tgt := { art := ⟨11, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 15, tgt := { art := ⟨11, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 5, tgt := { art := ⟨16, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨31, 0⟩, line := 6, tgt := { art := ⟨31, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨32, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨33, 0⟩, line := 7, tgt := { art := ⟨33, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 9, tgt := { art := ⟨33, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨34, 0⟩, line := 3, tgt := { art := ⟨34, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 3, tgt := { art := ⟨34, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨36, 0⟩, line := 13, tgt := { art := ⟨36, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L19992_0_resolve : allResolve L19992.act ok_L19992_0 = true := by decide +kernel

end UaLaw.Refs.L19992
