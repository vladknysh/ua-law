import UaLaw.Acts.L22151
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.L433082
import UaLaw.Acts.L11440

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про статус народного депутата України". -/
namespace UaLaw.Refs.L22151
open UaLaw

/-- References from L22151 to L22151 that resolve (chunk 0). -/
def ok_L22151_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨20, 0⟩, line := 27, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 27, tgt := { art := ⟨20, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨20, 0⟩, line := 27, tgt := { art := ⟨20, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨20, 0⟩, line := 27, tgt := { art := ⟨20, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨20, 0⟩, line := 27, tgt := { art := ⟨20, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨20, 0⟩, line := 27, tgt := { art := ⟨20, 0⟩, part := ⟨15, 0⟩ } },
  { src := ⟨20, 0⟩, line := 27, tgt := { art := ⟨20, 0⟩, part := ⟨16, 0⟩ } },
  { src := ⟨32, 0⟩, line := 6, tgt := { art := ⟨28, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨34, 0⟩, line := 24, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L22151_0_resolve : allResolve L22151.act ok_L22151_0 = true := by decide +kernel

/-- References from L22151 to L22151 that provably fail, each with its fault. -/
def broken_L22151 : List (Ref × Fault) := [
  ({ src := ⟨20, 0⟩, line := 27, tgt := { art := ⟨20, 0⟩, part := ⟨3, 0⟩ } }, .noPart),
  ({ src := ⟨20, 0⟩, line := 27, tgt := { art := ⟨20, 0⟩, part := ⟨5, 0⟩ } }, .partRepealed),
  ({ src := ⟨20, 0⟩, line := 27, tgt := { art := ⟨20, 0⟩, part := ⟨11, 0⟩ } }, .partRepealed)
]

theorem broken_L22151_fail : allFail L22151.act broken_L22151 = true := by decide +kernel

/-- References from L22151 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨85, 0⟩, part := ⟨1, 0⟩, point := some ⟨34, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L22151 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨34, 0⟩, line := 5, tgt := { art := ⟨27, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

/-- References from L22151 to L11440 that resolve (chunk 0). -/
def ok_L11440_0 : List Ref := [
  { src := ⟨34, 0⟩, line := 16, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨34, 0⟩, line := 19, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L11440_0_resolve : allResolve L11440.act ok_L11440_0 = true := by decide +kernel

end UaLaw.Refs.L22151
