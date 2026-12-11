import UaLaw.Acts.L527560
import UaLaw.Acts.L151999

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про зупинення у відносинах України з Російською Федерацією та Республікою Білорусь дії Угоди про співробітництво в галузі трудової міграції та соціального захисту трудящих-мігрантів та Протоколу про внесення змін і доповнень до Угоди про співробітництво в галузі трудової міграції та соціального захисту трудящих-мігрантів від 15 квітня 1994 року". -/
namespace UaLaw.Refs.L527560
open UaLaw

/-- References from L527560 to L151999 that resolve (chunk 0). -/
def ok_L151999_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 6, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L151999_0_resolve : allResolve L151999.act ok_L151999_0 = true := by decide +kernel

end UaLaw.Refs.L527560
