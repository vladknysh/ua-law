import UaLaw.Acts.L442253
import UaLaw.Acts.L453145

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про запровадження нових інвестиційних можливостей, гарантування прав та законних інтересів суб'єктів підприємницької діяльності для проведення масштабної енергомодернізації". -/
namespace UaLaw.Refs.L442253
open UaLaw

/-- References from L442253 to L453145 that resolve (chunk 0). -/
def ok_L453145_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨20, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨28, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨29, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨3, 0⟩, line := 28, tgt := { art := ⟨21, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 28, tgt := { art := ⟨21, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 28, tgt := { art := ⟨21, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨3, 0⟩, line := 28, tgt := { art := ⟨21, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨3, 0⟩, line := 30, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 33, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨5, 0⟩, line := 22, tgt := { art := ⟨41, 0⟩, part := ⟨5, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 22, tgt := { art := ⟨41, 0⟩, part := ⟨5, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 22, tgt := { art := ⟨41, 0⟩, part := ⟨5, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨32, 0⟩ } }
]

theorem ok_L453145_0_resolve : allResolve L453145.act ok_L453145_0 = true := by decide +kernel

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
