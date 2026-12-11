import UaLaw.Acts.L546901
import UaLaw.Acts.L513542

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про факторинг". -/
namespace UaLaw.Refs.L546901
open UaLaw

/-- References from L546901 to L546901 that resolve (chunk 0). -/
def ok_L546901_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 18, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨7, 0⟩, line := 14, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 22, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 24, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 35, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 20, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 5, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 8, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨19, 0⟩, line := 8, tgt := { art := ⟨19, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨21, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨22, 0⟩, line := 7, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨23, 0⟩, line := 6, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 5, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 7, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 7, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L546901_0_resolve : allResolve L546901.act ok_L546901_0 = true := by decide +kernel

/-- References from L546901 to L513542 that resolve (chunk 0). -/
def ok_L513542_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L513542_0_resolve : allResolve L513542.act ok_L513542_0 = true := by decide +kernel

end UaLaw.Refs.L546901
