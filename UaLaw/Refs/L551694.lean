import UaLaw.Acts.L551694
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про академічну доброчесність". -/
namespace UaLaw.Refs.L551694
open UaLaw

/-- References from L551694 to L551694 that resolve (chunk 0). -/
def ok_L551694_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 26, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨25, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨36, 0⟩, line := 18, tgt := { art := ⟨36, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨37, 0⟩, line := 6, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨38, 0⟩, line := 4, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨38, 0⟩, line := 5, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨39, 0⟩, line := 9, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨40, 0⟩, line := 9, tgt := { art := ⟨40, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨40, 0⟩, line := 9, tgt := { art := ⟨40, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L551694_0_resolve : allResolve L551694.act ok_L551694_0 = true := by decide +kernel

/-- References from L551694 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨23, 0⟩, line := 5, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨24, 0⟩, line := 6, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨25, 0⟩, line := 7, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨40, 0⟩, line := 26, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

end UaLaw.Refs.L551694
