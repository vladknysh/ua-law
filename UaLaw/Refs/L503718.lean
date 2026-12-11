import UaLaw.Acts.L503718
import UaLaw.Acts.L445864
import UaLaw.Acts.TsPK
import UaLaw.Acts.KPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Бюро економічної безпеки України". -/
namespace UaLaw.Refs.L503718
open UaLaw

/-- References from L503718 to L445864 that resolve (chunk 0). -/
def ok_L445864_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨38, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨35, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨35, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨42, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨43, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨44, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨45, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨46, 0⟩ } }
]

theorem ok_L445864_0_resolve : allResolve L445864.act ok_L445864_0 = true := by decide +kernel

/-- References from L503718 to L503718 that resolve (chunk 0). -/
def ok_L503718_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 7, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 37, tgt := { art := ⟨35, 0⟩ } },
  { src := ⟨16, 0⟩, line := 41, tgt := { art := ⟨16, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 55, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨23, 0⟩, line := 6, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 6, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 5, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨33, 0⟩, line := 5, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨35, 0⟩, line := 27, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨35, 0⟩, line := 27, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨35, 0⟩, line := 27, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨35, 0⟩, line := 27, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨35, 0⟩, line := 27, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_L503718_0_resolve : allResolve L503718.act ok_L503718_0 = true := by decide +kernel

/-- References from L503718 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 40, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

/-- References from L503718 to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨33, 0⟩, line := 9, tgt := { art := ⟨222, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

end UaLaw.Refs.L503718
