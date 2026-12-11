import UaLaw.Acts.L445863
import UaLaw.Acts.TsPK
import UaLaw.Acts.L343023

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Рахункову палату". -/
namespace UaLaw.Refs.L445863
open UaLaw

/-- References from L445863 to L445863 that resolve (chunk 0). -/
def ok_L445863_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 42, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 21, tgt := { art := ⟨20, 1⟩ } },
  { src := ⟨20, 1⟩, line := 6, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨20, 1⟩, line := 6, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨20, 1⟩, line := 6, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨25, 0⟩, line := 31, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L445863_0_resolve : allResolve L445863.act ok_L445863_0 = true := by decide +kernel

/-- References from L445863 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 39, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

/-- References from L445863 to L343023 that resolve (chunk 0). -/
def ok_L343023_0 : List Ref := [
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L343023_0_resolve : allResolve L343023.act ok_L343023_0 = true := by decide +kernel

end UaLaw.Refs.L445863
