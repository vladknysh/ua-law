import UaLaw.Acts.L556651
import UaLaw.Acts.L129720

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Український національний пантеон". -/
namespace UaLaw.Refs.L556651
open UaLaw

/-- References from L556651 to L556651 that resolve (chunk 0). -/
def ok_L556651_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 14, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 15, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 20, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L556651_0_resolve : allResolve L556651.act ok_L556651_0 = true := by decide +kernel

/-- References from L556651 to L129720 that resolve (chunk 0). -/
def ok_L129720_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L129720_0_resolve : allResolve L129720.act ok_L129720_0 = true := by decide +kernel

end UaLaw.Refs.L556651
