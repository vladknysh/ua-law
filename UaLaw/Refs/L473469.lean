import UaLaw.Acts.L473469
import UaLaw.Acts.L518308
import UaLaw.Acts.TsK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про товариства з обмеженою та додатковою відповідальністю". -/
namespace UaLaw.Refs.L473469
open UaLaw

/-- References from L473469 to L473469 that resolve (chunk 0). -/
def ok_L473469_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 9, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 11, tgt := { art := ⟨19, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨22, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 7, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 8, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 8, tgt := { art := ⟨24, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨22, 0⟩, line := 10, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨22, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 13, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 13, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 13, tgt := { art := ⟨22, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨24, 0⟩, line := 16, tgt := { art := ⟨24, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨24, 0⟩, line := 16, tgt := { art := ⟨24, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨24, 0⟩, line := 16, tgt := { art := ⟨24, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨24, 0⟩, line := 16, tgt := { art := ⟨24, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨30, 0⟩, line := 23, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨31, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨31, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨31, 0⟩, line := 16, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨32, 0⟩, line := 6, tgt := { art := ⟨32, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨32, 0⟩, line := 11, tgt := { art := ⟨32, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨32, 0⟩, line := 11, tgt := { art := ⟨32, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨32, 0⟩, line := 12, tgt := { art := ⟨32, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨32, 0⟩, line := 13, tgt := { art := ⟨32, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨32, 0⟩, line := 13, tgt := { art := ⟨32, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨34, 0⟩, line := 4, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 4, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨34, 0⟩, line := 4, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨34, 0⟩, line := 5, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨34, 0⟩, line := 5, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨34, 0⟩, line := 5, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨34, 0⟩, line := 5, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨34, 0⟩, line := 5, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨37, 0⟩, line := 4, tgt := { art := ⟨37, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 1⟩, line := 11, tgt := { art := ⟨39, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨40, 0⟩, line := 12, tgt := { art := ⟨40, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨42, 0⟩, line := 10, tgt := { art := ⟨42, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨42, 0⟩, line := 10, tgt := { art := ⟨42, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨42, 0⟩, line := 10, tgt := { art := ⟨42, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨42, 0⟩, line := 10, tgt := { art := ⟨42, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨43, 0⟩, line := 18, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨43, 0⟩, line := 19, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨43, 0⟩, line := 20, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨44, 0⟩, line := 7, tgt := { art := ⟨44, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨54, 0⟩, line := 8, tgt := { art := ⟨54, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨54, 0⟩, line := 8, tgt := { art := ⟨54, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨54, 0⟩, line := 8, tgt := { art := ⟨54, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨54, 0⟩, line := 8, tgt := { art := ⟨54, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨55, 0⟩, line := 5, tgt := { art := ⟨55, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L473469_0_resolve : allResolve L473469.act ok_L473469_0 = true := by decide +kernel

/-- References from L473469 to L518308 that resolve (chunk 0). -/
def ok_L518308_0 : List Ref := [
  { src := ⟨39, 1⟩, line := 3, tgt := { art := ⟨73, 0⟩ } }
]

theorem ok_L518308_0_resolve : allResolve L518308.act ok_L518308_0 = true := by decide +kernel

/-- References from L473469 to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨46, 0⟩, line := 5, tgt := { art := ⟨92, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

end UaLaw.Refs.L473469
