import UaLaw.Acts.L86884
import UaLaw.Acts.KpN
import UaLaw.Acts.KK
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про нафту і газ". -/
namespace UaLaw.Refs.L86884
open UaLaw

/-- References from L86884 to KpN that resolve (chunk 0). -/
def ok_KpN_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨26, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨26, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨26, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨27, 0⟩, line := 7, tgt := { art := ⟨16, 5⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨27, 0⟩, line := 18, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨27, 0⟩, line := 18, tgt := { art := ⟨13, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨27, 0⟩, line := 18, tgt := { art := ⟨13, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_KpN_0_resolve : allResolve KpN.act ok_KpN_0 = true := by decide +kernel

/-- References from L86884 to L86884 that resolve (chunk 0). -/
def ok_L86884_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 11, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 12, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 12, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 12, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨26, 0⟩, line := 13, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 15, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 15, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨26, 0⟩, line := 20, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 13, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨27, 0⟩, line := 16, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 16, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨27, 0⟩, line := 16, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨27, 0⟩, line := 16, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨27, 0⟩, line := 18, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨27, 0⟩, line := 18, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨27, 0⟩, line := 18, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨27, 0⟩, line := 18, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } }
]

theorem ok_L86884_0_resolve : allResolve L86884.act ok_L86884_0 = true := by decide +kernel

/-- References from L86884 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨26, 0⟩, line := 8, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L86884 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

end UaLaw.Refs.L86884
