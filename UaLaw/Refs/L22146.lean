import UaLaw.Acts.L22146
import UaLaw.Acts.L490822
import UaLaw.Acts.L475887
import UaLaw.Acts.L13804

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Основи законодавства України про охорону здоров'я". -/
namespace UaLaw.Refs.L22146
open UaLaw

/-- References from L22146 to L22146 that resolve (chunk 0). -/
def ok_L22146_0 : List Ref := [
  { src := ⟨14, 1⟩, line := 16, tgt := { art := ⟨14, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨44, 0⟩, line := 8, tgt := { art := ⟨44, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨44, 0⟩, line := 14, tgt := { art := ⟨44, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨70, 1⟩, line := 4, tgt := { art := ⟨70, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨72, 0⟩, line := 5, tgt := { art := ⟨72, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨77, 0⟩, line := 39, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨79, 1⟩, line := 15, tgt := { art := ⟨79, 1⟩, part := ⟨10, 0⟩ } }
]

theorem ok_L22146_0_resolve : allResolve L22146.act ok_L22146_0 = true := by decide +kernel

/-- References from L22146 to L490822 that resolve (chunk 0). -/
def ok_L490822_0 : List Ref := [
  { src := ⟨24, 2⟩, line := 36, tgt := { art := ⟨14, 0⟩ } }
]

theorem ok_L490822_0_resolve : allResolve L490822.act ok_L490822_0 = true := by decide +kernel

/-- References from L22146 to L475887 that resolve (chunk 0). -/
def ok_L475887_0 : List Ref := [
  { src := ⟨70, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L475887_0_resolve : allResolve L475887.act ok_L475887_0 = true := by decide +kernel

/-- References from L22146 to L13804 that provably fail, each with its fault. -/
def broken_L13804 : List (Ref × Fault) := [
  ({ src := ⟨78, 1⟩, line := 6, tgt := { art := ⟨87, 0⟩, part := ⟨7, 0⟩ } }, .noArticle)
]

theorem broken_L13804_fail : allFail L13804.act broken_L13804 = true := by decide +kernel

end UaLaw.Refs.L22146
