import UaLaw.Acts.L336744

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості передачі в оренду об'єктів у сферах теплопостачання, водопостачання та водовідведення, що перебувають у комунальній власності". -/
namespace UaLaw.Refs.L336744
open UaLaw

/-- References from L336744 to L336744 that resolve (chunk 0). -/
def ok_L336744_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 60, tgt := { art := ⟨7, 0⟩, part := ⟨16, 0⟩ } },
  { src := ⟨7, 0⟩, line := 63, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 68, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L336744_0_resolve : allResolve L336744.act ok_L336744_0 = true := by decide +kernel

end UaLaw.Refs.L336744
