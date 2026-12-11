import UaLaw.Acts.L475887
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.L86267
import UaLaw.Acts.L77675

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про національну безпеку України". -/
namespace UaLaw.Refs.L475887
open UaLaw

/-- References from L475887 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨107, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨85, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨89, 0⟩ } },
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨101, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨107, 0⟩ } },
  { src := ⟨20, 0⟩, line := 7, tgt := { art := ⟨106, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L475887 to L475887 that resolve (chunk 0). -/
def ok_L475887_0 : List Ref := [
  { src := ⟨27, 0⟩, line := 21, tgt := { art := ⟨27, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨27, 0⟩, line := 21, tgt := { art := ⟨27, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨37, 0⟩, line := 7, tgt := { art := ⟨37, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨37, 0⟩, line := 7, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨37, 0⟩, line := 30, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨38, 0⟩, line := 7, tgt := { art := ⟨37, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨38, 0⟩, line := 12, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨38, 0⟩, line := 24, tgt := { art := ⟨38, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨38, 0⟩, line := 26, tgt := { art := ⟨37, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨39, 0⟩, line := 8, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 8, tgt := { art := ⟨39, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨39, 0⟩, line := 9, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 10, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨39, 0⟩, line := 11, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨39, 0⟩, line := 15, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨39, 0⟩, line := 17, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨39, 0⟩, line := 17, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 18, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨39, 0⟩, line := 18, tgt := { art := ⟨39, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 18, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 19, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 19, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 19, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 19, tgt := { art := ⟨39, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 20, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 21, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 21, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 21, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 21, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 26, tgt := { art := ⟨39, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 26, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 26, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 26, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 26, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 27, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 28, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨41, 0⟩, line := 4, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨41, 0⟩, line := 8, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨42, 0⟩, line := 3, tgt := { art := ⟨42, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L475887_0_resolve : allResolve L475887.act ok_L475887_0 = true := by decide +kernel

/-- References from L475887 to L86267 that resolve (chunk 0). -/
def ok_L86267_0 : List Ref := [
  { src := ⟨37, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L86267_0_resolve : allResolve L86267.act ok_L86267_0 = true := by decide +kernel

/-- References from L475887 to L77675 that resolve (chunk 0). -/
def ok_L77675_0 : List Ref := [
  { src := ⟨37, 0⟩, line := 23, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 28, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L77675_0_resolve : allResolve L77675.act ok_L77675_0 = true := by decide +kernel

end UaLaw.Refs.L475887
