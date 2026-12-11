import UaLaw.Acts.L520318
import UaLaw.Acts.KPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну реєстрацію геномної інформації людини". -/
namespace UaLaw.Refs.L520318
open UaLaw

/-- References from L520318 to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨615, 0⟩ } },
  { src := ⟨5, 0⟩, line := 9, tgt := { art := ⟨615, 0⟩ } },
  { src := ⟨18, 0⟩, line := 11, tgt := { art := ⟨284, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 11, tgt := { art := ⟨284, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 11, tgt := { art := ⟨284, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

/-- References from L520318 to L520318 that resolve (chunk 0). -/
def ok_L520318_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 10, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 11, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 11, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 16, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 22, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 28, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 28, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 42, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 56, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 71, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 15, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨18, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨18, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨18, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨18, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨18, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨18, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨18, 0⟩, line := 13, tgt := { art := ⟨18, 0⟩, part := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 13, tgt := { art := ⟨18, 0⟩, part := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 13, tgt := { art := ⟨18, 0⟩, part := ⟨6, 0⟩, point := some ⟨3, 0⟩ } }
]

theorem ok_L520318_0_resolve : allResolve L520318.act ok_L520318_0 = true := by decide +kernel

end UaLaw.Refs.L520318
