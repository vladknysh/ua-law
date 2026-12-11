import UaLaw.Acts.L26722
import UaLaw.Acts.L55253

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про загальні засади подальшої експлуатації і зняття з експлуатації Чорнобильської АЕС та перетворення зруйнованого четвертого енергоблока цієї АЕС на екологічно безпечну систему". -/
namespace UaLaw.Refs.L26722
open UaLaw

/-- References from L26722 to L26722 that resolve (chunk 0). -/
def ok_L26722_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 13, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 24, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L26722_0_resolve : allResolve L26722.act ok_L26722_0 = true := by decide +kernel

/-- References from L26722 to L55253 that resolve (chunk 0). -/
def ok_L55253_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 14, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 14, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L55253_0_resolve : allResolve L55253.act ok_L55253_0 = true := by decide +kernel

end UaLaw.Refs.L26722
