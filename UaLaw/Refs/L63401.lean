import UaLaw.Acts.L63401
import UaLaw.Acts.L129651
import UaLaw.Acts.L22774

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про пенсії за особливі заслуги перед Україною". -/
namespace UaLaw.Refs.L63401
open UaLaw

/-- References from L63401 to L63401 that resolve (chunk 0). -/
def ok_L63401_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L63401_0_resolve : allResolve L63401.act ok_L63401_0 = true := by decide +kernel

/-- References from L63401 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨42, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨36, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

/-- References from L63401 to L22774 that resolve (chunk 0). -/
def ok_L22774_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨30, 0⟩ } }
]

theorem ok_L22774_0_resolve : allResolve L22774.act ok_L22774_0 = true := by decide +kernel

end UaLaw.Refs.L63401
