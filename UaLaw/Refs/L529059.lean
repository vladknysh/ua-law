import UaLaw.Acts.L529059

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про правотворчу діяльність". -/
namespace UaLaw.Refs.L529059
open UaLaw

/-- References from L529059 to L529059 that resolve (chunk 0). -/
def ok_L529059_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 28, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨9, 0⟩, line := 18, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨32, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨32, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨32, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 8, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨24, 0⟩, line := 8, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨29, 0⟩, line := 7, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨32, 0⟩, line := 26, tgt := { art := ⟨32, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 37, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨32, 0⟩, line := 37, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨32, 0⟩, line := 38, tgt := { art := ⟨32, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨32, 0⟩, line := 39, tgt := { art := ⟨32, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨32, 0⟩, line := 49, tgt := { art := ⟨32, 0⟩, part := ⟨7, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨33, 0⟩, line := 3, tgt := { art := ⟨32, 0⟩, part := ⟨7, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨33, 0⟩, line := 12, tgt := { art := ⟨33, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 19, tgt := { art := ⟨33, 0⟩ } }
]

theorem ok_L529059_0_resolve : allResolve L529059.act ok_L529059_0 = true := by decide +kernel

/-- References from L529059 to L529059 that provably fail, each with its fault. -/
def broken_L529059 : List (Ref × Fault) := [
  ({ src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩ } }, .noArticle),
  ({ src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨47, 0⟩, part := ⟨2, 0⟩ } }, .noArticle)
]

theorem broken_L529059_fail : allFail L529059.act broken_L529059 = true := by decide +kernel

end UaLaw.Refs.L529059
