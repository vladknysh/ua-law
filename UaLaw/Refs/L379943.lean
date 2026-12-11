import UaLaw.Acts.L379943
import UaLaw.Acts.L488839
import UaLaw.Acts.L20918
import UaLaw.Acts.L57668

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про морські порти України". -/
namespace UaLaw.Refs.L379943
open UaLaw

/-- References from L379943 to L379943 that resolve (chunk 0). -/
def ok_L379943_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 17, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 6, tgt := { art := ⟨23, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨25, 0⟩, line := 7, tgt := { art := ⟨25, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨79, 0⟩, line := 72, tgt := { art := ⟨27, 0⟩ } }
]

theorem ok_L379943_0_resolve : allResolve L379943.act ok_L379943_0 = true := by decide +kernel

/-- References from L379943 to L488839 that resolve (chunk 0). -/
def ok_L488839_0 : List Ref := [
  { src := ⟨23, 0⟩, line := 4, tgt := { art := ⟨25, 0⟩ } }
]

theorem ok_L488839_0_resolve : allResolve L488839.act ok_L488839_0 = true := by decide +kernel

/-- References from L379943 to L20918 that resolve (chunk 0). -/
def ok_L20918_0 : List Ref := [
  { src := ⟨79, 0⟩, line := 56, tgt := { art := ⟨40, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L20918_0_resolve : allResolve L20918.act ok_L20918_0 = true := by decide +kernel

/-- References from L379943 to L57668 that resolve (chunk 0). -/
def ok_L57668_0 : List Ref := [
  { src := ⟨79, 0⟩, line := 63, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L57668_0_resolve : allResolve L57668.act ok_L57668_0 = true := by decide +kernel

end UaLaw.Refs.L379943
