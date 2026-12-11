import UaLaw.Acts.L12889
import UaLaw.Acts.KK
import UaLaw.Acts.L521966
import UaLaw.Acts.L433082
import UaLaw.Acts.L198377
import UaLaw.Acts.L481085

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про рекламу". -/
namespace UaLaw.Refs.L12889
open UaLaw

/-- References from L12889 to L12889 that resolve (chunk 0). -/
def ok_L12889_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 20, tgt := { art := ⟨2, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨5, 1⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 1⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 1⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 1⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨5, 1⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨5, 1⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨5, 1⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 1⟩, line := 6, tgt := { art := ⟨5, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨11, 0⟩, line := 17, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 2⟩, line := 9, tgt := { art := ⟨3, 1⟩ } },
  { src := ⟨14, 3⟩, line := 4, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨14, 3⟩, line := 4, tgt := { art := ⟨14, 2⟩ } },
  { src := ⟨20, 0⟩, line := 15, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 39, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 1⟩, line := 13, tgt := { art := ⟨22, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨24, 0⟩, line := 7, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨25, 2⟩, line := 9, tgt := { art := ⟨25, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨25, 2⟩, line := 11, tgt := { art := ⟨25, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨25, 2⟩, line := 11, tgt := { art := ⟨25, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨24, 1⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨27, 0⟩, line := 16, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨27, 0⟩, line := 17, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨27, 0⟩, line := 19, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 20, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 21, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨27, 0⟩, line := 28, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 45, tgt := { art := ⟨14, 3⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L12889_0_resolve : allResolve L12889.act ok_L12889_0 = true := by decide +kernel

/-- References from L12889 to L12889 that provably fail, each with its fault. -/
def broken_L12889 : List (Ref × Fault) := [
  ({ src := ⟨27, 0⟩, line := 38, tgt := { art := ⟨8, 0⟩, part := ⟨11, 0⟩ } }, .noPart)
]

theorem broken_L12889_fail : allFail L12889.act broken_L12889 = true := by decide +kernel

/-- References from L12889 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨5, 0⟩, line := 9, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨27, 1⟩, line := 3, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L12889 to L521966 that resolve (chunk 0). -/
def ok_L521966_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 51, tgt := { art := ⟨56, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨8, 0⟩, line := 52, tgt := { art := ⟨56, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨8, 0⟩, line := 52, tgt := { art := ⟨56, 0⟩ } },
  { src := ⟨8, 0⟩, line := 52, tgt := { art := ⟨56, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L521966_0_resolve : allResolve L521966.act ok_L521966_0 = true := by decide +kernel

/-- References from L12889 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 7, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 7, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

/-- References from L12889 to L198377 that resolve (chunk 0). -/
def ok_L198377_0 : List Ref := [
  { src := ⟨25, 0⟩, line := 51, tgt := { art := ⟨102, 0⟩ } },
  { src := ⟨25, 0⟩, line := 52, tgt := { art := ⟨97, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L198377_0_resolve : allResolve L198377.act ok_L198377_0 = true := by decide +kernel

/-- References from L12889 to L481085 that resolve (chunk 0). -/
def ok_L481085_0 : List Ref := [
  { src := ⟨25, 2⟩, line := 11, tgt := { art := ⟨6, 1⟩, part := ⟨11, 0⟩ } },
  { src := ⟨25, 2⟩, line := 11, tgt := { art := ⟨6, 1⟩, part := ⟨12, 0⟩ } },
  { src := ⟨25, 2⟩, line := 11, tgt := { art := ⟨6, 1⟩, part := ⟨13, 0⟩ } },
  { src := ⟨25, 2⟩, line := 11, tgt := { art := ⟨6, 1⟩, part := ⟨14, 0⟩ } }
]

theorem ok_L481085_0_resolve : allResolve L481085.act ok_L481085_0 = true := by decide +kernel

end UaLaw.Refs.L12889
