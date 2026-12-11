import UaLaw.Acts.L17155
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.L462169
import UaLaw.Acts.L513640
import UaLaw.Acts.L22151

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про комітети Верховної Ради України". -/
namespace UaLaw.Refs.L17155
open UaLaw

/-- References from L17155 to L17155 that resolve (chunk 0). -/
def ok_L17155_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨43, 0⟩, part := ⟨6, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨15, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨29, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨33, 2⟩, line := 24, tgt := { art := ⟨33, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 2⟩, line := 25, tgt := { art := ⟨33, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨36, 0⟩, line := 11, tgt := { art := ⟨34, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨42, 0⟩, line := 5, tgt := { art := ⟨42, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨44, 0⟩, line := 9, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨48, 0⟩, line := 4, tgt := { art := ⟨48, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L17155_0_resolve : allResolve L17155.act ok_L17155_0 = true := by decide +kernel

/-- References from L17155 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 10, tgt := { art := ⟨85, 0⟩, part := ⟨1, 0⟩, point := some ⟨34, 0⟩ } },
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨85, 0⟩, part := ⟨1, 0⟩, point := some ⟨34, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L17155 to L462169 that resolve (chunk 0). -/
def ok_L462169_0 : List Ref := [
  { src := ⟨18, 0⟩, line := 16, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L462169_0_resolve : allResolve L462169.act ok_L462169_0 = true := by decide +kernel

/-- References from L17155 to L513640 that resolve (chunk 0). -/
def ok_L513640_0 : List Ref := [
  { src := ⟨18, 0⟩, line := 18, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L513640_0_resolve : allResolve L513640.act ok_L513640_0 = true := by decide +kernel

/-- References from L17155 to L22151 that resolve (chunk 0). -/
def ok_L22151_0 : List Ref := [
  { src := ⟨30, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } }
]

theorem ok_L22151_0_resolve : allResolve L22151.act ok_L22151_0 = true := by decide +kernel

end UaLaw.Refs.L17155
