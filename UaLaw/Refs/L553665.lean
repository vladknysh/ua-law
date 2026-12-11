import UaLaw.Acts.L553665
import UaLaw.Acts.L343023
import UaLaw.Acts.L22308
import UaLaw.Acts.L451439

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основні засади державного нагляду (контролю)". -/
namespace UaLaw.Refs.L553665
open UaLaw

/-- References from L553665 to L553665 that resolve (chunk 0). -/
def ok_L553665_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 18, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨1, 0⟩, line := 18, tgt := { art := ⟨4, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 36, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 43, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 45, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 46, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 20, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 21, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 21, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 26, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 23, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 24, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 24, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 24, tgt := { art := ⟨8, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 27, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 15, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨11, 0⟩, line := 15, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨20, 0⟩, line := 14, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨20, 0⟩, line := 23, tgt := { art := ⟨6, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨20, 0⟩, line := 23, tgt := { art := ⟨7, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨20, 0⟩, line := 24, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨24, 0⟩, line := 47, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L553665_0_resolve : allResolve L553665.act ok_L553665_0 = true := by decide +kernel

/-- References from L553665 to L343023 that resolve (chunk 0). -/
def ok_L343023_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 28, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 33, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L343023_0_resolve : allResolve L343023.act ok_L343023_0 = true := by decide +kernel

/-- References from L553665 to L22308 that resolve (chunk 0). -/
def ok_L22308_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 33, tgt := { art := ⟨21, 0⟩ } }
]

theorem ok_L22308_0_resolve : allResolve L22308.act ok_L22308_0 = true := by decide +kernel

/-- References from L553665 to L451439 that resolve (chunk 0). -/
def ok_L451439_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 9, tgt := { art := ⟨66, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L451439_0_resolve : allResolve L451439.act ok_L451439_0 = true := by decide +kernel

end UaLaw.Refs.L553665
