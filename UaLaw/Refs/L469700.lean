import UaLaw.Acts.L469700
import UaLaw.Acts.L20722

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про освіту". -/
namespace UaLaw.Refs.L469700
open UaLaw

/-- References from L469700 to L469700 that resolve (chunk 0). -/
def ok_L469700_0 : List Ref := [
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨70, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨30, 0⟩, line := 35, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨30, 0⟩, line := 35, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨31, 0⟩, line := 12, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 13, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 15, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨57, 1⟩, line := 7, tgt := { art := ⟨57, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨57, 1⟩, line := 11, tgt := { art := ⟨57, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨57, 1⟩, line := 11, tgt := { art := ⟨57, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨59, 0⟩, line := 6, tgt := { art := ⟨59, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨70, 0⟩, line := 5, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨80, 0⟩, line := 18, tgt := { art := ⟨81, 0⟩ } }
]

theorem ok_L469700_0_resolve : allResolve L469700.act ok_L469700_0 = true := by decide +kernel

/-- References from L469700 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨56, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨56, 0⟩, line := 6, tgt := { art := ⟨10, 1⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

end UaLaw.Refs.L469700
