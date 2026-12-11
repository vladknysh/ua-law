import UaLaw.Acts.L105564
import UaLaw.Acts.TsPK
import UaLaw.Acts.L433082

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про статус депутатів місцевих рад". -/
namespace UaLaw.Refs.L105564
open UaLaw

/-- References from L105564 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 13, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

/-- References from L105564 to L105564 that resolve (chunk 0). -/
def ok_L105564_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨24, 0⟩, line := 4, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 9, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 5, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨37, 0⟩, line := 7, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨38, 0⟩, line := 19, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨40, 0⟩, line := 15, tgt := { art := ⟨40, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨38, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨38, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨41, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨41, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨41, 0⟩, line := 23, tgt := { art := ⟨40, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 33, tgt := { art := ⟨41, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L105564_0_resolve : allResolve L105564.act ok_L105564_0 = true := by decide +kernel

/-- References from L105564 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨29, 1⟩, line := 6, tgt := { art := ⟨27, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

end UaLaw.Refs.L105564
