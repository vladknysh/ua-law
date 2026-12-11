import UaLaw.Acts.L515880
import UaLaw.Acts.L514112

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про затвердження Указу Президента України "Про рішення Ради національної безпеки і оборони України від 11 травня 2022 року "Про примусове вилучення в Україні об'єктів права власності Російської Федерації та її резидентів"". -/
namespace UaLaw.Refs.L515880
open UaLaw

/-- References from L515880 to L514112 that resolve (chunk 0). -/
def ok_L514112_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L514112_0_resolve : allResolve L514112.act ok_L514112_0 = true := by decide +kernel

end UaLaw.Refs.L515880
