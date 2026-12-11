import UaLaw.Acts.L515110

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про встановлення винагороди за добровільно передану Збройним Силам України придатну для застосування бойову техніку держави-агресора". -/
namespace UaLaw.Refs.L515110
open UaLaw

/-- References from L515110 to L515110 that resolve (chunk 0). -/
def ok_L515110_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L515110_0_resolve : allResolve L515110.act ok_L515110_0 = true := by decide +kernel

end UaLaw.Refs.L515110
