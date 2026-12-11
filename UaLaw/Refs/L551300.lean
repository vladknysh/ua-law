import UaLaw.Acts.L551300
import UaLaw.Acts.L20722
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про наставництво". -/
namespace UaLaw.Refs.L551300
open UaLaw

/-- References from L551300 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨10, 1⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

/-- References from L551300 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨164, 0⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨166, 0⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨167, 0⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨169, 0⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨181, 0⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨187, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L551300 to L551300 that resolve (chunk 0). -/
def ok_L551300_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 21, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨15, 0⟩, line := 29, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 9, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 9, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 9, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 9, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L551300_0_resolve : allResolve L551300.act ok_L551300_0 = true := by decide +kernel

end UaLaw.Refs.L551300
