import UaLaw.Acts.L105470

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про інноваційну діяльність". -/
namespace UaLaw.Refs.L105470
open UaLaw

/-- References from L105470 to L105470 that resolve (chunk 0). -/
def ok_L105470_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨19, 0⟩, line := 8, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨19, 0⟩, line := 10, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 11, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨19, 0⟩, line := 15, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨20, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨20, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩ } }
]

theorem ok_L105470_0_resolve : allResolve L105470.act ok_L105470_0 = true := by decide +kernel

end UaLaw.Refs.L105470
