import UaLaw.Acts.L499296
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.L475887
import UaLaw.Acts.L445864
import UaLaw.Acts.L22817

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про розвідку". -/
namespace UaLaw.Refs.L499296
open UaLaw

/-- References from L499296 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨106, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L499296 to L499296 that resolve (chunk 0). -/
def ok_L499296_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 8, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 25, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 11, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 12, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 7, tgt := { art := ⟨16, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 24, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 24, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 4, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨27, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 5, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 4, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨33, 0⟩, line := 6, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨35, 0⟩, line := 5, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨36, 0⟩, line := 8, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨36, 0⟩, line := 8, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨36, 0⟩, line := 9, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨36, 0⟩, line := 12, tgt := { art := ⟨36, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨36, 0⟩, line := 12, tgt := { art := ⟨36, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨36, 0⟩, line := 12, tgt := { art := ⟨36, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨36, 0⟩, line := 12, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨36, 0⟩, line := 12, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨36, 0⟩, line := 14, tgt := { art := ⟨36, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨38, 0⟩, line := 7, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 9, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨38, 0⟩, line := 13, tgt := { art := ⟨38, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨40, 0⟩, line := 6, tgt := { art := ⟨42, 0⟩ } },
  { src := ⟨40, 0⟩, line := 6, tgt := { art := ⟨37, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨40, 0⟩, line := 6, tgt := { art := ⟨37, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨41, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨41, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨41, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨42, 0⟩, line := 16, tgt := { art := ⟨42, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨42, 0⟩, line := 17, tgt := { art := ⟨42, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨42, 0⟩, line := 19, tgt := { art := ⟨42, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨43, 0⟩, line := 4, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 12, tgt := { art := ⟨47, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨48, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨49, 0⟩, line := 6, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨51, 0⟩, line := 6, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨52, 0⟩, line := 5, tgt := { art := ⟨46, 0⟩ } },
  { src := ⟨53, 0⟩, line := 8, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨54, 0⟩, line := 3, tgt := { art := ⟨46, 0⟩ } }
]

theorem ok_L499296_0_resolve : allResolve L499296.act ok_L499296_0 = true := by decide +kernel

/-- References from L499296 to L475887 that resolve (chunk 0). -/
def ok_L475887_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨32, 0⟩ } }
]

theorem ok_L475887_0_resolve : allResolve L475887.act ok_L475887_0 = true := by decide +kernel

/-- References from L499296 to L445864 that resolve (chunk 0). -/
def ok_L445864_0 : List Ref := [
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨42, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨47, 0⟩, line := 10, tgt := { art := ⟨42, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L445864_0_resolve : allResolve L445864.act ok_L445864_0 = true := by decide +kernel

/-- References from L499296 to L22817 that resolve (chunk 0). -/
def ok_L22817_0 : List Ref := [
  { src := ⟨36, 0⟩, line := 10, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_L22817_0_resolve : allResolve L22817.act ok_L22817_0 = true := by decide +kernel

end UaLaw.Refs.L499296
