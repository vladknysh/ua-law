import UaLaw.Acts.L497424
import UaLaw.Acts.KK
import UaLaw.Acts.L453145

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про оборонні закупівлі". -/
namespace UaLaw.Refs.L497424
open UaLaw

/-- References from L497424 to L497424 that resolve (chunk 0). -/
def ok_L497424_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨1, 0⟩, line := 41, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 10, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨18, 0⟩, line := 20, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 7, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 5, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 8, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 12, tgt := { art := ⟨28, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 18, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨25, 0⟩, line := 27, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨25, 0⟩, line := 27, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨25, 0⟩, line := 27, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨25, 0⟩, line := 27, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨25, 0⟩, line := 28, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 29, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨25, 0⟩, line := 30, tgt := { art := ⟨25, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨26, 0⟩, line := 13, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 20, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 26, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 5, tgt := { art := ⟨28, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 4, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩ } }
]

theorem ok_L497424_0_resolve : allResolve L497424.act ok_L497424_0 = true := by decide +kernel

/-- References from L497424 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨18, 0⟩, line := 15, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 10, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L497424 to L453145 that resolve (chunk 0). -/
def ok_L453145_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨25, 0⟩, line := 9, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 18, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨25, 0⟩, line := 18, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨25, 0⟩, line := 19, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨25, 0⟩, line := 37, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨25, 0⟩, line := 40, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨25, 0⟩, line := 48, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨25, 0⟩, line := 48, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 48, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨25, 0⟩, line := 48, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨25, 0⟩, line := 48, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨26, 0⟩, line := 18, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨29, 0⟩, line := 6, tgt := { art := ⟨41, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L453145_0_resolve : allResolve L453145.act ok_L453145_0 = true := by decide +kernel

end UaLaw.Refs.L497424
