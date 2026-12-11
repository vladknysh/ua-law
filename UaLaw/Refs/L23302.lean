import UaLaw.Acts.L23302
import UaLaw.Acts.MK
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про зовнішньоекономічну діяльність". -/
namespace UaLaw.Refs.L23302
open UaLaw

/-- References from L23302 to L23302 that resolve (chunk 0). -/
def ok_L23302_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 20, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 26, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨7, 0⟩, line := 26, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨9, 0⟩, line := 26, tgt := { art := ⟨29, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨9, 0⟩, line := 26, tgt := { art := ⟨29, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨13, 0⟩, line := 17, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨14, 0⟩, line := 15, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨14, 0⟩, line := 15, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨16, 0⟩, line := 61, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨29, 0⟩, line := 20, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 26, tgt := { art := ⟨29, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 26, tgt := { art := ⟨29, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨29, 0⟩, line := 26, tgt := { art := ⟨29, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨29, 0⟩, line := 26, tgt := { art := ⟨29, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨29, 0⟩, line := 26, tgt := { art := ⟨29, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨29, 0⟩, line := 26, tgt := { art := ⟨29, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨32, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨34, 0⟩, line := 6, tgt := { art := ⟨39, 0⟩ } },
  { src := ⟨35, 0⟩, line := 3, tgt := { art := ⟨33, 0⟩ } }
]

theorem ok_L23302_0_resolve : allResolve L23302.act ok_L23302_0 = true := by decide +kernel

/-- References from L23302 to MK that resolve (chunk 0). -/
def ok_MK_0 : List Ref := [
  { src := ⟨19, 2⟩, line := 14, tgt := { art := ⟨229, 0⟩ } }
]

theorem ok_MK_0_resolve : allResolve MK.act ok_MK_0 = true := by decide +kernel

/-- References from L23302 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨33, 0⟩, line := 9, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨36, 0⟩, line := 4, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L23302
