import UaLaw.Acts.L45227
import UaLaw.Acts.MK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про гуманітарну допомогу". -/
namespace UaLaw.Refs.L45227
open UaLaw

/-- References from L45227 to L45227 that resolve (chunk 0). -/
def ok_L45227_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 24, tgt := { art := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 20, tgt := { art := ⟨5, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨7, 1⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 2⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 1⟩, line := 8, tgt := { art := ⟨11, 1⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L45227_0_resolve : allResolve L45227.act ok_L45227_0 = true := by decide +kernel

/-- References from L45227 to MK that resolve (chunk 0). -/
def ok_MK_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨319, 0⟩ } }
]

theorem ok_MK_0_resolve : allResolve MK.act ok_MK_0 = true := by decide +kernel

end UaLaw.Refs.L45227
