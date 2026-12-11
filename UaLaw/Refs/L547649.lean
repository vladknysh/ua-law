import UaLaw.Acts.L547649
import UaLaw.Acts.L525291

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про засади державної політики національної пам'яті Українського народу". -/
namespace UaLaw.Refs.L547649
open UaLaw

/-- References from L547649 to L547649 that resolve (chunk 0). -/
def ok_L547649_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨15, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨15, 0⟩, line := 24, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨15, 0⟩, line := 31, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨15, 0⟩, line := 38, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨15, 0⟩, line := 61, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 17, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 25, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨18, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨19, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L547649_0_resolve : allResolve L547649.act ok_L547649_0 = true := by decide +kernel

/-- References from L547649 to L525291 that resolve (chunk 0). -/
def ok_L525291_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 29, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L525291_0_resolve : allResolve L525291.act ok_L525291_0 = true := by decide +kernel

end UaLaw.Refs.L547649
