import UaLaw.Acts.L138115

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про свободу пересування та вільний вибір місця проживання в Україні". -/
namespace UaLaw.Refs.L138115
open UaLaw

/-- References from L138115 to L138115 that resolve (chunk 0). -/
def ok_L138115_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L138115_0_resolve : allResolve L138115.act ok_L138115_0 = true := by decide +kernel

end UaLaw.Refs.L138115
