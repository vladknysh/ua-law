import UaLaw.Acts.L17591
import UaLaw.Acts.L440334

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про наркотичні засоби, психотропні речовини і прекурсори". -/
namespace UaLaw.Refs.L17591
open UaLaw

/-- References from L17591 to L17591 that resolve (chunk 0). -/
def ok_L17591_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 6, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨2, 0⟩, line := 6, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨2, 0⟩, line := 6, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨7, 0⟩, line := 6, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨21, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 6, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨26, 0⟩, line := 11, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L17591_0_resolve : allResolve L17591.act ok_L17591_0 = true := by decide +kernel

/-- References from L17591 to L440334 that resolve (chunk 0). -/
def ok_L440334_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 8, tgt := { art := ⟨11, 0⟩ } }
]

theorem ok_L440334_0_resolve : allResolve L440334.act ok_L440334_0 = true := by decide +kernel

end UaLaw.Refs.L17591
