import UaLaw.Acts.L418167
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про недопущення переслідування та покарання осіб з приводу подій, які мали місце під час проведення мирних зібрань, та визнання такими, що втратили чинність, деяких законів України". -/
namespace UaLaw.Refs.L418167
open UaLaw

/-- References from L418167 to L418167 that resolve (chunk 0). -/
def ok_L418167_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 2, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L418167_0_resolve : allResolve L418167.act ok_L418167_0 = true := by decide +kernel

/-- References from L418167 to L418167 that provably fail, each with its fault. -/
def broken_L418167 : List (Ref × Fault) := [
  ({ src := ⟨2, 0⟩, line := 2, tgt := { art := ⟨1, 0⟩ } }, .noArticle),
  ({ src := ⟨3, 0⟩, line := 2, tgt := { art := ⟨1, 0⟩ } }, .noArticle),
  ({ src := ⟨5, 0⟩, line := 2, tgt := { art := ⟨1, 0⟩ } }, .noArticle),
  ({ src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩ } }, .noArticle),
  ({ src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨1, 0⟩ } }, .noArticle),
  ({ src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩ } }, .noArticle)
]

theorem broken_L418167_fail : allFail L418167.act broken_L418167 = true := by decide +kernel

/-- References from L418167 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 12, tgt := { art := ⟨377, 0⟩ } },
  { src := ⟨10, 0⟩, line := 12, tgt := { art := ⟨110, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L418167
