import UaLaw.Acts.L32720
import UaLaw.Acts.L20722
import UaLaw.Acts.L442577
import UaLaw.Acts.KPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Статут гарнізонної та вартової служб Збройних Сил України". -/
namespace UaLaw.Refs.L32720
open UaLaw

/-- References from L32720 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨81, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨81, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨81, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨81, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨81, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨81, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨81, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨81, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨81, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨81, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨81, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨81, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨81, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨81, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

/-- References from L32720 to L442577 that resolve (chunk 0). -/
def ok_L442577_0 : List Ref := [
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨14, 0⟩ } }
]

theorem ok_L442577_0_resolve : allResolve L442577.act ok_L442577_0 = true := by decide +kernel

/-- References from L32720 to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨307, 0⟩, line := 268, tgt := { art := ⟨191, 0⟩ } },
  { src := ⟨307, 0⟩, line := 268, tgt := { art := ⟨211, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

end UaLaw.Refs.L32720
