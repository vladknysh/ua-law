import UaLaw.Acts.L307636
import UaLaw.Acts.L20242
import UaLaw.Acts.TsK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про прикордонний контроль". -/
namespace UaLaw.Refs.L307636
open UaLaw

/-- References from L307636 to L307636 that resolve (chunk 0). -/
def ok_L307636_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨5, 0⟩, line := 9, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 11, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 12, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨21, 0⟩, line := 6, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨21, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨21, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨23, 0⟩, line := 9, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 17, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨23, 0⟩, line := 17, tgt := { art := ⟨7, 1⟩ } },
  { src := ⟨23, 0⟩, line := 17, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨23, 0⟩, line := 17, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨23, 0⟩, line := 17, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨23, 0⟩, line := 17, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨23, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨23, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨23, 0⟩, line := 17, tgt := { art := ⟨14, 0⟩ } }
]

theorem ok_L307636_0_resolve : allResolve L307636.act ok_L307636_0 = true := by decide +kernel

/-- References from L307636 to L20242 that resolve (chunk 0). -/
def ok_L20242_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L20242_0_resolve : allResolve L20242.act ok_L20242_0 = true := by decide +kernel

/-- References from L307636 to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨313, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

end UaLaw.Refs.L307636
