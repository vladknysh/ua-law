import UaLaw.Acts.L296461
import UaLaw.Acts.L105470

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про наукові парки". -/
namespace UaLaw.Refs.L296461
open UaLaw

/-- References from L296461 to L296461 that resolve (chunk 0). -/
def ok_L296461_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨15, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨16, 0⟩, line := 5, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 9, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 11, tgt := { art := ⟨17, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 11, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 12, tgt := { art := ⟨17, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨17, 0⟩, line := 13, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 13, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 13, tgt := { art := ⟨17, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 13, tgt := { art := ⟨17, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 13, tgt := { art := ⟨17, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨17, 0⟩, line := 13, tgt := { art := ⟨17, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨20, 0⟩, line := 8, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨20, 0⟩, line := 10, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨20, 0⟩, line := 13, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L296461_0_resolve : allResolve L296461.act ok_L296461_0 = true := by decide +kernel

/-- References from L296461 to L105470 that resolve (chunk 0). -/
def ok_L105470_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L105470_0_resolve : allResolve L105470.act ok_L105470_0 = true := by decide +kernel

end UaLaw.Refs.L296461
