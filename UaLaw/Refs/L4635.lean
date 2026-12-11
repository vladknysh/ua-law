import UaLaw.Acts.L4635
import UaLaw.Acts.L23344

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про передачу об'єктів права державної та комунальної власності". -/
namespace UaLaw.Refs.L4635
open UaLaw

/-- References from L4635 to L23344 that resolve (chunk 0). -/
def ok_L23344_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 13, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 13, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L23344_0_resolve : allResolve L23344.act ok_L23344_0 = true := by decide +kernel

/-- References from L4635 to L4635 that resolve (chunk 0). -/
def ok_L4635_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 20, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 51, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨4, 1⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 27, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 44, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨7, 1⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L4635_0_resolve : allResolve L4635.act ok_L4635_0 = true := by decide +kernel

end UaLaw.Refs.L4635
