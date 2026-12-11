import UaLaw.Acts.L533731
import UaLaw.Acts.L132587
import UaLaw.Acts.L513640
import UaLaw.Acts.L462169
import UaLaw.Acts.L433082

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про лобіювання". -/
namespace UaLaw.Refs.L533731
open UaLaw

/-- References from L533731 to L132587 that resolve (chunk 0). -/
def ok_L132587_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 20, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L132587_0_resolve : allResolve L132587.act ok_L132587_0 = true := by decide +kernel

/-- References from L533731 to L513640 that resolve (chunk 0). -/
def ok_L513640_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 20, tgt := { art := ⟨15, 0⟩ } }
]

theorem ok_L513640_0_resolve : allResolve L513640.act ok_L513640_0 = true := by decide +kernel

/-- References from L533731 to L462169 that resolve (chunk 0). -/
def ok_L462169_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 20, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨3, 0⟩, line := 20, tgt := { art := ⟨16, 0⟩ } }
]

theorem ok_L462169_0_resolve : allResolve L462169.act ok_L462169_0 = true := by decide +kernel

/-- References from L533731 to L533731 that resolve (chunk 0). -/
def ok_L533731_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 14, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨5, 0⟩, line := 14, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨5, 0⟩, line := 14, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨5, 0⟩, line := 25, tgt := { art := ⟨5, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨5, 0⟩, line := 32, tgt := { art := ⟨5, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨10, 0⟩, line := 34, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 34, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 34, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨10, 0⟩, line := 34, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨10, 0⟩, line := 35, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 26, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 27, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 27, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨13, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 13, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 13, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 14, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 14, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 14, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 14, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 16, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 22, tgt := { art := ⟨13, 0⟩, part := ⟨8, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 22, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 23, tgt := { art := ⟨13, 0⟩, part := ⟨8, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 21, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 23, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨16, 0⟩, line := 12, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L533731_0_resolve : allResolve L533731.act ok_L533731_0 = true := by decide +kernel

/-- References from L533731 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

end UaLaw.Refs.L533731
