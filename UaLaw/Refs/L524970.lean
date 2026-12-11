import UaLaw.Acts.L524970
import UaLaw.Acts.L129651

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про одноразову грошову допомогу за шкоду життю та здоров'ю, завдану працівникам об'єктів критичної інфраструктури, державним службовцям, посадовим особам місцевого самоврядування внаслідок військової агресії Російської Федерації проти України". -/
namespace UaLaw.Refs.L524970
open UaLaw

/-- References from L524970 to L524970 that resolve (chunk 0). -/
def ok_L524970_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 16, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 19, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨1, 0⟩, line := 19, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨1, 0⟩, line := 21, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 22, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 23, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨3, 0⟩, line := 13, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 17, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L524970_0_resolve : allResolve L524970.act ok_L524970_0 = true := by decide +kernel

/-- References from L524970 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 13, tgt := { art := ⟨36, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

end UaLaw.Refs.L524970
