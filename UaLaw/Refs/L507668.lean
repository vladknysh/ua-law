import UaLaw.Acts.L507668
import UaLaw.Acts.L512022
import UaLaw.Acts.KK
import UaLaw.Acts.L513542

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про платіжні послуги". -/
namespace UaLaw.Refs.L507668
open UaLaw

/-- References from L507668 to L507668 that resolve (chunk 0). -/
def ok_L507668_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 54, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨1, 0⟩, line := 54, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨1, 0⟩, line := 54, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨1, 0⟩, line := 54, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨1, 0⟩, line := 54, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨1, 0⟩, line := 54, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨8, 0⟩, line := 31, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 14, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 15, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 21, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 28, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 8, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨17, 0⟩, line := 23, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 19, tgt := { art := ⟨20, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨24, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨24, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨25, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨29, 0⟩, line := 4, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨38, 0⟩, line := 24, tgt := { art := ⟨38, 0⟩, part := ⟨16, 0⟩ } },
  { src := ⟨38, 0⟩, line := 55, tgt := { art := ⟨38, 0⟩, part := ⟨28, 0⟩ } },
  { src := ⟨45, 0⟩, line := 11, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨46, 0⟩, line := 31, tgt := { art := ⟨46, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨49, 1⟩, line := 14, tgt := { art := ⟨49, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨52, 0⟩, line := 6, tgt := { art := ⟨52, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨53, 0⟩, line := 6, tgt := { art := ⟨53, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨63, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨63, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨63, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨64, 0⟩, line := 9, tgt := { art := ⟨64, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨64, 0⟩, line := 9, tgt := { art := ⟨64, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨64, 0⟩, line := 9, tgt := { art := ⟨64, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨68, 0⟩, line := 11, tgt := { art := ⟨68, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨68, 0⟩, line := 11, tgt := { art := ⟨68, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨71, 0⟩, line := 24, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨72, 0⟩, line := 8, tgt := { art := ⟨72, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨81, 0⟩, line := 3, tgt := { art := ⟨82, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨81, 0⟩, line := 5, tgt := { art := ⟨81, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨81, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨81, 0⟩, line := 10, tgt := { art := ⟨81, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨81, 0⟩, line := 22, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨82, 0⟩, line := 7, tgt := { art := ⟨82, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨84, 0⟩, line := 26, tgt := { art := ⟨84, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨86, 0⟩, line := 24, tgt := { art := ⟨86, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨86, 0⟩, line := 24, tgt := { art := ⟨86, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨86, 0⟩, line := 24, tgt := { art := ⟨86, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨86, 0⟩, line := 24, tgt := { art := ⟨86, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨86, 0⟩, line := 24, tgt := { art := ⟨86, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨87, 0⟩, line := 9, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨88, 0⟩, line := 6, tgt := { art := ⟨88, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨89, 0⟩, line := 8, tgt := { art := ⟨86, 0⟩ } }
]

theorem ok_L507668_0_resolve : allResolve L507668.act ok_L507668_0 = true := by decide +kernel

/-- References from L507668 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 20, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

/-- References from L507668 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨30, 0⟩, line := 28, tgt := { art := ⟨185, 0⟩ } },
  { src := ⟨30, 0⟩, line := 28, tgt := { art := ⟨190, 0⟩ } },
  { src := ⟨30, 0⟩, line := 28, tgt := { art := ⟨191, 0⟩ } },
  { src := ⟨30, 0⟩, line := 28, tgt := { art := ⟨192, 0⟩ } },
  { src := ⟨30, 0⟩, line := 28, tgt := { art := ⟨200, 0⟩ } },
  { src := ⟨30, 0⟩, line := 28, tgt := { art := ⟨361, 0⟩ } },
  { src := ⟨30, 0⟩, line := 28, tgt := { art := ⟨361, 2⟩ } },
  { src := ⟨30, 0⟩, line := 28, tgt := { art := ⟨362, 0⟩ } },
  { src := ⟨30, 0⟩, line := 28, tgt := { art := ⟨363, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L507668 to L513542 that resolve (chunk 0). -/
def ok_L513542_0 : List Ref := [
  { src := ⟨84, 0⟩, line := 29, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨84, 0⟩, line := 29, tgt := { art := ⟨28, 0⟩ } }
]

theorem ok_L513542_0_resolve : allResolve L513542.act ok_L513542_0 = true := by decide +kernel

end UaLaw.Refs.L507668
