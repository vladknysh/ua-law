import UaLaw.Acts.L11440
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про відпустки". -/
namespace UaLaw.Refs.L11440
open UaLaw

/-- References from L11440 to L11440 that resolve (chunk 0). -/
def ok_L11440_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨4, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨4, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨4, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨4, 0⟩, line := 9, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨16, 1⟩ } },
  { src := ⟨4, 0⟩, line := 14, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨4, 0⟩, line := 15, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨4, 0⟩, line := 16, tgt := { art := ⟨18, 1⟩ } },
  { src := ⟨4, 0⟩, line := 18, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨4, 0⟩, line := 20, tgt := { art := ⟨19, 1⟩ } },
  { src := ⟨4, 0⟩, line := 22, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨4, 0⟩, line := 22, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨9, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 19, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨10, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 16, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 19, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨18, 0⟩, line := 9, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 1⟩, line := 9, tgt := { art := ⟨19, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 1⟩, line := 10, tgt := { art := ⟨19, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 1⟩, line := 11, tgt := { art := ⟨19, 1⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨19, 1⟩, line := 11, tgt := { art := ⟨19, 1⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨19, 1⟩, line := 11, tgt := { art := ⟨19, 1⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨20, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨20, 0⟩, line := 13, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨20, 0⟩, line := 13, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨18, 1⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨19, 1⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 10, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 8, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 8, tgt := { art := ⟨26, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 8, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L11440_0_resolve : allResolve L11440.act ok_L11440_0 = true := by decide +kernel

/-- References from L11440 to L11440 that provably fail, each with its fault. -/
def broken_L11440 : List (Ref × Fault) := [
  ({ src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨15, 1⟩ } }, .articleRepealed)
]

theorem broken_L11440_fail : allFail L11440.act broken_L11440 = true := by decide +kernel

/-- References from L11440 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨73, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

end UaLaw.Refs.L11440
