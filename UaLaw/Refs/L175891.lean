import UaLaw.Acts.L175891
import UaLaw.Acts.L525291

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про географічні назви". -/
namespace UaLaw.Refs.L175891
open UaLaw

/-- References from L175891 to L525291 that resolve (chunk 0). -/
def ok_L525291_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 31, tgt := { art := ⟨8, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨5, 0⟩, line := 31, tgt := { art := ⟨8, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨8, 0⟩, line := 11, tgt := { art := ⟨8, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨8, 0⟩, line := 11, tgt := { art := ⟨8, 0⟩, point := some ⟨13, 0⟩ } }
]

theorem ok_L525291_0_resolve : allResolve L525291.act ok_L525291_0 = true := by decide +kernel

/-- References from L175891 to L175891 that resolve (chunk 0). -/
def ok_L175891_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 33, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L175891_0_resolve : allResolve L175891.act ok_L175891_0 = true := by decide +kernel

end UaLaw.Refs.L175891
