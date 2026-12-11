import UaLaw.Acts.L462169
import UaLaw.Acts.L432363
import UaLaw.Acts.L467435
import UaLaw.Acts.L442237

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Національну комісію, що здійснює державне регулювання у сферах енергетики та комунальних послуг". -/
namespace UaLaw.Refs.L462169
open UaLaw

/-- References from L462169 to L462169 that resolve (chunk 0). -/
def ok_L462169_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 15, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨8, 0⟩, line := 77, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨12, 0⟩, line := 18, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 10, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 1⟩, line := 16, tgt := { art := ⟨20, 2⟩ } },
  { src := ⟨22, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨22, 0⟩, line := 25, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L462169_0_resolve : allResolve L462169.act ok_L462169_0 = true := by decide +kernel

/-- References from L462169 to L432363 that resolve (chunk 0). -/
def ok_L432363_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L432363_0_resolve : allResolve L432363.act ok_L432363_0 = true := by decide +kernel

/-- References from L462169 to L467435 that resolve (chunk 0). -/
def ok_L467435_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 21, tgt := { art := ⟨77, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 1⟩ } },
  { src := ⟨22, 0⟩, line := 21, tgt := { art := ⟨77, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 2⟩ } },
  { src := ⟨22, 0⟩, line := 21, tgt := { art := ⟨77, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 3⟩ } }
]

theorem ok_L467435_0_resolve : allResolve L467435.act ok_L467435_0 = true := by decide +kernel

/-- References from L462169 to L442237 that resolve (chunk 0). -/
def ok_L442237_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 21, tgt := { art := ⟨59, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 1⟩ } },
  { src := ⟨22, 0⟩, line := 21, tgt := { art := ⟨59, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 2⟩ } },
  { src := ⟨22, 0⟩, line := 21, tgt := { art := ⟨59, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 3⟩ } }
]

theorem ok_L442237_0_resolve : allResolve L442237.act ok_L442237_0 = true := by decide +kernel

end UaLaw.Refs.L462169
