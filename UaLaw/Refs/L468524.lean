import UaLaw.Acts.L468524
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Конституційний Суд України". -/
namespace UaLaw.Refs.L468524
open UaLaw

/-- References from L468524 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 8, tgt := { art := ⟨111, 0⟩ } },
  { src := ⟨7, 0⟩, line := 8, tgt := { art := ⟨151, 0⟩ } },
  { src := ⟨7, 0⟩, line := 11, tgt := { art := ⟨137, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨85, 0⟩, part := ⟨1, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨137, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 5⟩, line := 3, tgt := { art := ⟨149, 1⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨149, 1⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨149, 1⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨149, 1⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨149, 1⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨35, 0⟩, line := 9, tgt := { art := ⟨111, 0⟩ } },
  { src := ⟨35, 0⟩, line := 9, tgt := { art := ⟨151, 0⟩ } },
  { src := ⟨54, 0⟩, line := 6, tgt := { art := ⟨151, 0⟩ } },
  { src := ⟨54, 0⟩, line := 7, tgt := { art := ⟨151, 0⟩ } },
  { src := ⟨75, 0⟩, line := 7, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L468524 to L468524 that resolve (chunk 0). -/
def ok_L468524_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨10, 2⟩, line := 31, tgt := { art := ⟨10, 11⟩ } },
  { src := ⟨10, 2⟩, line := 33, tgt := { art := ⟨10, 3⟩ } },
  { src := ⟨10, 2⟩, line := 34, tgt := { art := ⟨10, 4⟩ } },
  { src := ⟨10, 2⟩, line := 48, tgt := { art := ⟨10, 12⟩ } },
  { src := ⟨10, 2⟩, line := 78, tgt := { art := ⟨10, 8⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 2⟩, line := 79, tgt := { art := ⟨10, 8⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 5⟩, line := 19, tgt := { art := ⟨10, 5⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 6⟩, line := 3, tgt := { art := ⟨10, 5⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 6⟩, line := 6, tgt := { art := ⟨10, 5⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 12⟩, line := 3, tgt := { art := ⟨10, 2⟩ } },
  { src := ⟨10, 12⟩, line := 5, tgt := { art := ⟨10, 2⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨34, 0⟩, line := 4, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨39, 0⟩, line := 9, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨44, 0⟩, line := 8, tgt := { art := ⟨88, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨54, 0⟩, line := 4, tgt := { art := ⟨53, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨54, 0⟩, line := 4, tgt := { art := ⟨53, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨54, 0⟩, line := 4, tgt := { art := ⟨53, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨54, 0⟩, line := 5, tgt := { art := ⟨53, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨54, 0⟩, line := 5, tgt := { art := ⟨53, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨54, 0⟩, line := 5, tgt := { art := ⟨53, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨54, 0⟩, line := 6, tgt := { art := ⟨53, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨54, 0⟩, line := 7, tgt := { art := ⟨53, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨54, 0⟩, line := 7, tgt := { art := ⟨53, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨59, 0⟩, line := 13, tgt := { art := ⟨68, 0⟩ } },
  { src := ⟨62, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨63, 0⟩, line := 8, tgt := { art := ⟨62, 0⟩ } },
  { src := ⟨77, 0⟩, line := 3, tgt := { art := ⟨55, 0⟩ } },
  { src := ⟨77, 0⟩, line := 3, tgt := { art := ⟨56, 0⟩ } },
  { src := ⟨77, 0⟩, line := 6, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨87, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } }
]

theorem ok_L468524_0_resolve : allResolve L468524.act ok_L468524_0 = true := by decide +kernel

end UaLaw.Refs.L468524
