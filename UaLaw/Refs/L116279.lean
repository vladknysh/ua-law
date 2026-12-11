import UaLaw.Acts.L116279
import UaLaw.Acts.L21508

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про насіння і садивний матеріал". -/
namespace UaLaw.Refs.L116279
open UaLaw

/-- References from L116279 to L116279 that resolve (chunk 0). -/
def ok_L116279_0 : List Ref := [
  { src := ⟨12, 1⟩, line := 12, tgt := { art := ⟨12, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 2⟩, line := 17, tgt := { art := ⟨12, 2⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 2⟩, line := 17, tgt := { art := ⟨12, 2⟩, part := ⟨5, 0⟩ } },
  { src := ⟨18, 2⟩, line := 37, tgt := { art := ⟨18, 2⟩, part := ⟨14, 0⟩ } }
]

theorem ok_L116279_0_resolve : allResolve L116279.act ok_L116279_0 = true := by decide +kernel

/-- References from L116279 to L21508 that resolve (chunk 0). -/
def ok_L21508_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 7, tgt := { art := ⟨38, 0⟩ } }
]

theorem ok_L21508_0_resolve : allResolve L21508.act ok_L21508_0 = true := by decide +kernel

end UaLaw.Refs.L116279
