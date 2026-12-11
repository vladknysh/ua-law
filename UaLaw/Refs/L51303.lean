import UaLaw.Acts.L51303
import UaLaw.Acts.ZK
import UaLaw.Acts.L515598

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про меліорацію земель". -/
namespace UaLaw.Refs.L51303
open UaLaw

/-- References from L51303 to L51303 that resolve (chunk 0). -/
def ok_L51303_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨24, 4⟩, line := 3, tgt := { art := ⟨24, 4⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 4⟩, line := 9, tgt := { art := ⟨24, 4⟩, part := ⟨6, 0⟩ } },
  { src := ⟨24, 4⟩, line := 9, tgt := { art := ⟨24, 4⟩, part := ⟨7, 0⟩ } },
  { src := ⟨24, 4⟩, line := 9, tgt := { art := ⟨24, 4⟩, part := ⟨8, 0⟩ } },
  { src := ⟨24, 4⟩, line := 9, tgt := { art := ⟨24, 4⟩, part := ⟨9, 0⟩ } },
  { src := ⟨24, 4⟩, line := 17, tgt := { art := ⟨24, 4⟩, part := ⟨6, 0⟩ } },
  { src := ⟨24, 4⟩, line := 18, tgt := { art := ⟨24, 4⟩, part := ⟨6, 0⟩ } },
  { src := ⟨24, 4⟩, line := 19, tgt := { art := ⟨24, 4⟩, part := ⟨6, 0⟩ } },
  { src := ⟨24, 4⟩, line := 20, tgt := { art := ⟨24, 4⟩, part := ⟨6, 0⟩ } },
  { src := ⟨24, 4⟩, line := 22, tgt := { art := ⟨24, 4⟩, part := ⟨6, 0⟩ } },
  { src := ⟨24, 5⟩, line := 13, tgt := { art := ⟨24, 5⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 5⟩, line := 13, tgt := { art := ⟨24, 5⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨24, 5⟩, line := 29, tgt := { art := ⟨24, 4⟩, part := ⟨6, 0⟩ } },
  { src := ⟨24, 5⟩, line := 29, tgt := { art := ⟨24, 4⟩, part := ⟨7, 0⟩ } }
]

theorem ok_L51303_0_resolve : allResolve L51303.act ok_L51303_0 = true := by decide +kernel

/-- References from L51303 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨18, 1⟩, line := 3, tgt := { art := ⟨17, 2⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from L51303 to L515598 that resolve (chunk 0). -/
def ok_L515598_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 13, tgt := { art := ⟨21, 0⟩, part := ⟨17, 0⟩ } }
]

theorem ok_L515598_0_resolve : allResolve L515598.act ok_L515598_0 = true := by decide +kernel

end UaLaw.Refs.L51303
