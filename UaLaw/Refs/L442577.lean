import UaLaw.Acts.L442577

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про правовий статус та вшанування пам'яті борців за незалежність України у XX столітті". -/
namespace UaLaw.Refs.L442577
open UaLaw

/-- References from L442577 to L442577 that resolve (chunk 0). -/
def ok_L442577_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L442577_0_resolve : allResolve L442577.act ok_L442577_0 = true := by decide +kernel

end UaLaw.Refs.L442577
