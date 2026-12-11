import UaLaw.Acts.L6282

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про тимчасове виконання обов'язків посадових осіб, яких призначає на посаду за згодою Верховної Ради України Президент України або Верховна Рада України за поданням Президента України". -/
namespace UaLaw.Refs.L6282
open UaLaw

/-- References from L6282 to L6282 that resolve (chunk 0). -/
def ok_L6282_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L6282_0_resolve : allResolve L6282.act ok_L6282_0 = true := by decide +kernel

end UaLaw.Refs.L6282
