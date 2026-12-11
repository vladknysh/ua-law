import UaLaw.Acts.L466159
import UaLaw.Acts.KUpAP
import UaLaw.Acts.L22817

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Єдиний державний реєстр призовників, військовозобов'язаних та резервістів". -/
namespace UaLaw.Refs.L466159
open UaLaw

/-- References from L466159 to L466159 that resolve (chunk 0). -/
def ok_L466159_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨12, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 1⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨14, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 1⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨14, 0⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨14, 0⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 1⟩ } },
  { src := ⟨14, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨14, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 1⟩ } },
  { src := ⟨14, 0⟩, line := 21, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨17, 1⟩ } },
  { src := ⟨14, 0⟩, line := 24, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 24, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 2⟩ } },
  { src := ⟨14, 0⟩, line := 24, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨14, 0⟩, line := 26, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨14, 0⟩, line := 28, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 28, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 1⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 1⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 1⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨27, 0⟩ } },
  { src := ⟨14, 0⟩, line := 30, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨32, 0⟩ } },
  { src := ⟨14, 0⟩, line := 32, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨31, 0⟩ } },
  { src := ⟨14, 0⟩, line := 34, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨14, 0⟩, line := 36, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨29, 0⟩ } },
  { src := ⟨14, 0⟩, line := 38, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨14, 0⟩, line := 40, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 40, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 1⟩ } },
  { src := ⟨14, 0⟩, line := 40, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨14, 0⟩, line := 40, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 1⟩ } },
  { src := ⟨14, 0⟩, line := 40, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 40, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨14, 0⟩, line := 40, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨14, 0⟩, line := 42, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨14, 0⟩, line := 44, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 44, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 44, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 44, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 44, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 44, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨14, 0⟩, line := 44, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 2⟩ } },
  { src := ⟨14, 0⟩, line := 44, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨14, 0⟩, line := 46, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 58, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨17, 1⟩ } },
  { src := ⟨14, 0⟩, line := 65, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L466159_0_resolve : allResolve L466159.act ok_L466159_0 = true := by decide +kernel

/-- References from L466159 to KUpAP that resolve (chunk 0). -/
def ok_KUpAP_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 50, tgt := { art := ⟨210, 0⟩ } },
  { src := ⟨7, 0⟩, line := 50, tgt := { art := ⟨210, 1⟩ } }
]

theorem ok_KUpAP_0_resolve : allResolve KUpAP.act ok_KUpAP_0 = true := by decide +kernel

/-- References from L466159 to L22817 that resolve (chunk 0). -/
def ok_L22817_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨14, 3⟩, line := 3, tgt := { art := ⟨34, 0⟩ } }
]

theorem ok_L22817_0_resolve : allResolve L22817.act ok_L22817_0 = true := by decide +kernel

end UaLaw.Refs.L466159
