import UaLaw.Acts.L473317
import UaLaw.Acts.L518308
import UaLaw.Acts.ZK
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про приватизацію державного і комунального майна". -/
namespace UaLaw.Refs.L473317
open UaLaw

/-- References from L473317 to L518308 that resolve (chunk 0). -/
def ok_L518308_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨68, 0⟩ } },
  { src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨69, 0⟩ } }
]

theorem ok_L518308_0_resolve : allResolve L518308.act ok_L518308_0 = true := by decide +kernel

/-- References from L473317 to L518308 that provably fail, each with its fault. -/
def broken_L518308 : List (Ref × Fault) := [
  ({ src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨65, 1⟩ } }, .noArticle),
  ({ src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨65, 2⟩ } }, .noArticle),
  ({ src := ⟨3, 0⟩, line := 7, tgt := { art := ⟨65, 3⟩ } }, .noArticle)
]

theorem broken_L518308_fail : allFail L518308.act broken_L518308 = true := by decide +kernel

/-- References from L473317 to L473317 that resolve (chunk 0). -/
def ok_L473317_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 72, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 97, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 97, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 99, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 29, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 32, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 33, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 33, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 34, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 34, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 43, tgt := { art := ⟨15, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨12, 0⟩, line := 43, tgt := { art := ⟨15, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 43, tgt := { art := ⟨15, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨12, 0⟩, line := 43, tgt := { art := ⟨15, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨12, 0⟩, line := 46, tgt := { art := ⟨15, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨12, 0⟩, line := 46, tgt := { art := ⟨15, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 46, tgt := { art := ⟨15, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨12, 0⟩, line := 46, tgt := { art := ⟨15, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨14, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨14, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 25, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨14, 0⟩, line := 42, tgt := { art := ⟨14, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨14, 0⟩, line := 44, tgt := { art := ⟨15, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 51, tgt := { art := ⟨14, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 53, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨14, 0⟩, line := 63, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨14, 0⟩, line := 64, tgt := { art := ⟨14, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 64, tgt := { art := ⟨14, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨14, 0⟩, line := 73, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 77, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨15, 0⟩, line := 28, tgt := { art := ⟨14, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨15, 0⟩, line := 33, tgt := { art := ⟨14, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨15, 0⟩, line := 40, tgt := { art := ⟨15, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨15, 0⟩, line := 41, tgt := { art := ⟨15, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨15, 0⟩, line := 43, tgt := { art := ⟨15, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨15, 0⟩, line := 43, tgt := { art := ⟨15, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨15, 0⟩, line := 43, tgt := { art := ⟨15, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨15, 0⟩, line := 43, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨15, 0⟩, line := 44, tgt := { art := ⟨15, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨15, 0⟩, line := 44, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨15, 0⟩, line := 47, tgt := { art := ⟨15, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨15, 0⟩, line := 47, tgt := { art := ⟨15, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨15, 0⟩, line := 47, tgt := { art := ⟨15, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨15, 0⟩, line := 47, tgt := { art := ⟨15, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨15, 0⟩, line := 48, tgt := { art := ⟨15, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨15, 0⟩, line := 48, tgt := { art := ⟨15, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨18, 0⟩, line := 19, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 19, tgt := { art := ⟨14, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨18, 0⟩, line := 21, tgt := { art := ⟨18, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨18, 0⟩, line := 21, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 22, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 24, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 24, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 27, tgt := { art := ⟨15, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨18, 0⟩, line := 28, tgt := { art := ⟨15, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨18, 0⟩, line := 28, tgt := { art := ⟨15, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨18, 0⟩, line := 28, tgt := { art := ⟨15, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨18, 0⟩, line := 28, tgt := { art := ⟨15, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨18, 0⟩, line := 28, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨19, 0⟩, part := ⟨16, 0⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 23, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨19, 0⟩, line := 41, tgt := { art := ⟨14, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨19, 0⟩, line := 54, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨19, 0⟩, line := 55, tgt := { art := ⟨19, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨19, 0⟩, line := 55, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨23, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨24, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨24, 0⟩, line := 4, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨24, 0⟩, line := 8, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨24, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨24, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨25, 0⟩, line := 25, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 5, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨26, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨26, 0⟩, line := 42, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 11, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨26, 0⟩, part := ⟨12, 0⟩ } }
]

theorem ok_L473317_0_resolve : allResolve L473317.act ok_L473317_0 = true := by decide +kernel

/-- References from L473317 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 69, tgt := { art := ⟨120, 1⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from L473317 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 23, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L473317
