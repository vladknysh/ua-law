import UaLaw.Acts.L20401
import UaLaw.Acts.KPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про забезпечення безпеки осіб, які беруть участь у кримінальному судочинстві". -/
namespace UaLaw.Refs.L20401
open UaLaw

/-- References from L20401 to L20401 that resolve (chunk 0). -/
def ok_L20401_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L20401_0_resolve : allResolve L20401.act ok_L20401_0 = true := by decide +kernel

/-- References from L20401 to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨206, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

end UaLaw.Refs.L20401
