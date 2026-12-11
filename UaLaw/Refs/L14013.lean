import UaLaw.Acts.L14013

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про режим іноземного інвестування". -/
namespace UaLaw.Refs.L14013
open UaLaw

/-- References from L14013 to L14013 that resolve (chunk 0). -/
def ok_L14013_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 3, tgt := { art := ⟨23, 0⟩ } }
]

theorem ok_L14013_0_resolve : allResolve L14013.act ok_L14013_0 = true := by decide +kernel

end UaLaw.Refs.L14013
