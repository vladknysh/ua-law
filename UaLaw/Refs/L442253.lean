import UaLaw.Acts.L442253

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про запровадження нових інвестиційних можливостей, гарантування прав та законних інтересів суб'єктів підприємницької діяльності для проведення масштабної енергомодернізації". -/
namespace UaLaw.Refs.L442253
open UaLaw

/-- References from L442253 to L442253 that resolve (chunk 0). -/
def ok_L442253_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨3, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨3, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨3, 0⟩, line := 38, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨3, 1⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L442253_0_resolve : allResolve L442253.act ok_L442253_0 = true := by decide +kernel

end UaLaw.Refs.L442253
