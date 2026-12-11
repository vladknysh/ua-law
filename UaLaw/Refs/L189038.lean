import UaLaw.Acts.L189038

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості державного регулювання діяльності суб'єктів підприємницької діяльності, пов'язаної з реалізацією та експортом лісоматеріалів". -/
namespace UaLaw.Refs.L189038
open UaLaw

/-- References from L189038 to L189038 that resolve (chunk 0). -/
def ok_L189038_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨2, 1⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨2, 1⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨2, 1⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨2, 1⟩ } }
]

theorem ok_L189038_0_resolve : allResolve L189038.act ok_L189038_0 = true := by decide +kernel

end UaLaw.Refs.L189038
