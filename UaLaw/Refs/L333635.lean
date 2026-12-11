import UaLaw.Acts.L333635

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про скорочення заборгованості перед Пенсійним фондом України підприємств, які мають стратегічне значення, та вугледобувних підприємств і відновлення пенсійних прав їх працівників". -/
namespace UaLaw.Refs.L333635
open UaLaw

/-- References from L333635 to L333635 that resolve (chunk 0). -/
def ok_L333635_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L333635_0_resolve : allResolve L333635.act ok_L333635_0 = true := by decide +kernel

end UaLaw.Refs.L333635
