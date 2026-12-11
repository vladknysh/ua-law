import UaLaw.Acts.L555261
import UaLaw.Acts.L12874
import UaLaw.Acts.L507914
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про безпеку та інтероперабельність на залізничному транспорті України". -/
namespace UaLaw.Refs.L555261
open UaLaw

/-- References from L555261 to L555261 that resolve (chunk 0). -/
def ok_L555261_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 12, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 13, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 18, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 21, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 23, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 24, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 24, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 24, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 24, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨13, 0⟩, line := 24, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨13, 0⟩, line := 32, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 34, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 10, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 11, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨20, 0⟩, line := 11, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨20, 0⟩, line := 21, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 21, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 21, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨21, 0⟩, line := 18, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 18, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 18, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨21, 0⟩, line := 31, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 31, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 31, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 31, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨21, 0⟩, line := 32, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 32, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 32, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 33, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨21, 0⟩, line := 38, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 38, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 38, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨21, 0⟩, line := 39, tgt := { art := ⟨21, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 40, tgt := { art := ⟨21, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨21, 0⟩, line := 45, tgt := { art := ⟨21, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 47, tgt := { art := ⟨21, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨22, 0⟩, line := 7, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 13, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 15, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 21, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 21, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 21, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 23, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 24, tgt := { art := ⟨21, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨23, 0⟩, line := 33, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 37, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 48, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 48, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 23, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 23, tgt := { art := ⟨24, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 30, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 33, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 34, tgt := { art := ⟨24, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 36, tgt := { art := ⟨24, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L555261_0_resolve : allResolve L555261.act ok_L555261_0 = true := by decide +kernel

/-- References from L555261 to L12874 that resolve (chunk 0). -/
def ok_L12874_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨22, 0⟩ } }
]

theorem ok_L12874_0_resolve : allResolve L12874.act ok_L12874_0 = true := by decide +kernel

/-- References from L555261 to L507914 that resolve (chunk 0). -/
def ok_L507914_0 : List Ref := [
  { src := ⟨23, 0⟩, line := 26, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L507914_0_resolve : allResolve L507914.act ok_L507914_0 = true := by decide +kernel

/-- References from L555261 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨23, 0⟩, line := 31, tgt := { art := ⟨97, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

end UaLaw.Refs.L555261
