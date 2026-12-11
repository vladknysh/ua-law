import UaLaw.Acts.L137543
import UaLaw.Acts.TsK
import UaLaw.Acts.L518308
import UaLaw.Acts.KAS
import UaLaw.Acts.BK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про забезпечення вимог кредиторів та реєстрацію обтяжень". -/
namespace UaLaw.Refs.L137543
open UaLaw

/-- References from L137543 to L137543 that resolve (chunk 0). -/
def ok_L137543_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨19, 1⟩, line := 7, tgt := { art := ⟨19, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨19, 1⟩, line := 11, tgt := { art := ⟨19, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨25, 0⟩, line := 8, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨27, 0⟩, line := 10, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨28, 0⟩, line := 8, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨29, 0⟩, line := 4, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 4, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨30, 0⟩, line := 4, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨32, 0⟩, line := 5, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 6, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 15, tgt := { art := ⟨32, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨33, 0⟩, line := 3, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨33, 0⟩, line := 3, tgt := { art := ⟨33, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨33, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨33, 0⟩, line := 6, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨33, 0⟩, line := 6, tgt := { art := ⟨28, 1⟩ } },
  { src := ⟨33, 0⟩, line := 6, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨33, 0⟩, line := 6, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨33, 0⟩, line := 6, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨33, 0⟩, line := 6, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨36, 0⟩, line := 5, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨36, 0⟩, line := 5, tgt := { art := ⟨36, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨36, 0⟩, line := 5, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨36, 0⟩, line := 5, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨38, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨40, 0⟩, line := 4, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨43, 0⟩, line := 9, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨43, 0⟩, line := 15, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L137543_0_resolve : allResolve L137543.act ok_L137543_0 = true := by decide +kernel

/-- References from L137543 to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨388, 0⟩ } },
  { src := ⟨21, 0⟩, line := 5, tgt := { art := ⟨694, 0⟩ } },
  { src := ⟨34, 0⟩, line := 9, tgt := { art := ⟨697, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

/-- References from L137543 to L518308 that provably fail, each with its fault. -/
def broken_L518308 : List (Ref × Fault) := [
  ({ src := ⟨13, 0⟩, line := 11, tgt := { art := ⟨65, 2⟩ } }, .noArticle),
  ({ src := ⟨43, 0⟩, line := 20, tgt := { art := ⟨65, 2⟩, part := ⟨4, 0⟩ } }, .noArticle)
]

theorem broken_L518308_fail : allFail L518308.act broken_L518308 = true := by decide +kernel

/-- References from L137543 to KAS that resolve (chunk 0). -/
def ok_KAS_0 : List Ref := [
  { src := ⟨37, 0⟩, line := 6, tgt := { art := ⟨289, 6⟩ } }
]

theorem ok_KAS_0_resolve : allResolve KAS.act ok_KAS_0 = true := by decide +kernel

/-- References from L137543 to BK that resolve (chunk 0). -/
def ok_BK_0 : List Ref := [
  { src := ⟨37, 0⟩, line := 12, tgt := { art := ⟨17, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨46, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_BK_0_resolve : allResolve BK.act ok_BK_0 = true := by decide +kernel

end UaLaw.Refs.L137543
